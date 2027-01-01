import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';

import '../../modules/persediaan/laporan_stok/controllers/laporan_stok_controller.dart';
import '../../modules/persediaan/stok_opname/controllers/stok_opname_controller.dart';
import '../local/collections/master_collections.dart';
import '../local/collections/ops_collections.dart';
import '../local/isar_service.dart';
import '../sync/sync_engine.dart';
import 'auth_repository.dart';

/// ============================================================================
/// PERSEDIAAN OPS REPOSITORY - Stok Opname, Umur Batch & Laporan Kartu Stok
/// ============================================================================
/// Menghubungkan modul **Stok Opname** dan **Laporan & Kartu Stok** ke Isar
/// (offline-first) & Supabase:
///
/// 1. **Stok Opname** (`StockOpnameLocal` -> `stock_opnames` & `opname_items`):
///    - Memulai sesi baru -> insert/upsert ke `stock_opnames` + `opname_items`
///    - Menyelesaikan sesi -> update status `selesai` di `stock_opnames`,
///      lalu mutasi selisih (`opname_surplus` / `opname_susut`) via RPC atomik
///      `apply_stock_mutation` ke tabel `inventory` & `inventory_logs`.
///
/// 2. **Laporan & Kartu Stok**:
///    - **Umur Persediaan** (`StockBatchLocal` / `stock_batches`, fallback
///      `InventoryLocal.updatedAt` jika batch belum tercatat).
///    - **Pergerakan Barang & Kartu Stok** (`InventoryLogLocal` / `inventory_logs`).
/// ============================================================================
class PersediaanOpsRepository {
  PersediaanOpsRepository._();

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

  static String _formatShortDate(DateTime d) {
    final local = d.toLocal();
    return '${local.day.toString().padLeft(2, '0')} '
        '${_shortMonths[local.month - 1]} ${local.year}';
  }

  static String _formatDateTime(DateTime d) {
    final local = d.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '${_formatShortDate(local)} $hh:$mm';
  }

  // ==========================================================================
  // 1. STOK OPNAME
  // ==========================================================================

  /// Mengambil daftar riwayat sesi Stok Opname dari Isar (terbaru di atas).
  static Future<List<OpnameSession>> getOpnameSessions() async {
    final isar = _isar;
    if (isar == null) return const [];

    final rows = await isar.stockOpnameLocals
        .where()
        .sortByTanggalOpnameDesc()
        .findAll();
    if (rows.isEmpty) return const [];

    final whs = await isar.warehouseLocals.where().findAll();
    final officers = await isar.officerProfileLocals.where().findAll();
    final prods = await isar.productLocals.where().findAll();
    final cats = await isar.categoryLocals.where().findAll();

    final whMap = {for (final w in whs) w.id: w.namaGudang};
    final offMap = {for (final o in officers) o.id: o.namaLengkap};
    final prodMap = {for (final p in prods) p.id: p};
    final catMap = {for (final c in cats) c.id: c.namaKategori};

    rows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    return rows.map((s) {
      final whName = whMap[s.warehouseId] ?? 'Gudang Utama';
      final items = s.items.map((e) {
        final p = prodMap[e.productId];
        return OpnameItem(
          productId: e.productId,
          warehouseId: s.warehouseId,
          rackId: p?.defaultRackId,
          sku: p?.sku ?? '-',
          productName: p?.namaProduk ?? 'Produk',
          location: whName == 'Cabang Selatan' ? 'Cabang' : 'Gudang',
          category: p != null ? (catMap[p.categoryId] ?? '-') : '-',
          brand: p?.merek ?? 'Standar',
          unit: p?.satuan ?? 'Unit',
          systemQty: e.qtySistem,
          physicalQty: e.qtyFisik,
        );
      }).toList();

      return OpnameSession(
        id: s.id,
        warehouseId: s.warehouseId,
        officerId: s.officerId,
        code: s.noOpname,
        date: _formatShortDate(s.tanggalOpname),
        completedAt:
            s.completedAt != null ? _formatDateTime(s.completedAt!) : '-',
        officer: offMap[s.officerId] ?? 'Petugas Gudang',
        location: whName,
        categoryFilter: s.filterKategori,
        brandFilter: s.filterMerek,
        status: s.status == 'selesai' ? 'Selesai' : 'Menghitung',
        note: s.catatan,
        items: items,
      );
    }).toList();
  }

