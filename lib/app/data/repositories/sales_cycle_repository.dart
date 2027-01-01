import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';

import '../../modules/aktivitas/siklus_penjualan/controllers/siklus_penjualan_controller.dart';
import '../../widgets/fullscreen_image_viewer.dart';
import '../local/collections/master_collections.dart';
import '../local/collections/ops_collections.dart';
import '../local/collections/transaction_collections.dart';
import '../local/isar_service.dart';
import '../sync/sync_engine.dart';
import 'auth_repository.dart';

/// Record tampilan untuk daftar Faktur Menunggu Packing di [AktivitasView]
typedef SalesInvoiceSummary = ({
  String code,
  String customer,
  String date,
  String note,
  bool isWalkIn,
});

/// Record tampilan untuk Daftar Pengepakan di [AktivitasView]
typedef SalesPackingSummary = ({
  String code,
  String invoice,
  String officer,
  String koli,
  String date,
  String status,
  bool isCancelled,
});

/// Record tampilan untuk Daftar Surat Jalan di [AktivitasView]
typedef SalesDeliverySummary = ({
  String code,
  String invoice,
  String date,
  String courier,
  String receiver,
  String status,
  bool isConfirmed,
});

/// Detail lengkap Surat Jalan + POD saat membuka [DetailSuratJalanView]
class DeliveryDetailBundle {
  final String deliveryOrderId;
  final String? invoiceId;
  final String warehouseId;
  final String sjCode;
  final String invoiceCode;
  final String customerName;
  final String shipType;
  final String courier;
  final String trackingNo;
  final String driverName;
  final String plateNo;
  final String receiverName;
  final String address;
  final String note;
  final String shipDate;
  final String podReceiver;
  final String podCondition;
  final String podTime;
  final String podPhotoPath;
  final bool isPodConfirmed;
  final List<KoliItem> items;

  const DeliveryDetailBundle({
    required this.deliveryOrderId,
    required this.invoiceId,
    required this.warehouseId,
    required this.sjCode,
    required this.invoiceCode,
    required this.customerName,
    required this.shipType,
    required this.courier,
    required this.trackingNo,
    required this.driverName,
    required this.plateNo,
    required this.receiverName,
    required this.address,
    required this.note,
    required this.shipDate,
    required this.podReceiver,
    required this.podCondition,
    required this.podTime,
    required this.podPhotoPath,
    required this.isPodConfirmed,
    required this.items,
  });
}

/// ============================================================================
/// SALES CYCLE REPOSITORY - Siklus Penjualan (Isar <-> Supabase)
/// ============================================================================
/// Menangani seluruh alur 4 langkah Siklus Penjualan:
/// 1. Pull daftar `invoices` (`menunggu_packing`), `packings`, `delivery_orders`
/// 2. `savePacking` -> simpan `PackingLocal` (`packings` + `packing_items`) &
///    update status `invoices`
/// 3. `submitDeliveryOrder` -> simpan `DeliveryOrderLocal` (`delivery_orders`),
///    update `invoices` -> `'dikirim'`, & potong stok fisik via RPC
///    `apply_stock_mutation` (`keluar_sj` di `inventory` & `inventory_logs`)
/// 4. `savePod` -> simpan `PodLocal` (`proof_of_deliveries` + upload foto ke
///    bucket `pod-evidences`), update `delivery_orders` -> `'dikonfirmasi_pod'`
///    & `invoices` -> `'selesai'`
/// ============================================================================
class SalesCycleRepository {
  SalesCycleRepository._();

  static Isar? get _isar =>
      Get.isRegistered<IsarService>() ? IsarService.to.maybeDb : null;

  static SyncEngine? get _sync =>
      Get.isRegistered<SyncEngine>() ? SyncEngine.to : null;

  static bool get hasLocalData => _isar != null;

  static const _shortMonths = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  static String formatShortDate(DateTime d) {
    final local = d.toLocal();
    return '${local.day.toString().padLeft(2, '0')} '
        '${_shortMonths[local.month - 1]} ${local.year}';
  }

