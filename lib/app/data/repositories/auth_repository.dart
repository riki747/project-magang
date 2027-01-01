import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../local/collections/local_only_collections.dart';
import '../local/collections/master_collections.dart';
import '../local/isar_service.dart';
import '../remote/supabase_service.dart';
import '../sync/sync_engine.dart';

class CachedOfficerInfo {
  final OfficerProfileLocal officer;
  final String warehouseName;

  const CachedOfficerInfo({
    required this.officer,
    required this.warehouseName,
  });
}

/// ============================================================================
/// AUTH REPOSITORY - Supabase Auth + Session Cache Isar (`AuthSessionLocal`)
/// ============================================================================
class AuthRepository {
  AuthRepository._();

  static Isar? get _isar =>
      Get.isRegistered<IsarService>() ? IsarService.to.maybeDb : null;

  static SupabaseClient? get _supa =>
      Get.isRegistered<SupabaseService>() ? SupabaseService.to.client : null;

  static SyncEngine? get _sync =>
      Get.isRegistered<SyncEngine>() ? SyncEngine.to : null;

  static bool get isSupabaseConfigured =>
      Get.isRegistered<SupabaseService>() &&
      SupabaseService.to.isConfigured.value;

  /// Login ke Supabase Auth, ambil `warehouse_officers` by `auth_user_id`,
  /// simpan ke `AuthSessionLocal` & `OfficerProfileLocal`, lalu initial pull sync.
  static Future<({bool ok, String? error, CachedOfficerInfo? data})> signIn({
    required String email,
    required String password,
  }) async {
    final supa = _supa;
    if (supa == null) {
      return (
        ok: false,
        error: 'Konfigurasi Supabase belum aktif.',
        data: null,
      );
    }

    try {
      final res = await supa.auth.signInWithPassword(
        email: email,
        password: password,
      );
      final user = res.user;
      if (user == null) {
        return (ok: false, error: 'Sesi pengguna tidak ditemukan.', data: null);
      }

      // Ambil profil petugas dari `warehouse_officers` berdasarkan `auth_user_id`
      final officerRow = await supa
          .from('warehouse_officers')
          .select()
          .eq('auth_user_id', user.id)
          .maybeSingle();

      if (officerRow == null) {
        await supa.auth.signOut();
        return (
          ok: false,
          error:
              'Akun Auth belum ditautkan ke tabel warehouse_officers (auth_user_id).',
          data: null,
        );
      }

      final now = DateTime.now().toUtc();
      final officerId = officerRow['id'] as String;
      final isar = _isar;
      final existingOfficer =
          isar != null ? await isar.officerProfileLocals.getById(officerId) : null;
      final remoteAvatarUrl = officerRow['avatar_url'] as String?;
      final remoteAvatarChanged = (remoteAvatarUrl ?? '').trim().isNotEmpty &&
          remoteAvatarUrl != existingOfficer?.avatarUrl;
      // Pertahankan foto lokal yang belum sempat ter-upload saat masih offline
      final keepPendingAvatar =
          existingOfficer != null && existingOfficer.syncStatus != 'synced';

      final officer = OfficerProfileLocal()
        ..id = officerId
        ..authUserId = user.id
        ..employeeCode = (officerRow['employee_code'] as String?) ?? '#GDG-00'
        ..namaLengkap = (officerRow['nama_lengkap'] as String?) ?? 'Petugas Gudang'
        ..email = (officerRow['email'] as String?) ?? email
        ..role = (officerRow['role'] as String?) ?? 'gudang'
        ..warehouseId = officerRow['warehouse_id'] as String?
        ..localPhotoPath = keepPendingAvatar
            ? existingOfficer.localPhotoPath
            : (remoteAvatarChanged ? null : existingOfficer?.localPhotoPath)
        ..avatarUrl = keepPendingAvatar
            ? existingOfficer.avatarUrl
            : remoteAvatarUrl
        ..status = (officerRow['status'] as String?) ?? 'Aktif'
        ..joinedAt = _parseDate(officerRow['joined_at']) ?? now
        ..lastLoginAt = now
        ..syncStatus = keepPendingAvatar ? existingOfficer.syncStatus : 'synced'
        ..updatedAt = now;

      String warehouseName = 'Gudang Utama';
      if (isar != null) {
        await isar.writeTxn(() async {
          await isar.officerProfileLocals.put(officer);
          final session = AuthSessionLocal()
            ..officerId = officer.id
            ..email = officer.email
            ..activeWarehouseId = officer.warehouseId
            ..lastLoginAt = now;
          await isar.authSessionLocals.put(session);
        });
      }

      // Initial pull sync Master Data & Persediaan dari Supabase ke Isar
      await _sync?.pullMasterAndPersediaan(full: true);

      if (isar != null && officer.warehouseId != null) {
        final wh = await isar.warehouseLocals.getById(officer.warehouseId!);
        if (wh != null) warehouseName = wh.namaGudang;
      }

      return (
        ok: true,
        error: null,
        data: CachedOfficerInfo(officer: officer, warehouseName: warehouseName),
      );
    } on AuthException catch (e) {
      return (ok: false, error: e.message, data: null);
    } catch (e) {
      debugPrint('[AuthRepository] Gagal signIn: $e');
      return (ok: false, error: 'Gagal terhubung ke server: $e', data: null);
    }
  }