  /// Membangun daftar item yang akan dihitung pada sesi Opname baru dari Isar
  /// (`ProductLocal` + saldo terkini `InventoryLocal`).
  static Future<({String warehouseId, List<OpnameItem> items})>
      buildSessionItems({
    required String locationName,
    required String categoryFilter,
    required String brandFilter,
  }) async {
    final isar = _isar;
    if (isar == null) return (warehouseId: '', items: <OpnameItem>[]);

    final whs =
        await isar.warehouseLocals.filter().deletedAtIsNull().findAll();
    final targetWh = whs.firstWhereOrNull((w) => w.namaGudang == locationName) ??
        whs.firstOrNull;
    final targetWhId = targetWh?.id ?? '';

    final prods = await isar.productLocals
        .filter()
        .deletedAtIsNull()
        .and()
        .isActiveEqualTo(true)
        .findAll();
    final invs = await isar.inventoryLocals.where().findAll();
    final cats = await isar.categoryLocals.where().findAll();
    final racks = await isar.rackLocals.where().findAll();

    final catMap = {for (final c in cats) c.id: c.namaKategori};
    final whMap = {for (final w in whs) w.id: w};
    final rackMap = {for (final r in racks) r.id: r};

    final result = <OpnameItem>[];
    for (final p in prods) {
      final catName = catMap[p.categoryId] ?? 'Audio & Multimedia';
      if (categoryFilter != 'Semua Kategori' && catName != categoryFilter) {
        continue;
      }
      if (brandFilter != 'Semua Merek' && p.merek != brandFilter) {
        continue;
      }

      // Hitung stok sistem di lokasi target (atau total semua lokasi jika 'Semua Lokasi')
      final matchingInvs = invs.where((i) {
        if (i.productId != p.id) return false;
        if (locationName == 'Semua Lokasi') return true;
        return i.warehouseId == targetWhId;
      }).toList();

      final totalSys = matchingInvs.fold<int>(0, (s, i) => s + i.qtyStok);
      final firstInv = matchingInvs.firstOrNull;
      final invWh = firstInv != null ? whMap[firstInv.warehouseId] : targetWh;
      final rackObj = firstInv != null
          ? rackMap[firstInv.rackId]
          : (p.defaultRackId != null ? rackMap[p.defaultRackId] : null);

      result.add(
        OpnameItem(
          productId: p.id,
          warehouseId: invWh?.id ?? targetWhId,
          rackId: rackObj?.id ?? p.defaultRackId,
          inventoryId: firstInv?.id,
          sku: p.sku,
          productName: p.namaProduk,
          location: (invWh?.namaGudang ?? locationName) == 'Cabang Selatan'
              ? 'Cabang'
              : 'Gudang',
          category: catName,
          brand: p.merek,
          unit: p.satuan,
          systemQty: totalSys,
          physicalQty: totalSys,
        ),
      );
    }

    return (warehouseId: targetWhId, items: result);
  }