  static String formatDateTime(DateTime d) {
    final local = d.toLocal();
    return '${formatShortDate(local)} '
        '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }

  static String _toIsoDate(DateTime d) {
    return '${d.year.toString().padLeft(4, '0')}-'
        '${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }

  static String _docCode(String prefix) {
    final hex = DateTime.now()
        .millisecondsSinceEpoch
        .toRadixString(16)
        .toUpperCase();
    final tail = hex.length > 6 ? hex.substring(hex.length - 6) : hex;
    return '$prefix-$tail';
  }

  /// Memuat daftar Faktur Menunggu Packing, Daftar Pengepakan, dan Surat Jalan
  /// dari Isar lokal untuk tampilan utama tab Siklus Penjualan.
  static Future<
      ({
        List<SalesInvoiceSummary> invoices,
        List<SalesPackingSummary> packings,
        List<SalesDeliverySummary> deliveries,
      })> loadLists() async {
    final isar = _isar;
    if (isar == null) {
      return (
        invoices: const <SalesInvoiceSummary>[],
        packings: const <SalesPackingSummary>[],
        deliveries: const <SalesDeliverySummary>[],
      );
    }

    final invRows = await isar.salesInvoiceLocals.where().findAll();
    final removedDups = await isar.writeTxn(
      () => deduplicateActivePackingsInTxn(isar),
    );
    if (removedDups > 0) {
      debugPrint(
        '[SalesCycleRepo][DEDUP] Menghapus $removedDups duplikat PackingLocal per invoiceId.',
      );
    }
    final packRows = await isar.packingLocals.where().findAll();
    final doRows = await isar.deliveryOrderLocals.where().findAll();
    final officers = await isar.officerProfileLocals.where().findAll();

    final invMap = {for (final i in invRows) i.id: i};
    final packMap = {for (final p in packRows) p.id: p};
    final offMap = {for (final o in officers) o.id: o.namaLengkap};

    invRows.sort((a, b) => b.tanggalInvoice.compareTo(a.tanggalInvoice));
    packRows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    doRows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    final invoices = invRows
        .where((i) => i.status == 'menunggu_packing')
        .map<SalesInvoiceSummary>((i) => (
              code: i.noInvoice,
              customer: i.customerName,
              date: formatShortDate(i.tanggalInvoice),
              note: i.catatan,
              isWalkIn: i.isWalkIn,
            ))
        .toList();

    final packedWithDoIds = doRows.map((d) => d.packingId).toSet();

    // Tampilkan hanya dokumen packing operasional gudang yang belum memiliki Surat Jalan
    final packings = packRows
        .where(
          (p) => p.status != 'dibatalkan' && !packedWithDoIds.contains(p.id),
        )
        .map<SalesPackingSummary>((p) {
      final inv = invMap[p.invoiceId];
      final statusLabel =
          p.status == 'draf' ? 'Menunggu' : 'Sudah Dipacking';
      return (
        code: p.noPacking,
        invoice: inv?.noInvoice ?? '-',
        officer: offMap[p.officerId] ?? 'Petugas Gudang',
        koli: '${p.totalKoli} Koli',
        date: formatShortDate(p.tanggalPacking),
        status: statusLabel,
        isCancelled: false,
      );
    }).toList();

    final deliveries = doRows.map<SalesDeliverySummary>((d) {
      final pack = packMap[d.packingId];
      final inv = pack != null ? invMap[pack.invoiceId] : null;
      final confirmed = d.status == 'dikonfirmasi_pod';
      return (
        code: d.noSj,
        invoice: inv?.noInvoice ?? '-',
        date: formatShortDate(d.tanggalKirim),
        courier: d.ekspedisi.isNotEmpty ? d.ekspedisi : d.jenisPengiriman,
        receiver: 'Penerima: ${d.penerimaNama}',
        status: confirmed ? 'Dikonfirmasi' : 'Dalam Pengiriman',
        isConfirmed: confirmed,
      );
    }).toList();

    return (invoices: invoices, packings: packings, deliveries: deliveries);
  }

  /// Helper bersama (wajib dipanggil di dalam `isar.writeTxn`) untuk membersihkan
  /// baris `PackingLocal` yang sudah dihapus di Supabase serta memastikan
  /// maksimal 1 packing aktif per `invoiceId` di Isar.
  static Future<int> deduplicateActivePackingsInTxn(
    Isar isar, {
    Set<String>? serverPackIds,
  }) async {
    int deletedCount = 0;
    if (serverPackIds != null) {
      final allLocal = await isar.packingLocals.where().findAll();
      final missingOnServer = allLocal
          .where((p) =>
              p.syncStatus == 'synced' && !serverPackIds.contains(p.id))
          .map((p) => p.isarId)
          .toList();
      if (missingOnServer.isNotEmpty) {
        await isar.packingLocals.deleteAll(missingOnServer);
        deletedCount += missingOnServer.length;
      }
    }

    final remaining = await isar.packingLocals.where().findAll();
    final activeByInvoice = <String, List<PackingLocal>>{};
    for (final p in remaining) {
      if (p.status == 'dibatalkan') continue;
      activeByInvoice.putIfAbsent(p.invoiceId, () => []).add(p);
    }
    final dupIds = <int>[];
    for (final group in activeByInvoice.values) {
      if (group.length <= 1) continue;
      group.sort((a, b) {
        if (serverPackIds != null) {
          final aServer = serverPackIds.contains(a.id) ? 1 : 0;
          final bServer = serverPackIds.contains(b.id) ? 1 : 0;
          if (aServer != bServer) return bServer.compareTo(aServer);
        }
        final aSynced = a.syncStatus == 'synced' ? 1 : 0;
        final bSynced = b.syncStatus == 'synced' ? 1 : 0;
        if (aSynced != bSynced) return bSynced.compareTo(aSynced);
        return b.updatedAt.compareTo(a.updatedAt);
      });
      for (var i = 1; i < group.length; i++) {
        dupIds.add(group[i].isarId);
      }
    }
    if (dupIds.isNotEmpty) {
      await isar.packingLocals.deleteAll(dupIds);
      deletedCount += dupIds.length;
    }
    return deletedCount;
  }

  /// Mengambil daftar item produk dari faktur (`InvoiceItemLocal`) untuk Step 2.
  static Future<
      ({
        String? invoiceId,
        String customerAddress,
        List<KoliItem> items,
      })> loadInvoiceItems(String invoiceCode) async {
    final isar = _isar;
    if (isar == null) {
      return (invoiceId: null, customerAddress: '', items: <KoliItem>[]);
    }

    final inv = await isar.salesInvoiceLocals
        .filter()
        .noInvoiceEqualTo(invoiceCode)
        .findFirst();
    if (inv == null) {
      return (invoiceId: null, customerAddress: '', items: <KoliItem>[]);
    }

    final rawItems = await isar.invoiceItemLocals
        .filter()
        .invoiceIdEqualTo(inv.id)
        .findAll();
    final prods = await isar.productLocals.where().findAll();
    final cats = await isar.categoryLocals.where().findAll();
    final invs = await isar.inventoryLocals.where().findAll();
    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final activeWhId = cachedOfficer?.officer.warehouseId;

    final prodMap = {for (final p in prods) p.id: p};
    final catMap = {for (final c in cats) c.id: c.namaKategori};

    final kolis = List.generate(rawItems.length, (i) {
      final row = rawItems[i];
      final prod = prodMap[row.productId];
      // Hitung sisa stok tersedia di gudang aktif (fallback seluruh gudang jika kosong)
      final matchingInvs = invs.where((invRow) {
        if (invRow.productId != row.productId) return false;
        return activeWhId == null || invRow.warehouseId == activeWhId;
      });
      final availStock = matchingInvs.fold<int>(0, (s, x) => s + x.qtyStok);

      return KoliItem(
        productId: row.productId,
        koliLabel: 'Koli-${i + 1}',
        productName: prod?.namaProduk ?? 'Produk Gudang',
        sku: prod?.sku ?? '-',
        category: prod != null
            ? (catMap[prod.categoryId] ?? 'Audio & Multimedia')
            : 'Audio & Multimedia',
        qty: row.qtyDipesan,
        unit: row.satuan,
        dimension: '20x15x10 cm',
        note: row.catatan,
        availableStock: availStock,
      );
    });

    return (
      invoiceId: inv.id,
      customerAddress: inv.customerAddress,
      items: kolis,
    );
  }

  /// Memuat detail dokumen Pengepakan yang sudah tersimpan di Isar (Step 3).
  static Future<
      ({
        String? packingId,
        String? invoiceId,
        String customerName,
        String customerAddress,
        String packedAt,
        String note,
        List<KoliItem> items,
      })?> loadPackingDetail(String packingCode) async {
    final isar = _isar;
    if (isar == null) return null;

    final pack = await isar.packingLocals
        .filter()
        .noPackingEqualTo(packingCode)
        .findFirst();
    if (pack == null) return null;

    final inv = await isar.salesInvoiceLocals.getById(pack.invoiceId);
    final prods = await isar.productLocals.where().findAll();
    final cats = await isar.categoryLocals.where().findAll();
    final prodMap = {for (final p in prods) p.id: p};
    final catMap = {for (final c in cats) c.id: c.namaKategori};

    final items = pack.items.map((e) {
      final prod = prodMap[e.productId];
      return KoliItem(
        productId: e.productId,
        koliLabel: e.koliLabel,
        productName: prod?.namaProduk ?? 'Produk Gudang',
        sku: prod?.sku ?? '-',
        category: prod != null
            ? (catMap[prod.categoryId] ?? 'Audio & Multimedia')
            : 'Audio & Multimedia',
        qty: e.qtyPacked,
        unit: e.satuan,
        dimension: e.dimensiPLT.isEmpty ? '20x15x10 cm' : e.dimensiPLT,
        note: e.catatan,
      );
    }).toList();

    return (
      packingId: pack.id,
      invoiceId: inv?.id,
      customerName: inv?.customerName ?? 'Pelanggan',
      customerAddress: inv?.customerAddress ?? '',
      packedAt: formatDateTime(pack.updatedAt),
      note: pack.catatan,
      items: items,
    );
  }

  /// Memuat detail Surat Jalan + item packing + status POD dari Isar (Step 4).
  static Future<DeliveryDetailBundle?> loadDeliveryDetail(String sjCode) async {
    final isar = _isar;
    if (isar == null) return null;

    final d = await isar.deliveryOrderLocals
        .filter()
        .noSjEqualTo(sjCode)
        .findFirst();
    if (d == null) return null;

    final pack = await isar.packingLocals.getById(d.packingId);
    final inv =
        pack != null ? await isar.salesInvoiceLocals.getById(pack.invoiceId) : null;
    final pod = await isar.podLocals
        .filter()
        .deliveryOrderIdEqualTo(d.id)
        .findFirst();
    final prods = await isar.productLocals.where().findAll();
    final cats = await isar.categoryLocals.where().findAll();
    final prodMap = {for (final p in prods) p.id: p};
    final catMap = {for (final c in cats) c.id: c.namaKategori};

    final items = (pack?.items ?? const <PackingItemEmbed>[]).map((e) {
      final prod = prodMap[e.productId];
      return KoliItem(
        productId: e.productId,
        koliLabel: e.koliLabel,
        productName: prod?.namaProduk ?? 'Produk Gudang',
        sku: prod?.sku ?? '-',
        category: prod != null
            ? (catMap[prod.categoryId] ?? 'Audio & Multimedia')
            : 'Audio & Multimedia',
        qty: e.qtyPacked,
        unit: e.satuan,
        dimension: e.dimensiPLT,
        note: e.catatan,
      );
    }).toList();

    final confirmed = d.status == 'dikonfirmasi_pod' || pod != null;
    final podCondLabel = switch (pod?.kondisiBarang) {
      'kurang' => 'Kurang',
      'rusak' => 'Rusak',
      _ => 'Baik',
    };
    // Prioritaskan foto lokal HP jika masih tersedia; fallback ke URL `pod-evidences`
    final podPhoto = resolveDisplayImagePath(
      localPath: pod?.localPhotoPath,
      remoteUrl: pod?.fotoBuktiUrl,
    );

    return DeliveryDetailBundle(
      deliveryOrderId: d.id,
      invoiceId: inv?.id,
      warehouseId: d.warehouseId,
      sjCode: d.noSj,
      invoiceCode: inv?.noInvoice ?? '-',
      customerName: inv?.customerName ?? d.penerimaNama,
      shipType: d.jenisPengiriman,
      courier: d.ekspedisi,
      trackingNo: d.noResi,
      driverName: d.namaSupir,
      plateNo: d.noPolisi,
      receiverName: d.penerimaNama,
      address: d.alamatKirim,
      note: d.catatan,
      shipDate: formatShortDate(d.tanggalKirim),
      podReceiver: pod?.namaPenerima ?? d.penerimaNama,
      podCondition: podCondLabel,
      podTime: pod != null
          ? formatDateTime(pod.tanggalPod)
          : (confirmed ? formatDateTime(d.updatedAt) : '-'),
      podPhotoPath: podPhoto,
      isPodConfirmed: confirmed,
      items: items,
    );
  }

  /// Mengecek apakah dokumen pengepakan sudah memiliki Surat Jalan (DO).
  static Future<bool> hasDeliveryOrderForPacking(String? packingId) async {
    final isar = _isar;
    if (isar == null || packingId == null || packingId.isEmpty) return false;
    final existing = await isar.deliveryOrderLocals
        .filter()
        .packingIdEqualTo(packingId)
        .findFirst();
    return existing != null;
  }

  /// Mengecek apakah faktur masih valid untuk dipacking (status `menunggu_packing`
  /// dan belum ada `PackingLocal` aktif untuk `invoiceId` tersebut).
  static Future<String?> validateInvoiceForPacking({
    required String invoiceId,
    String? currentPackingId,
  }) async {
    final isar = _isar;
    if (isar == null) return null;

    final inv = await isar.salesInvoiceLocals.getById(invoiceId);
    if (inv == null) {
      return 'Data faktur tidak ditemukan di penyimpanan lokal.';
    }
    if (inv.status != 'menunggu_packing' && currentPackingId == null) {
      return 'Faktur ${inv.noInvoice} sudah berstatus "${inv.status}" dan tidak dapat dipacking ulang.';
    }

    final existingPacks = await isar.packingLocals
        .filter()
        .invoiceIdEqualTo(invoiceId)
        .findAll();
    final activeConflict = existingPacks.firstWhereOrNull(
      (p) => p.status != 'dibatalkan' && p.id != currentPackingId,
    );
    if (activeConflict != null && activeConflict.status != 'draf') {
      return 'Faktur ${inv.noInvoice} sudah memiliki dokumen pengepakan aktif (${activeConflict.noPacking}).';
    }
    return null;
  }

  /// Menyimpan Packing (`draf` atau `sudah_dipacking`) ke Isar dan Supabase
  /// (`packings` + `packing_items`), serta memperbarui status `invoices`.
  static Future<({String? packingId, String packingCode, bool pushed})>
      savePacking({
    String? existingPackingId,
    required String? invoiceId,
    required String existingPackingCode,
    required String catatan,
    required String status, // 'draf' | 'sudah_dipacking'
    required List<KoliItem> items,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null || invoiceId == null) {
      return (
        packingId: existingPackingId,
        packingCode: existingPackingCode,
        pushed: false,
      );
    }

    PackingLocal? existing = existingPackingId != null
        ? await isar.packingLocals.getById(existingPackingId)
        : null;

    // Cegah double-packing di level repository: pakai draf yg ada atau tolak duplikat aktif
    if (existing == null) {
      final sameInvPacks = await isar.packingLocals
          .filter()
          .invoiceIdEqualTo(invoiceId)
          .findAll();
      final activeSameInv = sameInvPacks.firstWhereOrNull(
        (p) => p.status != 'dibatalkan',
      );
      if (activeSameInv != null) {
        if (activeSameInv.status == 'draf') {
          existing = activeSameInv;
        } else {
          debugPrint(
            '[SalesCycleRepo][GUARD] Tolak duplikat packing untuk invoiceId=$invoiceId '
            '(sudah ada ${activeSameInv.noPacking})',
          );
          return (
            packingId: activeSameInv.id,
            packingCode: activeSameInv.noPacking,
            pushed: false,
          );
        }
      }
    }

    final isUpdate = existing != null;
    final id = existing?.id ?? sync.generateUuid();
    final noPacking = existing?.noPacking ?? _docCode('PK');
    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final now = DateTime.now().toUtc();
    final today = DateTime(now.year, now.month, now.day);

    // Pastikan setiap item memiliki `productId` valid dari Isar
    final resolvedEmbeds = <PackingItemEmbed>[];
    for (final k in items) {
      var prodId = k.productId;
      if (prodId == null || prodId.isEmpty) {
        final bySku = await isar.productLocals
            .filter()
            .skuEqualTo(k.sku)
            .findFirst();
        prodId = bySku?.id;
      }
      if (prodId == null) continue;
      resolvedEmbeds.add(
        PackingItemEmbed()
          ..productId = prodId
          ..koliLabel = k.koliLabel
          ..qtyPacked = k.qty
          ..satuan = k.unit
          ..dimensiPLT = k.dimension
          ..catatan = k.note,
      );
    }

    // Hitung `total_koli` berdasarkan jumlah `koli_label` unik (Set), bukan `items.length`
    final uniqueKoliCount = resolvedEmbeds
        .map((e) => e.koliLabel.trim())
        .where((l) => l.isNotEmpty)
        .toSet()
        .length;
    final computedTotalKoli = uniqueKoliCount > 0 ? uniqueKoliCount : 1;

    final row = (existing ?? PackingLocal())
      ..id = id
      ..noPacking = noPacking
      ..invoiceId = invoiceId
      ..officerId = cachedOfficer?.officer.id
      ..tanggalPacking = today
      ..totalKoli = computedTotalKoli
      ..catatan = catatan.trim()
      ..status = status
      ..items = resolvedEmbeds
      ..syncStatus = isUpdate ? 'pending_update' : 'pending_create'
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.packingLocals.put(row);
      if (status == 'sudah_dipacking') {
        final inv = await isar.salesInvoiceLocals.getById(invoiceId);
        if (inv != null) {
          inv
            ..status = 'sudah_dipacking'
            ..syncStatus = 'pending_update'
            ..updatedAt = now;
          await isar.salesInvoiceLocals.put(inv);
        }
      }
    });

    final itemPayloads = resolvedEmbeds
        .map((e) => {
              'id': sync.generateUuid(),
              'packing_id': id,
              'product_id': e.productId,
              'koli_label': e.koliLabel,
              'qty_packed': e.qtyPacked,
              'satuan': e.satuan,
              'dimensi_p_l_t': e.dimensiPLT,
              'catatan': e.catatan,
            })
        .toList();

    final packPushed = await sync.executeOrQueue(
      entityType: 'packings',
      entityId: id,
      operation: isUpdate ? 'update' : 'create',
      payload: {
        'id': id,
        'no_packing': noPacking,
        'invoice_id': invoiceId,
        'officer_id': row.officerId,
        'tanggal_packing': _toIsoDate(today),
        'total_koli': row.totalKoli,
        'catatan': row.catatan,
        'status': status,
        '_items': itemPayloads,
      },
    );

    if (status == 'sudah_dipacking') {
      await sync.executeOrQueue(
        entityType: 'invoices',
        entityId: invoiceId,
        operation: 'update',
        payload: {'id': invoiceId, 'status': 'sudah_dipacking'},
      );
    }

    debugPrint(
      '[SalesCycleRepo][PUSH][PACKING] $noPacking (status=$status, items=${itemPayloads.length}) -> '
      '${packPushed ? "MASUK KE SUPABASE (tabel: packings + packing_items + invoices)" : "OFFLINE / ANTREAN SYNC"}',
    );
    return (packingId: id, packingCode: noPacking, pushed: packPushed);
  }

