import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import '../local/collections/local_only_collections.dart';
import '../local/collections/master_collections.dart';
import '../local/collections/ops_collections.dart';
import '../local/collections/transaction_collections.dart';
import '../local/isar_service.dart';
import '../remote/supabase_service.dart';
import '../repositories/sales_cycle_repository.dart';

/// ============================================================================
/// SYNC ENGINE - Auto Online/Offline, Instant Push & Outbox Queue (Isar <-> Supabase)
/// ============================================================================
/// Cara kerja otomatis (tanpa perlu klik "Sinkronkan Sekarang" saat online):
/// 1. **Deteksi Internet Nyata (`_refreshConnectivity`)**:
///    - Memantau perubahan Wi-Fi / Paket Data lewat `connectivity_plus`.
///    - Tidak cukup hanya ikon Wi-Fi aktif: melakukan DNS lookup ringan (3 detik)
///      ke host Supabase agar saat kuota habis / router tanpa internet, status
///      otomatis turun ke **Offline (Isar)**.
/// 2. **Timer Pemulihan Otomatis (`_startRecoveryTimerIfNeeded`)**:
///    - Hanya aktif bila sedang Offline atau masih ada antrean pending.
///    - Mengecek koneksi tiap 15 detik; begitu internet kembali normal, status
///      otomatis naik ke **Online** dan langsung menguras seluruh antrean outbox.
/// 3. **Direct Push Saat Online (`executeOrQueue`)**:
///    - Saat **Online** + Supabase aktif + sudah login: mutasi LANGSUNG dikirim
///      ke Supabase detik itu juga → **`SyncQueueLocal` tetap 0**!
///    - Saat **Offline** (atau request gagal karena jaringan putus): mutasi
///      masuk ke `SyncQueueLocal` sehingga tampil `N antrean menunggu sync`.
/// 4. **Delta Pull Aman**:
///    - Record lokal yang masih `syncStatus != 'synced'` TIDAK tertimpa oleh pull.
///    - Produk selalu ditarik dari view `v_products_gudang` (bebas kolom harga).
/// ============================================================================
class SyncEngine extends GetxService {
  static SyncEngine get to => Get.find<SyncEngine>();

  /// Nama bucket Supabase Storage untuk menyimpan foto produk (`products.photo_url`).
  static const String productImagesBucket = 'product-images';

  /// Nama bucket Supabase Storage untuk foto profil petugas (`warehouse_officers.avatar_url`).
  static const String avatarsBucket = 'avatars';

  /// Nama bucket Supabase Storage untuk foto bukti POD (`proof_of_deliveries.foto_bukti_url`).
  static const String podEvidencesBucket = 'pod-evidences';

  final _uuid = const Uuid();
  final _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connSub;
  Timer? _recoveryTimer;
  bool _isSyncingPhotos = false;
  bool _didCleanupHardDeleteQueue = false;

  // Status koneksi internet nyata (otomatis berubah sesuai Wi-Fi / paket data)
  final isOnline = true.obs;
  // Dipakai bila user sengaja memaksa mode offline di SinkronisasiView
  final manualOfflineMode = false.obs;
  final isSyncing = false.obs;
  final pendingCount = 0.obs;
  final dataVersion = 0.obs;
  final lastSyncError = ''.obs;
  final Rxn<DateTime> lastSyncAt = Rxn<DateTime>();

  Future<SyncEngine> init() async {
    await _loadLastSyncAt();
    // Bersihkan sekali antrean lama `hard_delete` yang tertinggal agar error
    // FK 23503 (`inventory_product_id_fkey`) tidak terus berulang.
    await _cleanupLegacyHardDeleteQueue();
    await refreshPendingCount();
    await _refreshConnectivity(autoSyncIfBack: false);

    // Dengarkan perubahan status Wi-Fi / data seluler secara real-time
    try {
      _connSub = _connectivity.onConnectivityChanged.listen((next) async {
        if (manualOfflineMode.value) return;
        await _handleConnectivityChange(next);
      });
    } catch (e) {
      debugPrint('[SyncEngine] Connectivity listener nonaktif: $e');
    }

    _syncRecoveryTimerState();
    return this;
  }

  @override
  void onClose() {
    _connSub?.cancel();
    _recoveryTimer?.cancel();
    super.onClose();
  }

  Future<void> _loadLastSyncAt() async {
    final isar = IsarService.to.maybeDb;
    if (isar == null) return;
    final settings = await isar.appSettingsLocals.get(0);
    if (settings != null) {
      lastSyncAt.value = settings.lastSyncAt;
    }
  }