  /// Membuat sesi Opname baru di Isar & langsung mengirim (`CREATE`) ke
  /// tabel `stock_opnames` + `opname_items` di Supabase.
  static Future<OpnameSession?> createSession({
    required DateTime tanggal,
    required String locationName,
    required String categoryFilter,
    required String brandFilter,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return null;

    final built = await buildSessionItems(
      locationName: locationName,
      categoryFilter: categoryFilter,
      brandFilter: brandFilter,
    );
    if (built.warehouseId.isEmpty) {
      debugPrint(
        '[OpnameRepository][ERROR] Warehouse tidak ditemukan untuk $locationName',
      );
      return null;
    }

    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final now = DateTime.now().toUtc();
    final id = sync.generateUuid();
    final suffix =
        now.millisecondsSinceEpoch.toRadixString(16).toUpperCase();
    final shortHex = suffix.length > 10
        ? suffix.substring(suffix.length - 10)
        : suffix.padLeft(10, '6');
    final noOpname = 'OPN-$shortHex';

    final embeds = built.items
        .where((i) => i.productId != null)
        .map((i) => OpnameItemEmbed()
          ..productId = i.productId!
          ..qtySistem = i.systemQty
          ..qtyFisik = i.physicalQty
          ..selisih = i.diff
          ..statusItem = i.diff > 0
              ? 'surplus'
              : (i.diff < 0 ? 'susut' : 'sesuai'))
        .toList();

    final local = StockOpnameLocal()
      ..id = id
      ..noOpname = noOpname
      ..tanggalOpname = DateTime(tanggal.year, tanggal.month, tanggal.day)
      ..warehouseId = built.warehouseId
      ..filterKategori = categoryFilter
      ..filterMerek = brandFilter
      ..officerId = cachedOfficer?.officer.id
      ..totalItemDiperiksa = embeds.length
      ..totalItemSusut = embeds.where((e) => e.statusItem == 'susut').length
      ..totalItemSurplus =
          embeds.where((e) => e.statusItem == 'surplus').length
      ..catatan = 'Sesi audit fisik langsung dari aplikasi gudang.'
      ..status = 'menghitung'
      ..completedAt = null
      ..items = embeds
      ..syncStatus = 'pending_create'
      ..updatedAt = now;

    await isar.writeTxn(() async => isar.stockOpnameLocals.put(local));
    debugPrint(
      '[OpnameRepository][ISAR][CREATE] Sesi $noOpname tersimpan di Isar '
      '(id=$id, items=${embeds.length})',
    );

    final isoDate =
        '${tanggal.year.toString().padLeft(4, '0')}-'
        '${tanggal.month.toString().padLeft(2, '0')}-'
        '${tanggal.day.toString().padLeft(2, '0')}';
    final itemPayloads = embeds
        .map((e) => {
              'id': sync.generateUuid(),
              'opname_id': id,
              'product_id': e.productId,
              'qty_sistem': e.qtySistem,
              'qty_fisik': e.qtyFisik,
              'selisih': e.selisih,
              'status_item': e.statusItem,
            })
        .toList();

    // DEBUG TERMINAL: Menunjukkan apakah CREATE masuk langsung ke Supabase atau antre offline
    final pushed = await sync.executeOrQueue(
      entityType: 'stock_opnames',
      entityId: id,
      operation: 'create',
      payload: {
        'id': id,
        'no_opname': noOpname,
        'tanggal_opname': isoDate,
        'warehouse_id': built.warehouseId,
        'filter_kategori': categoryFilter,
        'filter_merek': brandFilter,
        'officer_id': cachedOfficer?.officer.id,
        'total_item_diperiksa': local.totalItemDiperiksa,
        'total_item_susut': local.totalItemSusut,
        'total_item_surplus': local.totalItemSurplus,
        'catatan': local.catatan,
        'status': 'menghitung',
        'completed_at': null,
        '_items': itemPayloads,
      },
    );
    debugPrint(
      '[OpnameRepository][PUSH][CREATE] $noOpname -> '
      '${pushed ? "MASUK KE SUPABASE (tabel: stock_opnames + opname_items)" : "OFFLINE / ANTREAN SYNC (${sync.lastSyncError.value})"}',
    );

    return OpnameSession(
      id: id,
      warehouseId: built.warehouseId,
      officerId: cachedOfficer?.officer.id,
      code: noOpname,
      date: _formatShortDate(tanggal),
      officer: cachedOfficer?.officer.namaLengkap ?? 'Petugas Gudang',
      location: locationName,
      categoryFilter: categoryFilter,
      brandFilter: brandFilter,
      status: 'Menghitung',
      note: local.catatan,
      items: built.items,
    );
  }

  /// Menyimpan perubahan angka hitung fisik sementara (`qtyFisik`) ke Isar
  /// saat tombol `+` / `-` pada sesi opname ditekan.
  static Future<void> saveDraftQuantities(OpnameSession session) async {
    final isar = _isar;
    if (isar == null || session.id == null) return;

    final row = await isar.stockOpnameLocals.getById(session.id!);
    if (row == null) return;

    row
      ..items = session.items
          .where((i) => i.productId != null)
          .map((i) => OpnameItemEmbed()
            ..productId = i.productId!
            ..qtySistem = i.systemQty
            ..qtyFisik = i.physicalQty
            ..selisih = i.diff
            ..statusItem = i.diff > 0
                ? 'surplus'
                : (i.diff < 0 ? 'susut' : 'sesuai'))
          .toList()
      ..totalItemDiperiksa = session.items.length
      ..totalItemSusut = session.shrinkageItemsCount
      ..totalItemSurplus = session.surplusItemsCount
      ..updatedAt = DateTime.now().toUtc();

    await isar.writeTxn(() async => isar.stockOpnameLocals.put(row));
    debugPrint(
      '[OpnameRepository][PUT][ISAR] Draft qty sesi ${session.code} disimpan ke Isar '
      '(surplus=${row.totalItemSurplus}, susut=${row.totalItemSusut})',
    );
  }

  /// Menyelesaikan sesi Opname (`status = 'selesai'`), mengirim UPDATE ke
  /// `stock_opnames` + `opname_items`, dan memproses mutasi selisih stok via
  /// RPC `apply_stock_mutation` (`inventory` + `inventory_logs`).
  static Future<bool> completeSession(OpnameSession session) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null || session.id == null) return false;