  /// Menerbitkan Surat Jalan (`delivery_orders`), mengubah status faktur menjadi
  /// `'dikirim'`, dan memotong stok fisik secara atomik via RPC `apply_stock_mutation`
  /// (`keluar_sj` pada `inventory` & `inventory_logs`).
  static Future<({String? deliveryOrderId, String sjCode, bool pushed})>
      submitDeliveryOrder({
    required String? packingId,
    required String? invoiceId,
    required DateTime tanggalKirim,
    required String jenisPengiriman,
    required String ekspedisi,
    required String noResi,
    required String namaSupir,
    required String noPolisi,
    required String penerimaNama,
    required String alamatKirim,
    required String catatan,
    required List<KoliItem> items,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null || packingId == null) {
      return (deliveryOrderId: null, sjCode: _docCode('SJ'), pushed: false);
    }

    // Cegah duplikat Surat Jalan & pemotongan stok ulang untuk packing_id yang sama
    final existingDo = await isar.deliveryOrderLocals
        .filter()
        .packingIdEqualTo(packingId)
        .findFirst();
    if (existingDo != null) {
      debugPrint(
        '[SalesCycleRepo][GUARD] Tolak pembuatan DO duplikat untuk packingId=$packingId '
        '(sudah ada ${existingDo.noSj})',
      );
      return (
        deliveryOrderId: existingDo.id,
        sjCode: existingDo.noSj,
        pushed: false,
      );
    }

    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final whs = await isar.warehouseLocals.filter().deletedAtIsNull().findAll();
    final warehouseId = cachedOfficer?.officer.warehouseId ??
        whs.firstOrNull?.id ??
        '';
    if (warehouseId.isEmpty) {
      debugPrint('[SalesCycleRepo][ERROR] Warehouse tidak ditemukan untuk DO');
      return (deliveryOrderId: null, sjCode: _docCode('SJ'), pushed: false);
    }

    final now = DateTime.now().toUtc();
    final shipDay =
        DateTime(tanggalKirim.year, tanggalKirim.month, tanggalKirim.day);
    final id = sync.generateUuid();
    final noSj = _docCode('SJ');

    final doRow = DeliveryOrderLocal()
      ..id = id
      ..noSj = noSj
      ..packingId = packingId
      ..warehouseId = warehouseId
      ..officerId = cachedOfficer?.officer.id
      ..tanggalKirim = shipDay
      ..jenisPengiriman = jenisPengiriman
      ..ekspedisi = ekspedisi.trim()
      ..noResi = noResi.trim()
      ..namaSupir = namaSupir.trim()
      ..noPolisi = noPolisi.trim()
      ..penerimaNama = penerimaNama.trim().isEmpty ? 'Penerima' : penerimaNama.trim()
      ..alamatKirim = alamatKirim.trim()
      ..catatan = catatan.trim()
      ..status = 'dalam_pengiriman'
      ..syncStatus = 'pending_create'
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.deliveryOrderLocals.put(doRow);
      if (invoiceId != null) {
        final inv = await isar.salesInvoiceLocals.getById(invoiceId);
        if (inv != null) {
          inv
            ..status = 'dikirim'
            ..syncStatus = 'pending_update'
            ..updatedAt = now;
          await isar.salesInvoiceLocals.put(inv);
        }
      }
    });

    final doPushed = await sync.executeOrQueue(
      entityType: 'delivery_orders',
      entityId: id,
      operation: 'create',
      payload: {
        'id': id,
        'no_sj': noSj,
        'packing_id': packingId,
        'warehouse_id': warehouseId,
        'officer_id': doRow.officerId,
        'tanggal_kirim': _toIsoDate(shipDay),
        'jenis_pengiriman': doRow.jenisPengiriman,
        'ekspedisi': doRow.ekspedisi,
        'no_resi': doRow.noResi,
        'nama_supir': doRow.namaSupir,
        'no_polisi': doRow.noPolisi,
        'penerima_nama': doRow.penerimaNama,
        'alamat_kirim': doRow.alamatKirim,
        'catatan': doRow.catatan,
        'status': 'dalam_pengiriman',
      },
    );

    if (invoiceId != null) {
      await sync.executeOrQueue(
        entityType: 'invoices',
        entityId: invoiceId,
        operation: 'update',
        payload: {'id': invoiceId, 'status': 'dikirim'},
      );
    }

    // Potong stok fisik tiap item pada Surat Jalan lewat RPC `apply_stock_mutation`
    bool allStockPushed = doPushed;
    for (final k in items) {
      var prodId = k.productId;
      if (prodId == null || prodId.isEmpty) {
        final p = await isar.productLocals.filter().skuEqualTo(k.sku).findFirst();
        prodId = p?.id;
      }
      if (prodId == null || k.qty <= 0) continue;

      final invRow = await isar.inventoryLocals
              .filter()
              .productIdEqualTo(prodId)
              .and()
              .warehouseIdEqualTo(warehouseId)
              .findFirst() ??
          await isar.inventoryLocals
              .filter()
              .productIdEqualTo(prodId)
              .findFirst();
      final prod = await isar.productLocals.getById(prodId);
      final rackId = invRow?.rackId ?? prod?.defaultRackId;
      final targetWhId = invRow?.warehouseId ?? warehouseId;
      if (rackId == null) continue;

      final before = invRow?.qtyStok ?? 0;
      final delta = -k.qty;
      final after = (before + delta).clamp(0, 999999);
      final logId = sync.generateUuid();

      await isar.writeTxn(() async {
        if (invRow != null) {
          invRow
            ..qtyStok = after
            ..syncStatus = 'pending_update'
            ..updatedAt = now;
          await isar.inventoryLocals.put(invRow);
        }
        await isar.inventoryLogLocals.put(
          InventoryLogLocal()
            ..id = logId
            ..productId = prodId!
            ..warehouseId = targetWhId
            ..rackId = rackId
            ..officerId = cachedOfficer?.officer.id
            ..mutationCategory = 'Keluar'
            ..tipeMutasi = 'keluar_sj'
            ..refDocNo = noSj
            ..qtySebelum = before
            ..qtyPerubahan = delta
            ..qtySaldoAkhir = after
            ..catatan = 'Pengeluaran barang via Surat Jalan $noSj'
            ..createdAt = now
            ..syncStatus = 'pending_create'
            ..updatedAt = now,
        );
      });

      final mutOk = await sync.executeOrQueue(
        entityType: 'inventory_logs',
        entityId: logId,
        operation: 'rpc_stock_mutation',
        payload: {
          'p_product_id': prodId,
          'p_warehouse_id': targetWhId,
          'p_rack_id': rackId,
          'p_officer_id': cachedOfficer?.officer.id,
          'p_mutation_category': 'Keluar',
          'p_tipe_mutasi': 'keluar_sj',
          'p_ref_doc_no': noSj,
          'p_delta': delta,
          'p_catatan': 'Pengeluaran barang via Surat Jalan $noSj',
          'p_log_id': logId,
        },
      );
      if (mutOk && invRow != null) {
        await isar.writeTxn(() async {
          invRow.syncStatus = 'synced';
          await isar.inventoryLocals.put(invRow);
        });
      } else if (!mutOk) {
        allStockPushed = false;
      }

      debugPrint(
        '[SalesCycleRepo][PUSH][STOK KELUAR] ${k.sku} delta=$delta ($noSj) -> '
        '${mutOk ? "MASUK KE SUPABASE (tabel: inventory + inventory_logs)" : "OFFLINE / ANTREAN SYNC"}',
      );
    }

    debugPrint(
      '[SalesCycleRepo][PUSH][DO] $noSj -> '
      '${doPushed ? "MASUK KE SUPABASE (tabel: delivery_orders + invoices)" : "OFFLINE / ANTREAN SYNC"}',
    );
    return (deliveryOrderId: id, sjCode: noSj, pushed: allStockPushed);
  }

  /// Menyimpan Proof of Delivery (POD) + upload foto kamera ke bucket
  /// `pod-evidences`, serta menandai `delivery_orders` (`dikonfirmasi_pod`)
  /// dan `invoices` (`selesai`).
  static Future<bool> savePod({
    required String? deliveryOrderId,
    required String? invoiceId,
    required String namaPenerima,
    required String kondisiLabel,
    required String photoPath,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null || deliveryOrderId == null) return false;

    final existing = await isar.podLocals
        .filter()
        .deliveryOrderIdEqualTo(deliveryOrderId)
        .findFirst();
    final id = existing?.id ?? sync.generateUuid();
    final now = DateTime.now().toUtc();
    final trimmedPhoto = photoPath.trim();
    final isUrl = isNetworkImagePath(trimmedPhoto);
    final isNewLocal = trimmedPhoto.isNotEmpty &&
        !isUrl &&
        (trimmedPhoto != (existing?.localPhotoPath ?? '').trim() ||
            (existing?.fotoBuktiUrl?.trim().isEmpty ?? true));

    final kondisiDb = switch (kondisiLabel) {
      'Kurang' => 'kurang',
      'Rusak' => 'rusak',
      _ => 'baik',
    };

    final pod = (existing ?? PodLocal())
      ..id = id
      ..deliveryOrderId = deliveryOrderId
      ..namaPenerima = namaPenerima.trim()
      ..kondisiBarang = kondisiDb
      ..localPhotoPath =
          trimmedPhoto.isEmpty ? null : (isUrl ? existing?.localPhotoPath : trimmedPhoto)
      ..fotoBuktiUrl =
          trimmedPhoto.isEmpty ? null : (isUrl ? trimmedPhoto : (isNewLocal ? null : existing?.fotoBuktiUrl))
      ..tanggalPod = now
      ..syncStatus = existing != null ? 'pending_update' : 'pending_create'
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.podLocals.put(pod);
      final doRow = await isar.deliveryOrderLocals.getById(deliveryOrderId);
      if (doRow != null) {
        doRow
          ..status = 'dikonfirmasi_pod'
          ..syncStatus = 'pending_update'
          ..updatedAt = now;
        await isar.deliveryOrderLocals.put(doRow);
      }
      if (invoiceId != null) {
        final inv = await isar.salesInvoiceLocals.getById(invoiceId);
        if (inv != null) {
          inv
            ..status = 'selesai'
            ..syncStatus = 'pending_update'
            ..updatedAt = now;
          await isar.salesInvoiceLocals.put(inv);
        }
      }
    });

    final podPayload = <String, dynamic>{
      'id': id,
      'delivery_order_id': deliveryOrderId,
      'nama_penerima': pod.namaPenerima,
      'kondisi_barang': kondisiDb,
      'tanggal_pod': now.toIso8601String(),
    };
    if (trimmedPhoto.isEmpty) {
      podPayload['foto_bukti_url'] = null;
    } else if (isUrl) {
      podPayload['foto_bukti_url'] = trimmedPhoto;
    } else if (isNewLocal) {
      podPayload['_upload_pod_photo_from_isar'] = true;
    }

    final podPushed = await sync.executeOrQueue(
      entityType: 'proof_of_deliveries',
      entityId: id,
      operation: 'create',
      payload: podPayload,
    );

    await sync.executeOrQueue(
      entityType: 'delivery_orders',
      entityId: deliveryOrderId,
      operation: 'update',
      payload: {'id': deliveryOrderId, 'status': 'dikonfirmasi_pod'},
    );

    if (invoiceId != null) {
      await sync.executeOrQueue(
        entityType: 'invoices',
        entityId: invoiceId,
        operation: 'update',
        payload: {'id': invoiceId, 'status': 'selesai'},
      );
    }

    debugPrint(
      '[SalesCycleRepo][PUSH][POD] DO=$deliveryOrderId -> '
      '${podPushed ? "MASUK KE SUPABASE (tabel: proof_of_deliveries + delivery_orders + invoices)" : "OFFLINE / ANTREAN SYNC"}',
    );
    return podPushed;
  }
}