  /// Cek apakah jaringan benar-benar bisa menjangkau internet (bukan sekadar Wi-Fi nyambung)
  Future<bool> _hasRealInternet() async {
    if (Get.testMode || kIsWeb) return true;
    final host = SupabaseService.to.host ?? 'supabase.co';
    try {
      final res = await InternetAddress.lookup(host)
          .timeout(const Duration(seconds: 3));
      return res.isNotEmpty && res.first.rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> _handleConnectivityChange(List<ConnectivityResult> results) async {
    final hasRadio = !results.contains(ConnectivityResult.none);
    final reachable = hasRadio ? await _hasRealInternet() : false;
    final wasOnline = isOnline.value;
    isOnline.value = reachable;
    _syncRecoveryTimerState();

    debugPrint(
      '[SyncEngine] Status jaringan berubah -> '
      '${reachable ? "ONLINE (internet aktif)" : "OFFLINE (tanpa internet)"}',
    );

    // Saat internet baru kembali aktif, otomatis kirim seluruh antrean pending
    if (reachable && (!wasOnline || pendingCount.value > 0)) {
      await syncAndPull();
    }
  }

  /// Periksa ulang status jaringan saat ini (dipanggil manual atau oleh timer pemulihan)
  /// Pembersihan otomatis satu kali untuk menghapus antrean `SyncQueueLocal`
  /// lama berstatus `pending`/`failed` dengan `operation == 'hard_delete'`.
  Future<void> _cleanupLegacyHardDeleteQueue() async {
    if (_didCleanupHardDeleteQueue) return;
    _didCleanupHardDeleteQueue = true;

    final isar = IsarService.to.maybeDb;
    if (isar == null) return;

    final stale = await isar.syncQueueLocals
        .filter()
        .operationEqualTo('hard_delete')
        .findAll();
    final idsToDelete = stale
        .where((e) => e.status == 'pending' || e.status == 'failed')
        .map((e) => e.isarId)
        .toList();
    if (idsToDelete.isEmpty) return;

    await isar.writeTxn(() async {
      await isar.syncQueueLocals.deleteAll(idsToDelete);
    });
    lastSyncError.value = '';
    debugPrint(
      '[SyncEngine][CLEANUP] Menghapus ${idsToDelete.length} antrean '
      'hard_delete lama (pending/failed) dari SyncQueueLocal.',
    );
  }

  Future<bool> _refreshConnectivity({bool autoSyncIfBack = true}) async {
    if (manualOfflineMode.value) {
      isOnline.value = false;
      _syncRecoveryTimerState();
      return false;
    }
    try {
      final results = await _connectivity.checkConnectivity();
      final hasRadio = !results.contains(ConnectivityResult.none);
      final reachable = hasRadio ? await _hasRealInternet() : false;
      final wasOffline = !isOnline.value;
      isOnline.value = reachable;
      _syncRecoveryTimerState();

      if (autoSyncIfBack &&
          reachable &&
          (wasOffline || pendingCount.value > 0)) {
        await syncAndPull();
      }
      return reachable;
    } catch (e) {
      debugPrint('[SyncEngine] Gagal cek konektivitas: $e');
      return isOnline.value;
    }
  }

  /// Timer ringan (15 detik) aktif HANYA bila sedang Offline atau ada antrean tertunda
  void _syncRecoveryTimerState() {
    final needTimer =
        !manualOfflineMode.value && (!isOnline.value || pendingCount.value > 0);
    if (!needTimer) {
      _recoveryTimer?.cancel();
      _recoveryTimer = null;
      return;
    }
    _recoveryTimer ??= Timer.periodic(const Duration(seconds: 15), (_) async {
      if (isSyncing.value || manualOfflineMode.value) return;
      await _refreshConnectivity(autoSyncIfBack: true);
    });
  }

  /// Dipanggil saat user mengubah switch Online/Offline manual di SinkronisasiView
  Future<void> setManualOffline(bool forceOffline) async {
    manualOfflineMode.value = forceOffline;
    if (forceOffline) {
      isOnline.value = false;
      _syncRecoveryTimerState();
    } else {
      await _refreshConnectivity(autoSyncIfBack: true);
    }
  }

  String generateUuid() => _uuid.v4();

  /// Aksi UTAMA untuk seluruh Repository Tahap 1+:
  /// - Jika **Online** + Supabase aktif + sudah login: langsung kirim ke Supabase
  ///   saat ini juga (TANPA menunggu tombol "Sinkronkan Sekarang" / antrean = 0).
  /// - Jika **Offline** atau request gagal karena jaringan: otomatis simpan ke
  ///   `SyncQueueLocal` agar nanti terkirim otomatis begitu internet kembali.
  Future<bool> executeOrQueue({
    required String entityType,
    required String entityId,
    required String
        operation, // create | update | delete | rpc_stock_mutation
    required Map<String, dynamic> payload,
  }) async {
    if (entityType == 'products' && operation == 'hard_delete') {
      debugPrint(
        '[SyncEngine][SKIP] Aksi hard_delete untuk products/$entityId '
        'dinonaktifkan demi integritas referensial (ON DELETE RESTRICT).',
      );
      return true;
    }

    final isar = IsarService.to.maybeDb;
    final supa = SupabaseService.to.client;

    final canPushNow = !manualOfflineMode.value &&
        isOnline.value &&
        supa != null &&
        supa.auth.currentSession != null;

    if (canPushNow) {
      try {
        // Kirim langsung ke Supabase tanpa masuk antrean lokal
        await _pushOperation(supa, entityType, entityId, operation, payload);
        if (isar != null) {
          await _markEntitySynced(isar, entityType, entityId, payload);
          await _stampLastSync(isar);
        }
        lastSyncError.value = '';
        await refreshPendingCount();
        debugPrint('[SyncEngine] Direct push OK -> $entityType/$entityId ($operation)');
        return true;
      } catch (e) {
        // Bila gagal (mis. sinyal putus tiba-tiba / kuota habis / RLS), simpan ke antrean
        lastSyncError.value = e.toString();
        debugPrint(
          '[SyncEngine] Direct push gagal, dipindah ke antrean -> '
          '$entityType/$entityId: $e',
        );
        if (_looksLikeNetworkError(e)) {
          isOnline.value = false;
        }
      }
    } else {
      // Catat alasan yang jelas jika sedang offline / env belum dimuat / belum login
      if (supa == null) {
        lastSyncError.value =
            'Supabase belum aktif (jalankan dengan --dart-define-from-file=supabase/env.json).';
      } else if (supa.auth.currentSession == null) {
        lastSyncError.value = 'Belum login ke sesi Supabase Auth.';
      } else if (!isOnline.value) {
        lastSyncError.value = 'Tidak ada koneksi internet (tersimpan lokal di Isar).';
      }
    }

    await enqueueMutation(
      entityType: entityType,
      entityId: entityId,
      operation: operation,
      payload: payload,
    );
    return false;
  }

  bool _looksLikeNetworkError(Object error) {
    final msg = error.toString().toLowerCase();
    return msg.contains('socketexception') ||
        msg.contains('failed host lookup') ||
        msg.contains('timed out') ||
        msg.contains('network is unreachable') ||
        msg.contains('connection refused');
  }

  /// Masukkan operasi mutasi ke outbox lokal `SyncQueueLocal` (khusus saat offline/gagal)
  Future<void> enqueueMutation({
    required String entityType,
    required String entityId,
    required String
        operation, // create | update | delete | hard_delete | rpc_stock_mutation
    required Map<String, dynamic> payload,
  }) async {
    final isar = IsarService.to.maybeDb;
    if (isar == null) return;

    final entry = SyncQueueLocal()
      ..id = _uuid.v4()
      ..entityType = entityType
      ..entityId = entityId
      ..operation = operation
      ..payloadJson = jsonEncode(payload)
      ..status = 'pending'
      ..createdAt = DateTime.now().toUtc();

    await isar.writeTxn(() async {
      await isar.syncQueueLocals.put(entry);
    });
    await refreshPendingCount();
    _syncRecoveryTimerState();
  }

  Future<void> refreshPendingCount() async {
    final isar = IsarService.to.maybeDb;
    if (isar == null) {
      pendingCount.value = 0;
      return;
    }
    pendingCount.value = await isar.syncQueueLocals
        .filter()
        .statusEqualTo('pending')
        .or()
        .statusEqualTo('failed')
        .count();
    _syncRecoveryTimerState();
  }

  /// Push seluruh antrean pending ke Supabase, lalu tarik delta terbaru
  Future<bool> syncAndPull({bool fullPull = false}) async {
    final pushedOk = await syncNow();
    await pullMasterAndPersediaan(full: fullPull);
    return pushedOk;
  }

  /// Kuras antrean FIFO `SyncQueueLocal` ke Supabase lalu perbarui `lastSyncAt`
  Future<bool> syncNow() async {
    if (isSyncing.value) return false;
    final isar = IsarService.to.maybeDb;
    final supa = SupabaseService.to.client;

    if (isar == null) return false;
    if (supa == null) {
      lastSyncError.value =
          'Supabase belum aktif (jalankan dengan --dart-define-from-file=supabase/env.json).';
      return false;
    }
    if (supa.auth.currentSession == null) {
      lastSyncError.value = 'Belum login ke sesi Supabase Auth.';
      return false;
    }
    if (manualOfflineMode.value || !isOnline.value) {
      lastSyncError.value = 'Sedang offline — antrean menunggu internet aktif.';
      return false;
    }

    isSyncing.value = true;
    try {
      final queue = await isar.syncQueueLocals
          .filter()
          .statusEqualTo('pending')
          .or()
          .statusEqualTo('failed')
          .sortByCreatedAt()
          .findAll();

      String firstError = '';
      for (final item in queue) {
        try {
          final payload = jsonDecode(item.payloadJson) as Map<String, dynamic>;
          await _pushOperation(
            supa,
            item.entityType,
            item.entityId,
            item.operation,
            payload,
          );
          await _markEntitySynced(isar, item.entityType, item.entityId, payload);
          await isar.writeTxn(() async {
            await isar.syncQueueLocals.delete(item.isarId);
          });
        } catch (e) {
          final errText = e.toString();
          if (firstError.isEmpty) firstError = errText;
          debugPrint(
            '[SyncEngine] Gagal push ${item.entityType}/${item.entityId}: $e',
          );
          item.retryCount += 1;
          item.status = 'failed';
          item.lastError = errText;
          await isar.writeTxn(() async {
            await isar.syncQueueLocals.put(item);
          });
          if (_looksLikeNetworkError(e)) {
            isOnline.value = false;
            break;
          }
        }
      }

      lastSyncError.value = firstError;
      await _stampLastSync(isar);
      await refreshPendingCount();
      // Upload otomatis foto lokal di Isar (`products`, `avatars`, `pod-evidences`)
      // yang kolom URL remote-nya di Supabase masih kosong.
      await syncPendingPhotos();
      return pendingCount.value == 0;
    } finally {
      isSyncing.value = false;
      _syncRecoveryTimerState();
    }
  }

  /// Helper terpusat di [SyncEngine] untuk meng-upload file gambar lokal dari Isar
  /// ke bucket Supabase Storage melalui [SupabaseService.uploadLocalImage], lalu
  /// menyimpan URL publik (ber-cache-buster `?v=...`) ke Isar lewat [onUploaded].
  Future<String?> _uploadImageAndSaveUrl({
    required String bucketName,
    required String objectPath,
    required String localFilePath,
    required String logTag,
    required String itemLabel,
    required Future<void> Function(String publicUrl) onUploaded,
  }) async {
    final trimmedPath = localFilePath.trim();
    if (trimmedPath.isEmpty) return null;

    try {
      final uploaded = await SupabaseService.to.uploadLocalImage(
        bucketName: bucketName,
        objectPath: objectPath,
        localFilePath: trimmedPath,
      );
      if (uploaded == null) return null;

      await onUploaded(uploaded.url);
      debugPrint(
        '[SyncEngine][GAMBAR][$logTag] Tersimpan ke Storage ($bucketName) '
        '& Isar -> $itemLabel, size=${uploaded.bytesLen}B, url=${uploaded.url}',
      );
      return uploaded.url;
    } catch (e) {
      debugPrint(
        '[SyncEngine][GAMBAR][ERROR] Gagal upload ($logTag, $bucketName) '
        'untuk $itemLabel: $e',
      );
      lastSyncError.value = 'Upload gambar ($bucketName) gagal: $e';
      if (_looksLikeNetworkError(e)) rethrow;
      return null;
    }
  }

  /// Upload ulang satu gambar lokal yang sudah `synced` tetapi URL remote-nya
  /// masih kosong, lalu memperbarui kolom URL saja di tabel target Supabase.
  Future<bool> _syncSingleMissingRemotePhoto({
    required SupabaseClient supa,
    required String bucketName,
    required String objectPath,
    required String localFilePath,
    required String tableName,
    required String urlColumn,
    required String recordId,
    required String itemLabel,
    required Future<void> Function(String publicUrl) onUploaded,
  }) async {
    final uploadedUrl = await _uploadImageAndSaveUrl(
      bucketName: bucketName,
      objectPath: objectPath,
      localFilePath: localFilePath,
      logTag: 'AUTO-UPDATE',
      itemLabel: itemLabel,
      onUploaded: onUploaded,
    );
    if (uploadedUrl == null) return false;

    final rows = await supa
        .from(tableName)
        .update({urlColumn: uploadedUrl})
        .eq('id', recordId)
        .select('id');

    if (rows.isEmpty) return false;
    debugPrint(
      '[SyncEngine][GAMBAR][AUTO-UPDATE] Kolom $tableName.$urlColumn '
      'terisi otomatis -> $itemLabel, url=$uploadedUrl',
    );
    return true;
  }

  /// Memindai seluruh gambar lokal di Isar (`product-images`, `avatars`,
  /// `pod-evidences`) yang belum memiliki URL remote di Supabase, lalu
  /// meng-upload & memperbarui kolom URL terkait secara otomatis.
  Future<int> syncPendingPhotos() async {
    if (_isSyncingPhotos) return 0;
    final isar = IsarService.to.maybeDb;
    final supa = SupabaseService.to.client;
    if (isar == null ||
        supa == null ||
        manualOfflineMode.value ||
        !isOnline.value ||
        supa.auth.currentSession == null) {
      return 0;
    }

    _isSyncingPhotos = true;
    int updatedCount = 0;
    try {
      // 1. Produk (`product-images` -> `products.photo_url`)
      final productCandidates = await isar.productLocals
          .filter()
          .deletedAtIsNull()
          .localPhotoPathIsNotNull()
          .findAll();
      final pendingProducts = productCandidates.where((p) {
        final hasLocal = p.localPhotoPath?.trim().isNotEmpty ?? false;
        final noUrl = p.photoUrl?.trim().isEmpty ?? true;
        return hasLocal && noUrl && p.syncStatus == 'synced';
      }).toList();
      for (final prod in pendingProducts) {
        final ok = await _syncSingleMissingRemotePhoto(
          supa: supa,
          bucketName: productImagesBucket,
          objectPath: 'products/${prod.id}/main',
          localFilePath: prod.localPhotoPath!,
          tableName: 'products',
          urlColumn: 'photo_url',
          recordId: prod.id,
          itemLabel: 'sku=${prod.sku}',
          onUploaded: (url) async {
            await isar.writeTxn(() async {
              final latest = await isar.productLocals.getById(prod.id);
              if (latest != null) {
                latest.photoUrl = url;
                await isar.productLocals.put(latest);
              }
            });
          },
        );
        if (ok) updatedCount++;
      }

      // 2. Foto Profil Petugas (`avatars` -> `warehouse_officers.avatar_url`)
      final officerCandidates = await isar.officerProfileLocals
          .filter()
          .localPhotoPathIsNotNull()
          .findAll();
      final pendingOfficers = officerCandidates.where((o) {
        final hasLocal = o.localPhotoPath?.trim().isNotEmpty ?? false;
        final noUrl = o.avatarUrl?.trim().isEmpty ?? true;
        return hasLocal && noUrl && o.syncStatus == 'synced';
      }).toList();
      for (final officer in pendingOfficers) {
        final ok = await _syncSingleMissingRemotePhoto(
          supa: supa,
          bucketName: avatarsBucket,
          objectPath: officer.id,
          localFilePath: officer.localPhotoPath!,
          tableName: 'warehouse_officers',
          urlColumn: 'avatar_url',
          recordId: officer.id,
          itemLabel: 'officer=${officer.id}',
          onUploaded: (url) async {
            await isar.writeTxn(() async {
              final latest = await isar.officerProfileLocals.getById(officer.id);
              if (latest != null) {
                latest.avatarUrl = url;
                await isar.officerProfileLocals.put(latest);
              }
            });
          },
        );
        if (ok) updatedCount++;
      }

      // 3. Bukti Serah-Terima POD (`pod-evidences` -> `proof_of_deliveries.foto_bukti_url`)
      final podCandidates = await isar.podLocals
          .filter()
          .localPhotoPathIsNotNull()
          .findAll();
      final pendingPods = podCandidates.where((p) {
        final hasLocal = p.localPhotoPath?.trim().isNotEmpty ?? false;
        final noUrl = p.fotoBuktiUrl?.trim().isEmpty ?? true;
        return hasLocal && noUrl && p.syncStatus == 'synced';
      }).toList();
      for (final pod in pendingPods) {
        final ok = await _syncSingleMissingRemotePhoto(
          supa: supa,
          bucketName: podEvidencesBucket,
          objectPath: pod.deliveryOrderId,
          localFilePath: pod.localPhotoPath!,
          tableName: 'proof_of_deliveries',
          urlColumn: 'foto_bukti_url',
          recordId: pod.id,
          itemLabel: 'do=${pod.deliveryOrderId}',
          onUploaded: (url) async {
            await isar.writeTxn(() async {
              final latest = await isar.podLocals.getById(pod.id);
              if (latest != null) {
                latest.fotoBuktiUrl = url;
                await isar.podLocals.put(latest);
              }
            });
          },
        );
        if (ok) updatedCount++;
      }

      if (updatedCount > 0) {
        await _stampLastSync(isar);
        dataVersion.value += 1;
      }
      return updatedCount;
    } catch (e) {
      debugPrint(
        '[SyncEngine][GAMBAR][ERROR] Gagal auto-update foto tertunda dari Isar: $e',
      );
      return updatedCount;
    } finally {
      _isSyncingPhotos = false;
    }
  }

  /// Mengeksekusi satu operasi sinkronisasi ke Supabase.
  /// PENTING:
  /// - `create` memakai `.upsert(payload)` karena seluruh kolom wajib tersedia.
  /// - `update` memakai `.update(body).eq('id', entityId)` agar payload parsial
  ///   seperti `restoreProduct` (`deleted_at: null, is_active: true`),
  ///   `toggleActive`, dan `updateOfficerProfile` TIDAK gagal constraint
  ///   `NOT NULL` (sebelumnya `.upsert()` gagal karena kolom `sku`/`nama_produk`
  ///   tidak ikut dikirim).
  /// - `delete` untuk tabel master menjalankan soft-delete (`deleted_at` +
  ///   `is_active = false`).
  Future<void> _pushOperation(
    SupabaseClient supa,
    String entityType,
    String entityId,
    String operation,
    Map<String, dynamic> payload,
  ) async {
    // Salin payload & bersihkan marker internal sebelum dikirim ke PostgREST
    final workingPayload = Map<String, dynamic>.from(payload);
    final needsPhotoUpload =
        workingPayload.remove('_upload_photo_from_isar') == true;
    final needsAvatarUpload =
        workingPayload.remove('_upload_avatar_from_isar') == true;
    final needsPodPhotoUpload =
        workingPayload.remove('_upload_pod_photo_from_isar') == true;
    final photoAction = (workingPayload.remove('_photo_action') as String?) ??
        (operation == 'create' ? 'UPLOAD BARU' : 'UPDATE');

    final isar = IsarService.to.maybeDb;
    // Khusus `products`: upload otomatis dari Isar ke bucket `product-images`
    if (entityType == 'products' &&
        (operation == 'create' || operation == 'update') &&
        isar != null &&
        (needsPhotoUpload || !workingPayload.containsKey('photo_url'))) {
      final prod = await isar.productLocals.getById(entityId);
      final hasLocalImg =
          prod != null && (prod.localPhotoPath?.trim().isNotEmpty ?? false);
      final missingRemoteUrl =
          prod != null && (prod.photoUrl?.trim().isEmpty ?? true);

      if (hasLocalImg && (needsPhotoUpload || missingRemoteUrl)) {
        final uploadedUrl = await _uploadImageAndSaveUrl(
          bucketName: productImagesBucket,
          objectPath: 'products/${prod.id}/main',
          localFilePath: prod.localPhotoPath!,
          logTag: photoAction,
          itemLabel: 'sku=${prod.sku}',
          onUploaded: (url) async {
            await isar.writeTxn(() async {
              final latest = await isar.productLocals.getById(prod.id);
              if (latest != null) {
                latest.photoUrl = url;
                await isar.productLocals.put(latest);
              }
            });
          },
        );
        if (uploadedUrl != null) {
          workingPayload['photo_url'] = uploadedUrl;
        }
      }
    }

    // Khusus `warehouse_officers`: upload avatar lokal ke bucket `avatars/{officerId}.{ext}`
    if (entityType == 'warehouse_officers' &&
        operation == 'update' &&
        isar != null &&
        (needsAvatarUpload || !workingPayload.containsKey('avatar_url'))) {
      final officer = await isar.officerProfileLocals.getById(entityId);
      final hasLocalImg = officer != null &&
          (officer.localPhotoPath?.trim().isNotEmpty ?? false);
      final missingUrl =
          officer != null && (officer.avatarUrl?.trim().isEmpty ?? true);

      if (hasLocalImg && (needsAvatarUpload || missingUrl)) {
        final uploadedUrl = await _uploadImageAndSaveUrl(
          bucketName: avatarsBucket,
          objectPath: officer.id,
          localFilePath: officer.localPhotoPath!,
          logTag: 'AVATAR',
          itemLabel: 'officer=${officer.id}',
          onUploaded: (url) async {
            await isar.writeTxn(() async {
              final latest = await isar.officerProfileLocals.getById(officer.id);
              if (latest != null) {
                latest.avatarUrl = url;
                await isar.officerProfileLocals.put(latest);
              }
            });
          },
        );
        if (uploadedUrl != null) {
          workingPayload['avatar_url'] = uploadedUrl;
        }
      }
    }

    // Khusus tabel `packings` / `stock_opnames`: ekstrak daftar `_items`
    // agar tidak dikirim ke kolom header secara langsung.
    final nestedItems = workingPayload.remove('_items') as List<dynamic>?;

    // Khusus `proof_of_deliveries`: upload foto kamera ke `pod-evidences/{deliveryOrderId}.{ext}`
    if (entityType == 'proof_of_deliveries' &&
        (operation == 'create' || operation == 'update') &&
        isar != null &&
        (needsPodPhotoUpload || !workingPayload.containsKey('foto_bukti_url'))) {
      final pod = await isar.podLocals.getById(entityId);
      final hasLocalImg =
          pod != null && (pod.localPhotoPath?.trim().isNotEmpty ?? false);
      final missingUrl =
          pod != null && (pod.fotoBuktiUrl?.trim().isEmpty ?? true);
      if (hasLocalImg && (needsPodPhotoUpload || missingUrl)) {
        final uploadedUrl = await _uploadImageAndSaveUrl(
          bucketName: podEvidencesBucket,
          objectPath: pod.deliveryOrderId,
          localFilePath: pod.localPhotoPath!,
          logTag: 'POD',
          itemLabel: 'do=${pod.deliveryOrderId}',
          onUploaded: (url) async {
            await isar.writeTxn(() async {
              final latest = await isar.podLocals.getById(pod.id);
              if (latest != null) {
                latest.fotoBuktiUrl = url;
                await isar.podLocals.put(latest);
              }
            });
          },
        );
        if (uploadedUrl != null) {
          workingPayload['foto_bukti_url'] = uploadedUrl;
        }
      }
    }

    switch (operation) {
      case 'create':
        final rows = entityType == 'proof_of_deliveries'
            ? await supa
                .from(entityType)
                .upsert(workingPayload, onConflict: 'delivery_order_id')
                .select('id')
            : await supa.from(entityType).upsert(workingPayload).select('id');
        debugPrint(
          '[SyncEngine][SUPABASE] CREATE $entityType/$entityId -> rows=${rows.length}',
        );
        if (entityType == 'stock_opnames' &&
            nestedItems != null &&
            nestedItems.isNotEmpty) {
          await supa
              .from('opname_items')
              .upsert(nestedItems.cast<Map<String, dynamic>>());
          debugPrint(
            '[SyncEngine][OPNAME][SUPABASE] CREATE opname_items '
            'opname_id=$entityId -> rows=${nestedItems.length}',
          );
        }
        if (entityType == 'packings' &&
            nestedItems != null &&
            nestedItems.isNotEmpty) {
          await supa.from('packing_items').delete().eq('packing_id', entityId);
          await supa
              .from('packing_items')
              .insert(nestedItems.cast<Map<String, dynamic>>());
          debugPrint(
            '[SyncEngine][PACKING][SUPABASE] CREATE packing_items '
            'packing_id=$entityId -> rows=${nestedItems.length}',
          );
        }
        if (entityType == 'purchase_requests' &&
            nestedItems != null &&
            nestedItems.isNotEmpty) {
          await supa.from('pr_items').delete().eq('pr_id', entityId);
          await supa
              .from('pr_items')
              .insert(nestedItems.cast<Map<String, dynamic>>());
          debugPrint(
            '[SyncEngine][PR][SUPABASE] CREATE pr_items '
            'pr_id=$entityId -> rows=${nestedItems.length}',
          );
        }
        if (entityType == 'goods_receipt_notes' &&
            nestedItems != null &&
            nestedItems.isNotEmpty) {
          await supa.from('grn_items').delete().eq('grn_id', entityId);
          await supa
              .from('grn_items')
              .insert(nestedItems.cast<Map<String, dynamic>>());
          debugPrint(
            '[SyncEngine][GRN][SUPABASE] CREATE grn_items '
            'grn_id=$entityId -> rows=${nestedItems.length}',
          );
        }
        if (entityType == 'products' &&
            workingPayload.containsKey('photo_url')) {
          // DEBUG TERMINAL: Konfirmasi penyimpanan gambar baru (`photo_url`) di Supabase
          debugPrint(
            '[SyncEngine][GAMBAR][$photoAction] Gambar tersimpan di Supabase '
            '(CREATE) -> id=$entityId, photo_url=${workingPayload['photo_url']}',
          );
        }
        break;
      case 'update':
        // Hapus key `id` dari body update agar tidak menimpa PK saat PostgREST UPDATE
        final updateBody = Map<String, dynamic>.from(workingPayload)
          ..remove('id');
        // Hindari request PostgREST UPDATE kosong jika upload gambar gagal/file hilang
        if (updateBody.isEmpty) {
          debugPrint(
            '[SyncEngine][SKIP] UPDATE $entityType/$entityId dilewati '
            'karena body kosong (upload gambar menunggu file/jaringan).',
          );
          break;
        }
        final rows = await supa
            .from(entityType)
            .update(updateBody)
            .eq('id', entityId)
            .select('id');
        debugPrint(
          '[SyncEngine][SUPABASE] UPDATE $entityType/$entityId -> rows=${rows.length}, body=$updateBody',
        );
        if (rows.isEmpty) {
          throw StateError(
            'Update $entityType/$entityId tidak mengubah baris di Supabase '
            '(baris belum ada atau diblokir RLS).',
          );
        }
        if (entityType == 'stock_opnames' &&
            nestedItems != null &&
            nestedItems.isNotEmpty) {
          await supa.from('opname_items').delete().eq('opname_id', entityId);
          await supa
              .from('opname_items')
              .insert(nestedItems.cast<Map<String, dynamic>>());
          debugPrint(
            '[SyncEngine][OPNAME][SUPABASE] UPDATE opname_items '
            'opname_id=$entityId -> rows=${nestedItems.length}',
          );
        }
        if (entityType == 'packings' &&
            nestedItems != null &&
            nestedItems.isNotEmpty) {
          await supa.from('packing_items').delete().eq('packing_id', entityId);
          await supa
              .from('packing_items')
              .insert(nestedItems.cast<Map<String, dynamic>>());
          debugPrint(
            '[SyncEngine][PACKING][SUPABASE] UPDATE packing_items '
            'packing_id=$entityId -> rows=${nestedItems.length}',
          );
        }
        if (entityType == 'purchase_requests' &&
            nestedItems != null &&
            nestedItems.isNotEmpty) {
          await supa.from('pr_items').delete().eq('pr_id', entityId);
          await supa
              .from('pr_items')
              .insert(nestedItems.cast<Map<String, dynamic>>());
          debugPrint(
            '[SyncEngine][PR][SUPABASE] UPDATE pr_items '
            'pr_id=$entityId -> rows=${nestedItems.length}',
          );
        }
        if (entityType == 'goods_receipt_notes' &&
            nestedItems != null &&
            nestedItems.isNotEmpty) {
          await supa.from('grn_items').delete().eq('grn_id', entityId);
          await supa
              .from('grn_items')
              .insert(nestedItems.cast<Map<String, dynamic>>());
          debugPrint(
            '[SyncEngine][GRN][SUPABASE] UPDATE grn_items '
            'grn_id=$entityId -> rows=${nestedItems.length}',
          );
        }
        // Urutan FK: header `wms_tasks` di-update lebih dulu, baru `wms_task_items`
        if (entityType == 'wms_tasks' &&
            nestedItems != null &&
            nestedItems.isNotEmpty) {
          await supa.from('wms_task_items').delete().eq('task_id', entityId);
          await supa
              .from('wms_task_items')
              .insert(nestedItems.cast<Map<String, dynamic>>());
          debugPrint(
            '[SyncEngine][WMS_TASK][SUPABASE] UPDATE wms_task_items '
            'task_id=$entityId -> rows=${nestedItems.length}',
          );
        }
        if (entityType == 'products' && updateBody.containsKey('photo_url')) {
          final tag = updateBody['photo_url'] == null ? 'HAPUS' : photoAction;
          // DEBUG TERMINAL: Konfirmasi update / hapus `photo_url` di Supabase
          debugPrint(
            '[SyncEngine][GAMBAR][$tag] Gambar tersimpan di Supabase '
            '(UPDATE) -> id=$entityId, photo_url=${updateBody['photo_url']}',
          );
        }
        break;
      case 'delete':
        // Soft-delete tabel master (`deleted_at`) agar integritas histori terjaga
        if (const {'products', 'warehouses', 'racks', 'categories'}
            .contains(entityType)) {
          final deleteBody = {
            'deleted_at': workingPayload['deleted_at'] ??
                DateTime.now().toUtc().toIso8601String(),
            'is_active': false,
          };
          final rows = await supa
              .from(entityType)
              .update(deleteBody)
              .eq('id', entityId)
              .select('id');
          debugPrint(
            '[SyncEngine][SUPABASE] SOFT-DELETE $entityType/$entityId -> rows=${rows.length}, body=$deleteBody',
          );
          if (rows.isEmpty) {
            throw StateError(
              'Soft-delete $entityType/$entityId tidak mengubah baris di Supabase.',
            );
          }
        } else {
          await supa.from(entityType).delete().eq('id', entityId);
          debugPrint('[SyncEngine][SUPABASE] DELETE $entityType/$entityId');
        }
        break;
      case 'hard_delete':
        // Nonaktifkan hard_delete untuk `products` agar tidak memicu error FK 23503
        if (entityType == 'products') {
          debugPrint(
            '[SyncEngine][SKIP] hard_delete pada products/$entityId diabaikan '
            '(fitur hapus permanen produk dinonaktifkan).',
          );
          break;
        }
        await supa.from(entityType).delete().eq('id', entityId);
        debugPrint('[SyncEngine][SUPABASE] HARD-DELETE $entityType/$entityId');
        break;
      case 'rpc_stock_mutation':
        final afterSaldo =
            await supa.rpc('apply_stock_mutation', params: workingPayload);
        debugPrint(
          '[SyncEngine][SUPABASE] RPC apply_stock_mutation '
          'log=${workingPayload['p_log_id']} -> saldoAkhir=$afterSaldo',
        );
        break;
      default:
        throw UnsupportedError('Operasi sync tidak dikenal: $operation');
    }
  }

  /// Menandai entitas Isar lokal sudah `synced` setelah push ke Supabase sukses.
  Future<void> _markEntitySynced(
    Isar isar,
    String entityType,
    String entityId,
    Map<String, dynamic> payload,
  ) async {
    await isar.writeTxn(() async {
      switch (entityType) {
        case 'racks':
          final row = await isar.rackLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.rackLocals.put(row);
          }
          break;
        case 'categories':
          final row = await isar.categoryLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.categoryLocals.put(row);
          }
          break;
        case 'products':
          final row = await isar.productLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.productLocals.put(row);
          }
          break;
        case 'inventory':
          final row = await isar.inventoryLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.inventoryLocals.put(row);
          }
          break;
        case 'warehouse_officers':
          final row = await isar.officerProfileLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.officerProfileLocals.put(row);
          }
          break;
        case 'inventory_logs':
          final logId = (payload['p_log_id'] as String?) ?? entityId;
          final logRow = await isar.inventoryLogLocals.getById(logId);
          if (logRow != null) {
            logRow.syncStatus = 'synced';
            await isar.inventoryLogLocals.put(logRow);
          }
          break;
        case 'stock_opnames':
          final row = await isar.stockOpnameLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.stockOpnameLocals.put(row);
          }
          break;
        case 'invoices':
          final row = await isar.salesInvoiceLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.salesInvoiceLocals.put(row);
          }
          break;
        case 'packings':
          final row = await isar.packingLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.packingLocals.put(row);
          }
          break;
        case 'delivery_orders':
          final row = await isar.deliveryOrderLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.deliveryOrderLocals.put(row);
          }
          break;
        case 'proof_of_deliveries':
          final row = await isar.podLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.podLocals.put(row);
          }
          break;
        case 'purchase_requests':
          final row = await isar.purchaseRequestLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.purchaseRequestLocals.put(row);
          }
          break;
        case 'goods_receipt_notes':
          final row = await isar.goodsReceiptLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.goodsReceiptLocals.put(row);
          }
          break;
        case 'grn_corrections':
          final row = await isar.grnCorrectionLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.grnCorrectionLocals.put(row);
          }
          break;
        case 'stock_batches':
          final row = await isar.stockBatchLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.stockBatchLocals.put(row);
          }
          break;
        case 'wms_tasks':
          final row = await isar.wmsTaskLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.wmsTaskLocals.put(row);
          }
          break;
        case 'notifications':
          final row = await isar.notificationLocals.getById(entityId);
          if (row != null) {
            row.syncStatus = 'synced';
            await isar.notificationLocals.put(row);
          }
          break;
      }
    });
  }

  /// Initial / delta pull seluruh tabel Master Data & Persediaan ke Isar.
  /// Khusus produk selalu membaca view **`v_products_gudang`** (tanpa HPP/Harga Jual).
  Future<void> pullMasterAndPersediaan({bool full = false}) async {
    final isar = IsarService.to.maybeDb;
    final supa = SupabaseService.to.client;
    if (isar == null || supa == null || !isOnline.value) return;

    final since = full ? null : lastSyncAt.value;

    try {
      final whRows = await pullTableDelta('warehouses', since: since);
      final supRows = await pullTableDelta('suppliers', since: since);
      final rackRows = await pullTableDelta('racks', since: since);
      final catRows = await pullTableDelta('categories', since: since);
      final prodRows = await pullTableDelta('v_products_gudang', since: since);
      final invRows = await pullTableDelta('inventory', since: since);
      final logRows = await pullTableDelta(
        'inventory_logs',
        since: full ? null : since,
        timeCol: 'created_at',
      );
      final batchRows = await pullTableDelta('stock_batches', since: since);
      final opnameRows = await pullTableDelta('stock_opnames', since: since);
      final opnameItemMap = <String, List<OpnameItemEmbed>>{};
      if (opnameRows.isNotEmpty) {
        final opnameIds =
            opnameRows.map((e) => e['id'] as String).toList();
        final rawItems = await supa
            .from('opname_items')
            .select()
            .inFilter('opname_id', opnameIds);
        for (final r in List<Map<String, dynamic>>.from(rawItems)) {
          final oid = (r['opname_id'] as String?) ?? '';
          opnameItemMap.putIfAbsent(oid, () => []).add(
                OpnameItemEmbed()
                  ..productId = (r['product_id'] as String?) ?? ''
                  ..qtySistem = (r['qty_sistem'] as num?)?.toInt() ?? 0
                  ..qtyFisik = (r['qty_fisik'] as num?)?.toInt() ?? 0
                  ..selisih = (r['selisih'] as num?)?.toInt() ?? 0
                  ..statusItem = (r['status_item'] as String?) ?? 'sesuai',
              );
        }
      }

      // Tarik Siklus Penjualan: invoices, invoice_items, packings, packing_items,
      // delivery_orders, proof_of_deliveries
      final invDocRows = await pullTableDelta('invoices', since: since);
      final invItemRows = await pullTableDelta('invoice_items', since: since);
      final packRows = await pullTableDelta('packings', since: since);
      // Ambil seluruh ID packing yang masih ada di server agar sisa duplikat
      // lokal yang sudah dihapus di Supabase ikut terbersihkan di Isar.
      final serverPackIdsRaw = await supa.from('packings').select('id');
      final serverPackIds = List<Map<String, dynamic>>.from(serverPackIdsRaw)
          .map((e) => e['id'] as String)
          .toSet();
      final packItemMap = <String, List<PackingItemEmbed>>{};
      if (packRows.isNotEmpty) {
        final packIds = packRows.map((e) => e['id'] as String).toList();
        final rawPackItems = await supa
            .from('packing_items')
            .select()
            .inFilter('packing_id', packIds);
        for (final r in List<Map<String, dynamic>>.from(rawPackItems)) {
          final pid = (r['packing_id'] as String?) ?? '';
          packItemMap.putIfAbsent(pid, () => []).add(
                PackingItemEmbed()
                  ..productId = (r['product_id'] as String?) ?? ''
                  ..koliLabel = (r['koli_label'] as String?) ?? 'Koli-1'
                  ..qtyPacked = (r['qty_packed'] as num?)?.toInt() ?? 1
                  ..satuan = (r['satuan'] as String?) ?? 'Pcs'
                  ..dimensiPLT = (r['dimensi_p_l_t'] as String?) ?? ''
                  ..catatan = (r['catatan'] as String?) ?? '',
              );
        }
      }
      final doRows = await pullTableDelta('delivery_orders', since: since);
      final podRows = await pullTableDelta('proof_of_deliveries', since: since);
      // Tarik Siklus Pembelian: purchase_requests (+ pr_items),
      // goods_receipt_notes (+ grn_items), dan grn_corrections (`corrected_at`).
      final prRows = await pullTableDelta('purchase_requests', since: since);
      final prItemMap = <String, List<PrItemEmbed>>{};
      if (prRows.isNotEmpty) {
        final prIds = prRows.map((e) => e['id'] as String).toList();
        final rawPrItems = await supa
            .from('pr_items')
            .select()
            .inFilter('pr_id', prIds);
        for (final r in List<Map<String, dynamic>>.from(rawPrItems)) {
          final pid = (r['pr_id'] as String?) ?? '';
          prItemMap.putIfAbsent(pid, () => []).add(
                PrItemEmbed()
                  ..productId = (r['product_id'] as String?) ?? ''
                  ..qtyDiminta = (r['qty_diminta'] as num?)?.toInt() ?? 1
                  ..remainingQty = (r['remaining_qty'] as num?)?.toInt() ?? 0
                  ..satuan = (r['satuan'] as String?) ?? 'Pcs'
                  ..catatan = (r['catatan'] as String?) ?? '',
              );
        }
      }
      final grnRows =
          await pullTableDelta('goods_receipt_notes', since: since);
      final grnItemMap = <String, List<GrnItemEmbed>>{};
      if (grnRows.isNotEmpty) {
        final grnIds = grnRows.map((e) => e['id'] as String).toList();
        final rawGrnItems = await supa
            .from('grn_items')
            .select()
            .inFilter('grn_id', grnIds);
        for (final r in List<Map<String, dynamic>>.from(rawGrnItems)) {
          final gid = (r['grn_id'] as String?) ?? '';
          grnItemMap.putIfAbsent(gid, () => []).add(
                GrnItemEmbed()
                  ..productId = (r['product_id'] as String?) ?? ''
                  ..qtyPo = (r['qty_po'] as num?)?.toInt() ?? 0
                  ..qtyAwal = (r['qty_awal'] as num?)?.toInt() ?? 0
                  ..qtyDiterima = (r['qty_diterima'] as num?)?.toInt() ?? 0
                  ..satuan = (r['satuan'] as String?) ?? 'Pcs'
                  ..kondisi = (r['kondisi'] as String?) ?? 'baik',
              );
        }
      }
      final grnCorrRows = await pullTableDelta(
        'grn_corrections',
        since: since,
        timeCol: 'corrected_at',
      );
      // Tarik Tugas WMS (`wms_tasks` dulu baru `wms_task_items`) & Notifikasi
      final wmsTaskRows = await pullTableDelta('wms_tasks', since: since);
      final wmsTaskItemMap = <String, List<WmsTaskItemEmbed>>{};
      if (wmsTaskRows.isNotEmpty) {
        final taskIds = wmsTaskRows.map((e) => e['id'] as String).toList();
        final rawTaskItems = await supa
            .from('wms_task_items')
            .select()
            .inFilter('task_id', taskIds);
        for (final r in List<Map<String, dynamic>>.from(rawTaskItems)) {
          final tid = (r['task_id'] as String?) ?? '';
          wmsTaskItemMap.putIfAbsent(tid, () => []).add(
                WmsTaskItemEmbed()
                  ..productId = (r['product_id'] as String?) ?? ''
                  ..rackAsalId = r['rack_asal_id'] as String?
                  ..rackTujuanId = (r['rack_tujuan_id'] as String?) ?? ''
                  ..qtyDiminta = (r['qty_diminta'] as num?)?.toInt() ?? 1
                  ..qtyDiproses = (r['qty_diproses'] as num?)?.toInt() ?? 0
                  ..satuan = (r['satuan'] as String?) ?? 'Unit',
              );
        }
      }
      final notifRows = await pullTableDelta('notifications', since: since);
      // Tarik baris profil petugas aktif agar perubahan `avatar_url` di server ikut sinkron
      final currentAuthId = supa.auth.currentUser?.id;
      final officerRow = currentAuthId != null
          ? await supa
              .from('warehouse_officers')
              .select()
              .eq('auth_user_id', currentAuthId)
              .maybeSingle()
          : null;

      await isar.writeTxn(() async {
        if (officerRow != null) {
          final id = officerRow['id'] as String;
          final existing = await isar.officerProfileLocals.getById(id);
          if (existing == null || existing.syncStatus == 'synced') {
            final remoteAvatar = officerRow['avatar_url'] as String?;
            final remoteChanged = (remoteAvatar ?? '').trim().isNotEmpty &&
                remoteAvatar != existing?.avatarUrl;
            final officer = (existing ?? OfficerProfileLocal())
              ..id = id
              ..authUserId = currentAuthId
              ..employeeCode = (officerRow['employee_code'] as String?) ??
                  existing?.employeeCode ??
                  '#GDG-00'
              ..namaLengkap = (officerRow['nama_lengkap'] as String?) ??
                  existing?.namaLengkap ??
                  'Petugas Gudang'
              ..email =
                  (officerRow['email'] as String?) ?? existing?.email ?? ''
              ..role =
                  (officerRow['role'] as String?) ?? existing?.role ?? 'gudang'
              ..warehouseId = officerRow['warehouse_id'] as String?
              ..localPhotoPath =
                  remoteChanged ? null : existing?.localPhotoPath
              ..avatarUrl = remoteAvatar
              ..status = (officerRow['status'] as String?) ??
                  existing?.status ??
                  'Aktif'
              ..joinedAt =
                  _parseNullableDate(officerRow['joined_at']) ??
                  existing?.joinedAt
              ..lastLoginAt = existing?.lastLoginAt
              ..syncStatus = 'synced'
              ..updatedAt = _parseDate(officerRow['updated_at']);
            await isar.officerProfileLocals.put(officer);
          }
        }
        for (final r in whRows) {
          final id = r['id'] as String;
          final existing = await isar.warehouseLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? WarehouseLocal())
            ..id = id
            ..kodeGudang = (r['kode_gudang'] as String?) ?? ''
            ..namaGudang = (r['nama_gudang'] as String?) ?? ''
            ..lokasiCabang = (r['lokasi_cabang'] as String?) ?? 'Kantor Pusat'
            ..alamat = r['alamat'] as String?
            ..maxSkuCapacity = (r['max_sku_capacity'] as num?)?.toInt() ?? 100
            ..isActive = (r['is_active'] as bool?) ?? true
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at'])
            ..deletedAt = _parseNullableDate(r['deleted_at']);
          await isar.warehouseLocals.put(item);
        }

        for (final r in supRows) {
          final id = r['id'] as String;
          final existing = await isar.supplierLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? SupplierLocal())
            ..id = id
            ..kodePemasok = (r['kode_pemasok'] as String?) ?? ''
            ..namaPemasok = (r['nama_pemasok'] as String?) ?? ''
            ..kategoriUtama = (r['kategori_utama'] as String?) ?? ''
            ..alamatWilayah = (r['alamat_wilayah'] as String?) ?? ''
            ..leadTime = (r['lead_time'] as String?) ?? '1-3 Hari'
            ..isActive = (r['is_active'] as bool?) ?? true
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.supplierLocals.put(item);
        }

        for (final r in rackRows) {
          final id = r['id'] as String;
          final existing = await isar.rackLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? RackLocal())
            ..id = id
            ..warehouseId = (r['warehouse_id'] as String?) ?? ''
            ..kodeRak = (r['kode_rak'] as String?) ?? ''
            ..namaRak = (r['nama_rak'] as String?) ?? ''
            ..locationType = (r['location_type'] as String?) ?? 'Gudang'
            ..maxSku = (r['max_sku'] as num?)?.toInt() ?? 50
            ..deskripsi = (r['deskripsi'] as String?) ?? ''
            ..isActive = (r['is_active'] as bool?) ?? true
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at'])
            ..deletedAt = _parseNullableDate(r['deleted_at']);
          await isar.rackLocals.put(item);
        }

        for (final r in catRows) {
          final id = r['id'] as String;
          final existing = await isar.categoryLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? CategoryLocal())
            ..id = id
            ..kodeKategori = (r['kode_kategori'] as String?) ?? ''
            ..namaKategori = (r['nama_kategori'] as String?) ?? ''
            ..tipe = (r['tipe'] as String?) ?? 'Barang'
            ..locationScope = (r['location_scope'] as String?) ?? 'Semua Lokasi'
            ..deskripsi = (r['deskripsi'] as String?) ?? ''
            ..isActive = (r['is_active'] as bool?) ?? true
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at'])
            ..deletedAt = _parseNullableDate(r['deleted_at']);
          await isar.categoryLocals.put(item);
        }

        for (final r in prodRows) {
          final id = r['id'] as String;
          final existing = await isar.productLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final remotePhotoUrl = r['photo_url'] as String?;
          final remoteChanged = (remotePhotoUrl ?? '').trim().isNotEmpty &&
              remotePhotoUrl != existing?.photoUrl;
          final item = (existing ?? ProductLocal())
            ..id = id
            ..sku = (r['sku'] as String?) ?? ''
            ..barcode = r['barcode'] as String?
            ..namaProduk = (r['nama_produk'] as String?) ?? ''
            ..categoryId = (r['category_id'] as String?) ?? ''
            ..supplierId = r['supplier_id'] as String?
            ..defaultRackId = r['default_rack_id'] as String?
            ..merek = (r['merek'] as String?) ?? 'Standar'
            ..satuan = (r['satuan'] as String?) ?? 'Pcs'
            ..taxType = (r['tax_type'] as String?) ?? 'Pajak Eksklusif'
            ..taxPercent = (r['tax_percent'] as num?)?.toInt() ?? 11
            ..typeLabel = (r['type_label'] as String?) ?? 'Standar'
            ..minStok = (r['min_stok'] as num?)?.toInt() ?? 10
            ..hargaBeli = 0
            ..hargaJual = 0
            ..posMinQty = (r['pos_min_qty'] as num?)?.toInt() ?? 1
            ..posMaxQty = (r['pos_max_qty'] as num?)?.toInt() ?? 50
            ..b2bMinQty = (r['b2b_min_qty'] as num?)?.toInt() ?? 5
            ..b2bMaxQty = (r['b2b_max_qty'] as num?)?.toInt() ?? 500
            ..deskripsi = (r['deskripsi'] as String?) ?? ''
            // Jika server membawa `photo_url` baru yang berbeda, bersihkan path lokal lama
            ..localPhotoPath =
                remoteChanged ? null : existing?.localPhotoPath
            ..photoUrl = remotePhotoUrl
            ..isActive = (r['is_active'] as bool?) ?? true
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at'])
            ..deletedAt = _parseNullableDate(r['deleted_at']);
          await isar.productLocals.put(item);
        }

        for (final r in invRows) {
          final id = r['id'] as String;
          final existing = await isar.inventoryLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? InventoryLocal())
            ..id = id
            ..productId = (r['product_id'] as String?) ?? ''
            ..warehouseId = (r['warehouse_id'] as String?) ?? ''
            ..rackId = (r['rack_id'] as String?) ?? ''
            ..qtyStok = (r['qty_stok'] as num?)?.toInt() ?? 0
            ..maxCapacity = (r['max_capacity'] as num?)?.toInt() ?? 1000
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.inventoryLocals.put(item);
        }

        for (final r in logRows) {
          final id = r['id'] as String;
          final existing = await isar.inventoryLogLocals.getById(id);
          if (existing != null) continue;
          final created = _parseDate(r['created_at']);
          final item = InventoryLogLocal()
            ..id = id
            ..productId = (r['product_id'] as String?) ?? ''
            ..warehouseId = (r['warehouse_id'] as String?) ?? ''
            ..rackId = r['rack_id'] as String?
            ..officerId = r['officer_id'] as String?
            ..mutationCategory =
                (r['mutation_category'] as String?) ?? 'Penyesuaian'
            ..tipeMutasi = (r['tipe_mutasi'] as String?) ?? 'penyesuaian_manual'
            ..refDocNo = (r['ref_doc_no'] as String?) ?? '-'
            ..qtySebelum = (r['qty_sebelum'] as num?)?.toInt() ?? 0
            ..qtyPerubahan = (r['qty_perubahan'] as num?)?.toInt() ?? 0
            ..qtySaldoAkhir = (r['qty_saldo_akhir'] as num?)?.toInt() ?? 0
            ..catatan = (r['catatan'] as String?) ?? ''
            ..createdAt = created
            ..syncStatus = 'synced'
            ..updatedAt = created;
          await isar.inventoryLogLocals.put(item);
        }

        for (final r in batchRows) {
          final id = r['id'] as String;
          final existing = await isar.stockBatchLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? StockBatchLocal())
            ..id = id
            ..productId = (r['product_id'] as String?) ?? ''
            ..warehouseId = (r['warehouse_id'] as String?) ?? ''
            ..rackId = (r['rack_id'] as String?) ?? ''
            ..grnId = r['grn_id'] as String?
            ..receivedAt = _parseDate(r['received_at'])
            ..qtyRemaining = (r['qty_remaining'] as num?)?.toInt() ?? 0
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.stockBatchLocals.put(item);
        }

        for (final r in opnameRows) {
          final id = r['id'] as String;
          final existing = await isar.stockOpnameLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? StockOpnameLocal())
            ..id = id
            ..noOpname = (r['no_opname'] as String?) ?? ''
            ..tanggalOpname = _parseDate(r['tanggal_opname'])
            ..warehouseId = (r['warehouse_id'] as String?) ?? ''
            ..filterKategori =
                (r['filter_kategori'] as String?) ?? 'Semua Kategori'
            ..filterMerek = (r['filter_merek'] as String?) ?? 'Semua Merek'
            ..officerId = r['officer_id'] as String?
            ..totalItemDiperiksa =
                (r['total_item_diperiksa'] as num?)?.toInt() ?? 0
            ..totalItemSusut = (r['total_item_susut'] as num?)?.toInt() ?? 0
            ..totalItemSurplus =
                (r['total_item_surplus'] as num?)?.toInt() ?? 0
            ..catatan = (r['catatan'] as String?) ?? ''
            ..status = (r['status'] as String?) ?? 'menghitung'
            ..completedAt = _parseNullableDate(r['completed_at'])
            ..items = opnameItemMap[id] ?? existing?.items ?? []
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.stockOpnameLocals.put(item);
        }

        for (final r in invDocRows) {
          final id = r['id'] as String;
          final existing = await isar.salesInvoiceLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? SalesInvoiceLocal())
            ..id = id
            ..noInvoice = (r['no_invoice'] as String?) ?? ''
            ..customerName = (r['customer_name'] as String?) ?? ''
            ..customerAddress = (r['customer_address'] as String?) ?? ''
            ..tanggalInvoice = _parseDate(r['tanggal_invoice'])
            ..isWalkIn = (r['is_walk_in'] as bool?) ?? false
            ..catatan = (r['catatan'] as String?) ?? ''
            ..status = (r['status'] as String?) ?? 'menunggu_packing'
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.salesInvoiceLocals.put(item);
        }

        for (final r in invItemRows) {
          final id = r['id'] as String;
          final existing = await isar.invoiceItemLocals.getById(id);
          final item = (existing ?? InvoiceItemLocal())
            ..id = id
            ..invoiceId = (r['invoice_id'] as String?) ?? ''
            ..productId = (r['product_id'] as String?) ?? ''
            ..qtyDipesan = (r['qty_dipesan'] as num?)?.toInt() ?? 1
            ..satuan = (r['satuan'] as String?) ?? 'Pcs'
            ..catatan = (r['catatan'] as String?) ?? ''
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.invoiceItemLocals.put(item);
        }

        for (final r in packRows) {
          final id = r['id'] as String;
          final existing = await isar.packingLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? PackingLocal())
            ..id = id
            ..noPacking = (r['no_packing'] as String?) ?? ''
            ..invoiceId = (r['invoice_id'] as String?) ?? ''
            ..officerId = r['officer_id'] as String?
            ..tanggalPacking = _parseDate(r['tanggal_packing'])
            ..totalKoli = (r['total_koli'] as num?)?.toInt() ?? 1
            ..catatan = (r['catatan'] as String?) ?? ''
            ..status = (r['status'] as String?) ?? 'sudah_dipacking'
            ..items = packItemMap[id] ?? existing?.items ?? []
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.packingLocals.put(item);
        }

        final cleanedPacks =
            await SalesCycleRepository.deduplicateActivePackingsInTxn(
          isar,
          serverPackIds: serverPackIds,
        );
        if (cleanedPacks > 0) {
          debugPrint(
            '[SyncEngine][PACKING][CLEANUP] Menghapus $cleanedPacks duplikat / '
            'sisa packing lokal yang sudah dihapus di Supabase.',
          );
        }

        for (final r in doRows) {
          final id = r['id'] as String;
          final existing = await isar.deliveryOrderLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? DeliveryOrderLocal())
            ..id = id
            ..noSj = (r['no_sj'] as String?) ?? ''
            ..packingId = (r['packing_id'] as String?) ?? ''
            ..warehouseId = (r['warehouse_id'] as String?) ?? ''
            ..officerId = r['officer_id'] as String?
            ..tanggalKirim = _parseDate(r['tanggal_kirim'])
            ..jenisPengiriman =
                (r['jenis_pengiriman'] as String?) ?? 'Ekspedisi / Kurir'
            ..ekspedisi = (r['ekspedisi'] as String?) ?? ''
            ..noResi = (r['no_resi'] as String?) ?? ''
            ..namaSupir = (r['nama_supir'] as String?) ?? ''
            ..noPolisi = (r['no_polisi'] as String?) ?? ''
            ..penerimaNama = (r['penerima_nama'] as String?) ?? ''
            ..alamatKirim = (r['alamat_kirim'] as String?) ?? ''
            ..catatan = (r['catatan'] as String?) ?? ''
            ..status = (r['status'] as String?) ?? 'dalam_pengiriman'
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.deliveryOrderLocals.put(item);
        }

        for (final r in podRows) {
          final id = r['id'] as String;
          final existing = await isar.podLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final remoteUrl = r['foto_bukti_url'] as String?;
          final remoteChanged = (remoteUrl ?? '').trim().isNotEmpty &&
              remoteUrl != existing?.fotoBuktiUrl;
          final item = (existing ?? PodLocal())
            ..id = id
            ..deliveryOrderId = (r['delivery_order_id'] as String?) ?? ''
            ..namaPenerima = (r['nama_penerima'] as String?) ?? ''
            ..kondisiBarang = (r['kondisi_barang'] as String?) ?? 'baik'
            ..localPhotoPath =
                remoteChanged ? null : existing?.localPhotoPath
            ..fotoBuktiUrl = remoteUrl
            ..tanggalPod = _parseDate(r['tanggal_pod'])
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.podLocals.put(item);
        }

        for (final r in prRows) {
          final id = r['id'] as String;
          final existing = await isar.purchaseRequestLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? PurchaseRequestLocal())
            ..id = id
            ..noPr = (r['no_pr'] as String?) ?? ''
            ..noPoReferensi = r['no_po_referensi'] as String?
            ..warehouseId = (r['warehouse_id'] as String?) ?? ''
            ..supplierId = r['supplier_id'] as String?
            ..officerId = r['officer_id'] as String?
            ..tanggalPr = _parseDate(r['tanggal_pr'])
            ..tanggalPengiriman = _parseDate(r['tanggal_pengiriman'])
            ..catatan = (r['catatan'] as String?) ?? ''
            ..lampiranFile = r['lampiran_file'] as String?
            ..status = (r['status'] as String?) ?? 'menunggu_persetujuan'
            ..items = prItemMap[id] ?? existing?.items ?? []
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.purchaseRequestLocals.put(item);
        }

        for (final r in grnRows) {
          final id = r['id'] as String;
          final existing = await isar.goodsReceiptLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? GoodsReceiptLocal())
            ..id = id
            ..noGrn = (r['no_grn'] as String?) ?? ''
            ..prId = r['pr_id'] as String?
            ..noPo = (r['no_po'] as String?) ?? ''
            ..noSuratJalan = (r['no_surat_jalan'] as String?) ?? ''
            ..supplierId = (r['supplier_id'] as String?) ?? ''
            ..warehouseId = (r['warehouse_id'] as String?) ?? ''
            ..officerId = r['officer_id'] as String?
            ..kurir = (r['kurir'] as String?) ?? 'Kurir Internal'
            ..tanggalTerima = _parseDate(r['tanggal_terima'])
            ..receivedAt = _parseDate(r['received_at'])
            ..kondisi = (r['kondisi'] as String?) ?? 'baik'
            ..catatan = (r['catatan'] as String?) ?? ''
            ..status = (r['status'] as String?) ?? 'diterima'
            ..items = grnItemMap[id] ?? existing?.items ?? []
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.goodsReceiptLocals.put(item);
        }

        for (final r in grnCorrRows) {
          final id = r['id'] as String;
          final existing = await isar.grnCorrectionLocals.getById(id);
          if (existing != null) continue;
          final corrected = _parseDate(r['corrected_at']);
          final item = GrnCorrectionLocal()
            ..id = id
            ..grnId = (r['grn_id'] as String?) ?? ''
            ..productId = (r['product_id'] as String?) ?? ''
            ..qtySebelum = (r['qty_sebelum'] as num?)?.toInt() ?? 0
            ..qtySesudah = (r['qty_sesudah'] as num?)?.toInt() ?? 0
            ..alasanKoreksi = (r['alasan_koreksi'] as String?) ?? ''
            ..officerId = r['officer_id'] as String?
            ..correctedAt = corrected
            ..syncStatus = 'synced'
            ..updatedAt = corrected;
          await isar.grnCorrectionLocals.put(item);
        }

        for (final r in wmsTaskRows) {
          final id = r['id'] as String;
          final existing = await isar.wmsTaskLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? WmsTaskLocal())
            ..id = id
            ..noTugas = (r['no_tugas'] as String?) ?? ''
            ..tipeTugas = (r['tipe_tugas'] as String?) ?? 'transfer'
            ..docTypeLabel = (r['doc_type_label'] as String?) ?? 'Transfer Stok'
            ..warehouseId = (r['warehouse_id'] as String?) ?? ''
            ..createdById = r['created_by_id'] as String?
            ..assignedToId = r['assigned_to_id'] as String?
            ..prioritas = (r['prioritas'] as String?) ?? 'Normal'
            ..targetDate = _parseDate(r['target_date'])
            ..kemajuanPersen = (r['kemajuan_persen'] as num?)?.toInt() ?? 0
            ..status = (r['status'] as String?) ?? 'menunggu'
            ..startedAt = _parseNullableDate(r['started_at'])
            ..finishedAt = _parseNullableDate(r['finished_at'])
            ..items = wmsTaskItemMap[id] ?? existing?.items ?? []
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.wmsTaskLocals.put(item);
        }

        for (final r in notifRows) {
          final id = r['id'] as String;
          final existing = await isar.notificationLocals.getById(id);
          if (existing != null && existing.syncStatus != 'synced') continue;
          final item = (existing ?? NotificationLocal())
            ..id = id
            ..warehouseId = r['warehouse_id'] as String?
            ..recipientUserId = r['recipient_user_id'] as String?
            ..title = (r['title'] as String?) ?? ''
            ..message = (r['message'] as String?) ?? ''
            ..sourceModule = (r['source_module'] as String?) ?? ''
            ..category = (r['category'] as String?) ?? 'Logistik'
            ..refCode = (r['ref_code'] as String?) ?? ''
            ..actionLabel = (r['action_label'] as String?) ?? 'Lihat Detail'
            ..actionHint = (r['action_hint'] as String?) ?? ''
            ..notifType = (r['notif_type'] as String?) ?? 'packing'
            ..isAlert = (r['is_alert'] as bool?) ?? false
            ..isRead = (r['is_read'] as bool?) ?? false
            ..createdAt = _parseDate(r['created_at'])
            ..syncStatus = 'synced'
            ..updatedAt = _parseDate(r['updated_at']);
          await isar.notificationLocals.put(item);
        }
      });

      await _stampLastSync(isar);
      dataVersion.value += 1;
      debugPrint(
        '[SyncEngine][PULL OK] wh=${whRows.length}, sup=${supRows.length}, '
        'rack=${rackRows.length}, cat=${catRows.length}, prod=${prodRows.length}, '
        'inv=${invRows.length}, log=${logRows.length}, '
        'batch=${batchRows.length}, opname=${opnameRows.length}, '
        'salesInv=${invDocRows.length}, pack=${packRows.length}, do=${doRows.length}, pod=${podRows.length}, '
        'pr=${prRows.length}, grn=${grnRows.length}, grnCorr=${grnCorrRows.length}, '
        'wmsTask=${wmsTaskRows.length}, notif=${notifRows.length}',
      );
      // Auto-upload gambar lokal Isar (`products`, `avatars`, `pod-evidences`)
      // yang kolom URL-nya masih kosong di Supabase.
      await syncPendingPhotos();
    } catch (e) {
      lastSyncError.value = e.toString();
      debugPrint('[SyncEngine] Gagal pull master & persediaan: $e');
    }
  }

  Future<void> _stampLastSync(Isar isar) async {
    final now = DateTime.now().toUtc();
    lastSyncAt.value = now;
    await isar.writeTxn(() async {
      final settings =
          await isar.appSettingsLocals.get(0) ?? AppSettingsLocal();
      settings.lastSyncAt = now;
      await isar.appSettingsLocals.put(settings);
    });
  }

  /// Mengambil delta baris dari tabel/view Supabase berdasarkan kolom waktu.
  Future<List<Map<String, dynamic>>> pullTableDelta(
    String tableName, {
    DateTime? since,
    String timeCol = 'updated_at',
  }) async {
    final supa = SupabaseService.to.client;
    if (supa == null || !isOnline.value) return const [];

    var query = supa.from(tableName).select();
    if (since != null) {
      query = query.gt(timeCol, since.toUtc().toIso8601String());
    }
    final rows = await query;
    return List<Map<String, dynamic>>.from(rows);
  }

  /// Mengubah string ISO-8601 menjadi `DateTime` UTC (fallback waktu sekarang).
  DateTime _parseDate(dynamic v) => v is String
      ? (DateTime.tryParse(v)?.toUtc() ?? DateTime.now().toUtc())
      : DateTime.now().toUtc();

  /// Mengubah string ISO-8601 nullable menjadi `DateTime?` UTC.
  DateTime? _parseNullableDate(dynamic v) =>
      v is String ? DateTime.tryParse(v)?.toUtc() : null;
}