    final row = await isar.stockOpnameLocals.getById(session.id!);
    if (row == null) return false;
    // Guard anti-duplikasi: sesi yang sudah selesai tidak boleh diproses ulang
    // agar RPC `apply_stock_mutation` tidak tereksekusi ganda.
    if (row.status == 'selesai') {
      debugPrint(
        '[OpnameRepository][BLOCKED] Sesi ${row.noOpname} sudah berstatus selesai.',
      );
      return false;
    }

    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final now = DateTime.now().toUtc();
    final noteText = session.note.trim().isEmpty
        ? 'Penyesuaian stok fisik selesai diproses.'
        : session.note.trim();

    final embeds = session.items
        .where((i) => i.productId != null)
        .map((i) => OpnameItemEmbed()
          ..productId = i.productId!
          ..qtySistem = i.systemQty
          ..qtyFisik = i.physicalQty
          ..selisih = i.diff
          ..statusItem = i.diff > 0
              ? 'surplus'
              : (i.diff < 0 ? 'susut' : 'sesuai'))
        .toList();

    row
      ..status = 'selesai'
      ..completedAt = now
      ..catatan = noteText
      ..items = embeds
      ..totalItemDiperiksa = embeds.length
      ..totalItemSusut = embeds.where((e) => e.statusItem == 'susut').length
      ..totalItemSurplus =
          embeds.where((e) => e.statusItem == 'surplus').length
      ..syncStatus = 'pending_update'
      ..updatedAt = now;

    await isar.writeTxn(() async => isar.stockOpnameLocals.put(row));
    debugPrint(
      '[OpnameRepository][ISAR][UPDATE] Sesi ${row.noOpname} ditandai SELESAI di Isar',
    );

    final itemPayloads = embeds
        .map((e) => {
              'id': sync.generateUuid(),
              'opname_id': row.id,
              'product_id': e.productId,
              'qty_sistem': e.qtySistem,
              'qty_fisik': e.qtyFisik,
              'selisih': e.selisih,
              'status_item': e.statusItem,
            })
        .toList();

    // 1. Push UPDATE header `stock_opnames` + `opname_items` ke Supabase
    final opnamePushed = await sync.executeOrQueue(
      entityType: 'stock_opnames',
      entityId: row.id,
      operation: 'update',
      payload: {
        'id': row.id,
        'status': 'selesai',
        'completed_at': now.toIso8601String(),
        'catatan': noteText,
        'total_item_diperiksa': row.totalItemDiperiksa,
        'total_item_susut': row.totalItemSusut,
        'total_item_surplus': row.totalItemSurplus,
        '_items': itemPayloads,
      },
    );
    debugPrint(
      '[OpnameRepository][PUSH][SELESAI] ${row.noOpname} -> '
      '${opnamePushed ? "MASUK KE SUPABASE (tabel: stock_opnames + opname_items)" : "OFFLINE / ANTREAN SYNC (${sync.lastSyncError.value})"}',
    );