  /// Muat profil petugas terakhir dari cache Isar offline
  static Future<CachedOfficerInfo?> loadCachedOfficer() async {
    final isar = _isar;
    if (isar == null) return null;

    final session = await isar.authSessionLocals.get(0);
    final officer = session?.officerId != null
        ? await isar.officerProfileLocals.getById(session!.officerId!)
        : await isar.officerProfileLocals.where().findFirst();
    if (officer == null) return null;

    String whName = 'Gudang Utama';
    if (officer.warehouseId != null) {
      final wh = await isar.warehouseLocals.getById(officer.warehouseId!);
      if (wh != null) whName = wh.namaGudang;
    }
    return CachedOfficerInfo(officer: officer, warehouseName: whName);
  }

  /// Perbarui nama & email petugas (tulis Isar -> antre sync Supabase)
  static Future<bool> updateOfficerProfile({
    required String name,
    required String email,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return false;

    final cached = await loadCachedOfficer();
    if (cached == null) return false;

    final officer = cached.officer
      ..namaLengkap = name
      ..email = email
      ..syncStatus = 'pending_update'
      ..updatedAt = DateTime.now().toUtc();

    await isar.writeTxn(() async {
      await isar.officerProfileLocals.put(officer);
      final session = await isar.authSessionLocals.get(0) ?? AuthSessionLocal();
      session.email = email;
      await isar.authSessionLocals.put(session);
    });

    // Online -> langsung kirim ke Supabase (tanpa antrean). Offline/gagal -> masuk antrean.
    final pushed = await sync.executeOrQueue(
      entityType: 'warehouse_officers',
      entityId: officer.id,
      operation: 'update',
      payload: {
        'id': officer.id,
        'nama_lengkap': officer.namaLengkap,
        'email': officer.email,
      },
    );
    debugPrint(
      '[AuthRepository] updateOfficerProfile ${officer.email} -> '
      '${pushed ? "DIRECT PUSH OK" : "DIANTREKAN / GAGAL"}',
    );
    return true;
  }

  /// Menyimpan perubahan foto profil petugas (offline-first):
  /// simpan path lokal di `OfficerProfileLocal` dulu, lalu upload otomatis ke
  /// bucket `avatars/{officerId}.{ext}` dan perbarui `warehouse_officers.avatar_url`.
  static Future<bool> updateOfficerAvatar({
    required String? localPhotoPath,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return false;

    final cached = await loadCachedOfficer();
    if (cached == null) return false;

    final trimmed = localPhotoPath?.trim() ?? '';
    final officer = cached.officer
      ..localPhotoPath = trimmed.isEmpty ? null : trimmed
      ..avatarUrl = null
      ..syncStatus = 'pending_update'
      ..updatedAt = DateTime.now().toUtc();

    await isar.writeTxn(() async {
      await isar.officerProfileLocals.put(officer);
    });

    final payload = <String, dynamic>{'id': officer.id};
    if (trimmed.isEmpty) {
      payload['avatar_url'] = null;
    } else {
      payload['_upload_avatar_from_isar'] = true;
    }

    final pushed = await sync.executeOrQueue(
      entityType: 'warehouse_officers',
      entityId: officer.id,
      operation: 'update',
      payload: payload,
    );
    debugPrint(
      '[AuthRepository][AVATAR] ${trimmed.isEmpty ? "HAPUS" : "UPDATE"} '
      'officer=${officer.id} -> ${pushed ? "DIRECT PUSH OK" : "DIANTREKAN / OFFLINE"}',
    );
    return pushed;
  }

  /// Memperbarui kata sandi pengguna aktif di Supabase Auth.
  static Future<({bool ok, String? error})> updatePassword(
      String newPassword) async {
    final supa = _supa;
    if (supa == null) return (ok: true, error: null);
    try {
      await supa.auth.updateUser(UserAttributes(password: newPassword));
      debugPrint('[AuthRepository] updatePassword berhasil');
      return (ok: true, error: null);
    } on AuthException catch (e) {
      debugPrint('[AuthRepository][ERROR] updatePassword AuthException: ${e.message}');
      return (ok: false, error: e.message);
    } catch (e) {
      debugPrint('[AuthRepository][ERROR] updatePassword: $e');
      return (ok: false, error: '$e');
    }
  }

  /// Keluar dari sesi Supabase Auth dan hapus cache `AuthSessionLocal`.
  static Future<void> signOut() async {
    try {
      await _supa?.auth.signOut();
      debugPrint('[AuthRepository] signOut Supabase berhasil');
    } catch (e) {
      debugPrint('[AuthRepository] signOut warning: $e');
    }
    final isar = _isar;
    if (isar != null) {
      await isar.writeTxn(() async {
        await isar.authSessionLocals.delete(0);
      });
      debugPrint('[AuthRepository] Cache AuthSessionLocal dihapus');
    }
  }

  /// Mengubah string ISO-8601 nullable menjadi `DateTime?` UTC.
  static DateTime? _parseDate(dynamic v) =>
      v is String ? DateTime.tryParse(v)?.toUtc() : null;
}