    // 2. Untuk setiap item yang memiliki selisih (diff != 0), sesuaikan saldo
    //    `InventoryLocal` & catat `InventoryLogLocal`, lalu push via RPC `apply_stock_mutation`
    bool allMutationsPushed = opnamePushed;
    for (final item in session.items) {
      final diff = item.diff;
      if (diff == 0 || item.productId == null) continue;

      final prod = await isar.productLocals.getById(item.productId!);
      final rackId = item.rackId ?? prod?.defaultRackId;
      final whId = item.warehouseId ?? row.warehouseId;
      if (rackId == null) {
        debugPrint(
          '[OpnameRepository][WARN] Skip mutasi ${item.sku}: rackId kosong',
        );
        continue;
      }

      final tipeMutasi = diff > 0 ? 'opname_surplus' : 'opname_susut';
      final logId = sync.generateUuid();
      final invRow = item.inventoryId != null
          ? await isar.inventoryLocals.getById(item.inventoryId!)
          : await isar.inventoryLocals
              .filter()
              .productIdEqualTo(item.productId!)
              .and()
              .warehouseIdEqualTo(whId)
              .and()
              .rackIdEqualTo(rackId)
              .findFirst();

      final beforeQty = invRow?.qtyStok ?? item.systemQty;
      final afterQty = (beforeQty + diff).clamp(0, 999999);

      await isar.writeTxn(() async {
        if (invRow != null) {
          invRow
            ..qtyStok = afterQty
            ..syncStatus = 'pending_update'
            ..updatedAt = now;
          await isar.inventoryLocals.put(invRow);
        }

        final log = InventoryLogLocal()
          ..id = logId
          ..productId = item.productId!
          ..warehouseId = whId
          ..rackId = rackId
          ..officerId = cachedOfficer?.officer.id
          ..mutationCategory = 'Penyesuaian'
          ..tipeMutasi = tipeMutasi
          ..refDocNo = row.noOpname
          ..qtySebelum = beforeQty
          ..qtyPerubahan = diff
          ..qtySaldoAkhir = afterQty
          ..catatan = 'Hasil opname ${row.noOpname}: $noteText'
          ..createdAt = now
          ..syncStatus = 'pending_create'
          ..updatedAt = now;
        await isar.inventoryLogLocals.put(log);
      });

      final mutPushed = await sync.executeOrQueue(
        entityType: 'inventory_logs',
        entityId: logId,
        operation: 'rpc_stock_mutation',
        payload: {
          'p_product_id': item.productId!,
          'p_warehouse_id': whId,
          'p_rack_id': rackId,
          'p_officer_id': cachedOfficer?.officer.id,
          'p_mutation_category': 'Penyesuaian',
          'p_tipe_mutasi': tipeMutasi,
          'p_ref_doc_no': row.noOpname,
          'p_delta': diff,
          'p_catatan': 'Hasil opname ${row.noOpname}: $noteText',
          'p_log_id': logId,
        },
      );
      if (mutPushed && invRow != null) {
        await isar.writeTxn(() async {
          invRow.syncStatus = 'synced';
          await isar.inventoryLocals.put(invRow);
        });
      } else if (!mutPushed) {
        allMutationsPushed = false;
      }

      debugPrint(
        '[OpnameRepository][PUSH][MUTASI] ${item.sku} ($tipeMutasi, delta=$diff) -> '
        '${mutPushed ? "MASUK KE SUPABASE (tabel: inventory + inventory_logs)" : "OFFLINE / ANTREAN SYNC"}',
      );
    }

    return allMutationsPushed;
  }

  // ==========================================================================
  // 2. LAPORAN UMUR PERSEDIAAN, PERGERAKAN BARANG & KARTU STOK
  // ==========================================================================

  /// Membangun daftar laporan **Umur Persediaan** dari `StockBatchLocal`
  /// (fallback ke `InventoryLocal.updatedAt` bila produk belum punya batch).
  static Future<List<UmurPersediaanItem>> getAgingReport() async {
    final isar = _isar;
    if (isar == null) return const [];

    final prods =
        await isar.productLocals.filter().deletedAtIsNull().findAll();
    if (prods.isEmpty) return const [];

    final invs = await isar.inventoryLocals.where().findAll();
    final batches = await isar.stockBatchLocals.where().findAll();
    final cats = await isar.categoryLocals.where().findAll();
    final whs = await isar.warehouseLocals.where().findAll();
    final racks = await isar.rackLocals.where().findAll();

    final catMap = {for (final c in cats) c.id: c.namaKategori};
    final whMap = {for (final w in whs) w.id: w.namaGudang};
    final rackMap = {for (final r in racks) r.id: r.namaRak};

    final now = DateTime.now().toUtc();
    final items = <UmurPersediaanItem>[];

    for (final p in prods) {
      final pInvs = invs.where((i) => i.productId == p.id).toList();
      final totalStock = pInvs.fold<int>(0, (s, i) => s + i.qtyStok);
      final pBatches = batches
          .where((b) => b.productId == p.id && b.qtyRemaining > 0)
          .toList();

      int q0 = 0;
      int q31 = 0;
      int q61 = 0;
      int q90 = 0;
      DateTime latestDate = p.updatedAt;

      if (pBatches.isNotEmpty) {
        for (final b in pBatches) {
          final days = now.difference(b.receivedAt).inDays;
          if (days <= 30) {
            q0 += b.qtyRemaining;
          } else if (days <= 60) {
            q31 += b.qtyRemaining;
          } else if (days <= 90) {
            q61 += b.qtyRemaining;
          } else {
            q90 += b.qtyRemaining;
          }
          if (b.updatedAt.isAfter(latestDate)) latestDate = b.updatedAt;
        }
      } else if (totalStock > 0) {
        // Fallback jika stok masuk sebelum tabel `stock_batches` terisi
        for (final inv in pInvs) {
          final days = now.difference(inv.updatedAt).inDays;
          if (days <= 30) {
            q0 += inv.qtyStok;
          } else if (days <= 60) {
            q31 += inv.qtyStok;
          } else if (days <= 90) {
            q61 += inv.qtyStok;
          } else {
            q90 += inv.qtyStok;
          }
          if (inv.updatedAt.isAfter(latestDate)) latestDate = inv.updatedAt;
        }
      }

      final firstInv = pInvs.firstOrNull;
      final locName =
          firstInv != null ? (whMap[firstInv.warehouseId] ?? 'Gudang Utama') : 'Gudang Utama';
      final rackName = firstInv != null
          ? (rackMap[firstInv.rackId] ?? 'Rak Default')
          : (p.defaultRackId != null
              ? (rackMap[p.defaultRackId] ?? 'Rak A-01')
              : 'Rak A-01');

      final statusSummary = q90 > 0
          ? 'Ada stok >90 hr'
          : (q61 > 0 || q31 > 0 ? 'Perlu rotasi' : 'Aktif (0-30 hr)');

      items.add(
        UmurPersediaanItem(
          productId: p.id,
          name: p.namaProduk,
          sku: p.sku,
          category: catMap[p.categoryId] ?? 'Audio & Multimedia',
          location: locName,
          rack: rackName,
          unit: p.satuan,
          currentStock: totalStock,
          totalQtyLabel: '$totalStock ${p.satuan}',
          totalValueLabel: statusSummary,
          lastUpdate: _formatShortDate(latestDate),
          age0to30: q0 > 0
              ? AgingBucket(qtyLabel: '$q0 ${p.satuan}', statusLabel: 'Lancar')
              : const AgingBucket(),
          age31to60: q31 > 0
              ? AgingBucket(qtyLabel: '$q31 ${p.satuan}', statusLabel: 'Sedang')
              : const AgingBucket(),
          age61to90: q61 > 0
              ? AgingBucket(qtyLabel: '$q61 ${p.satuan}', statusLabel: 'Waspada')
              : const AgingBucket(),
          ageOver90: q90 > 0
              ? AgingBucket(
                  qtyLabel: '$q90 ${p.satuan}', statusLabel: 'Mengendap')
              : const AgingBucket(),
        ),
      );
    }

    return items;
  }

  /// Membangun daftar laporan **Pergerakan Barang** dari `InventoryLogLocal`
  /// & `InventoryLocal` sesuai filter periode (`Hari Ini`, `7 Hari Terakhir`, `Bulan Ini`).
  static Future<List<PergerakanItem>> getMovementReport({
    required String period,
  }) async {
    final isar = _isar;
    if (isar == null) return const [];

    final prods =
        await isar.productLocals.filter().deletedAtIsNull().findAll();
    if (prods.isEmpty) return const [];

    final invs = await isar.inventoryLocals.where().findAll();
    final logs = await isar.inventoryLogLocals
        .where()
        .sortByCreatedAtDesc()
        .findAll();
    final cats = await isar.categoryLocals.where().findAll();
    final racks = await isar.rackLocals.where().findAll();

    final catMap = {for (final c in cats) c.id: c.namaKategori};
    final rackMap = {for (final r in racks) r.id: r.namaRak};

    final now = DateTime.now();
    final DateTime cutoff = switch (period) {
      'Hari Ini' => DateTime(now.year, now.month, now.day).toUtc(),
      '7 Hari Terakhir' =>
        now.subtract(const Duration(days: 7)).toUtc(),
      _ => DateTime(now.year, now.month, 1).toUtc(),
    };

    final items = <PergerakanItem>[];
    for (final p in prods) {
      final pInvs = invs.where((i) => i.productId == p.id).toList();
      final endBalance = pInvs.fold<int>(0, (s, i) => s + i.qtyStok);
      final pLogs = logs
          .where((l) => l.productId == p.id && !l.createdAt.isBefore(cutoff))
          .toList();

      int inBuy = 0;
      int inReturnSell = 0;
      int inTransfer = 0;
      int inAdjust = 0;
      int outReturnBuy = 0;
      int outSell = 0;
      int outTransfer = 0;
      int outAdjust = 0;

      for (final l in pLogs) {
        final delta = l.qtyPerubahan;
        switch (l.tipeMutasi) {
          case 'masuk_grn':
            inBuy += delta.abs();
            break;
          case 'retur_pelanggan':
            inReturnSell += delta.abs();
            break;
          case 'transfer_masuk':
            inTransfer += delta.abs();
            break;
          case 'transfer_keluar':
            outTransfer += delta.abs();
            break;
          case 'keluar_sj':
            outSell += delta.abs();
            break;
          case 'opname_surplus':
            inAdjust += delta.abs();
            break;
          case 'opname_susut':
            outAdjust += delta.abs();
            break;
          case 'koreksi_grn':
            if (delta >= 0) {
              inBuy += delta;
            } else {
              outReturnBuy += delta.abs();
            }
            break;
          default:
            if (delta >= 0) {
              inAdjust += delta;
            } else {
              outAdjust += delta.abs();
            }
        }
      }

      final totalIn = inBuy + inReturnSell + inTransfer + inAdjust;
      final totalOut = outReturnBuy + outSell + outTransfer + outAdjust;
      final startBalance = (endBalance - totalIn + totalOut).clamp(0, 999999);

      final firstInv = pInvs.firstOrNull;
      final rackName = firstInv != null
          ? (rackMap[firstInv.rackId] ?? 'Rak Default')
          : (p.defaultRackId != null
              ? (rackMap[p.defaultRackId] ?? 'Rak A-01')
              : 'Rak A-01');
      final lastDate =
          pLogs.isNotEmpty ? pLogs.first.createdAt : p.updatedAt;

      items.add(
        PergerakanItem(
          productId: p.id,
          name: p.namaProduk,
          sku: p.sku,
          category: catMap[p.categoryId] ?? 'Audio & Multimedia',
          rack: rackName,
          unit: p.satuan,
          startBalance: startBalance,
          endBalance: endBalance,
          inBuy: inBuy,
          inReturnSell: inReturnSell,
          inTransfer: inTransfer,
          inAdjust: inAdjust,
          outReturnBuy: outReturnBuy,
          outSell: outSell,
          outTransfer: outTransfer,
          outAdjust: outAdjust,
          lastMutation: _formatShortDate(lastDate),
        ),
      );
    }

    return items;
  }

  /// Mengambil daftar entri kronologis **Kartu Stok** untuk satu produk dari
  /// koleksi Isar `InventoryLogLocal`.
  static Future<List<KartuStokEntry>> getKartuStokEntries(
      String productId) async {
    final isar = _isar;
    if (isar == null) return const [];

    final logs = await isar.inventoryLogLocals
        .filter()
        .productIdEqualTo(productId)
        .sortByCreatedAtDesc()
        .findAll();
    if (logs.isEmpty) return const [];

    final officers = await isar.officerProfileLocals.where().findAll();
    final offMap = {for (final o in officers) o.id: o.namaLengkap};

    return logs
        .map(
          (l) => KartuStokEntry(
            dateTime: _formatDateTime(l.createdAt),
            docNumber: l.refDocNo,
            mutationType: _labelForMutation(l.tipeMutasi),
            delta: l.qtyPerubahan,
            runningBalance: l.qtySaldoAkhir,
            officer: offMap[l.officerId] ?? 'Petugas Gudang',
          ),
        )
        .toList();
  }

  static String _labelForMutation(String t) => switch (t) {
        'masuk_grn' => 'Penerimaan Pemasok (GRN)',
        'koreksi_grn' => 'Koreksi Penerimaan (GRN)',
        'keluar_sj' => 'Pengeluaran Barang (SJ)',
        'opname_surplus' => 'Opname (Surplus)',
        'opname_susut' => 'Opname (Susut)',
        'transfer_masuk' => 'Transfer Masuk Rak',
        'transfer_keluar' => 'Transfer Keluar Rak',
        'retur_pelanggan' => 'Retur Pelanggan',
        _ => 'Penyesuaian Stok',
      };
}
