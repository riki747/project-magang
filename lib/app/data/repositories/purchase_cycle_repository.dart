import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';

import '../../modules/aktivitas/siklus_pembelian/controllers/siklus_pembelian_controller.dart';
import '../local/collections/master_collections.dart';
import '../local/collections/ops_collections.dart';
import '../local/collections/transaction_collections.dart';
import '../local/isar_service.dart';
import '../sync/sync_engine.dart';
import 'auth_repository.dart';
import 'sales_cycle_repository.dart';

/// ============================================================================
/// PURCHASE CYCLE REPOSITORY - Siklus Pembelian (Isar <-> Supabase)
/// ============================================================================
/// Menangani seluruh alur restok barang masuk khusus Role Gudang:
/// 1. `loadLists` -> muat daftar `purchase_requests` (+ `pr_items`) dan
///    `goods_receipt_notes` (+ `grn_items` & riwayat `grn_corrections`).
/// 2. `savePr` -> simpan `PurchaseRequestLocal` (`draf` / `menunggu_persetujuan`)
///    dan push ke tabel `purchase_requests` + `pr_items`.
/// 3. `submitGrn` -> simpan `GoodsReceiptLocal` (`goods_receipt_notes` +
///    `grn_items`), kurangi `remaining_qty` PR terkait, tambah stok fisik
///    melalui RPC atomik `apply_stock_mutation` (`masuk_grn`), serta catat
///    batch baru pada `stock_batches` untuk laporan Umur Persediaan.
/// 4. `applyGrnCorrection` -> simpan audit ke `grn_corrections`, perbarui
///    `qty_diterima` + `kondisi` + status `'dikoreksi'` (tanpa menimpa
///    `qty_awal`), lalu sesuaikan selisih stok (`correctedQty - prevQty`)
///    via RPC `apply_stock_mutation` (`koreksi_grn`).
/// ============================================================================
class PurchaseCycleRepository {
  PurchaseCycleRepository._();

  static Isar? get _isar =>
      Get.isRegistered<IsarService>() ? IsarService.to.maybeDb : null;

  static SyncEngine? get _sync =>
      Get.isRegistered<SyncEngine>() ? SyncEngine.to : null;

  static bool get hasLocalData => _isar != null;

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

  /// Konversi label status PR UI <-> nilai CHECK constraint di database.
  static String _prStatusToUi(String status) => switch (status) {
        'disetujui_po' => 'Disetujui (PO)',
        'draf' => 'Draf',
        _ => 'Menunggu Persetujuan',
      };

  /// Konversi nilai kondisi fisik GRN UI <-> nilai CHECK constraint database.
  static String _conditionToDb(String label) => switch (label) {
        'Kurang' => 'kurang',
        'Rusak Sebagian' => 'rusak_sebagian',
        _ => 'baik',
      };

  static String _conditionToUi(String value) => switch (value) {
        'kurang' => 'Kurang',
        'rusak_sebagian' => 'Rusak Sebagian',
        _ => 'Baik',
      };

  /// Memuat daftar PR dan GRN dari Isar lokal (terbaru di atas).
  static Future<({List<PrRecord> prs, List<GrnRecord> grns})>
      loadLists() async {
    final isar = _isar;
    if (isar == null) {
      return (prs: const <PrRecord>[], grns: const <GrnRecord>[]);
    }

    final prRows = await isar.purchaseRequestLocals.where().findAll();
    final grnRows = await isar.goodsReceiptLocals.where().findAll();
    final corrRows = await isar.grnCorrectionLocals.where().findAll();
    final whs = await isar.warehouseLocals.where().findAll();
    final sups = await isar.supplierLocals.where().findAll();
    final prods = await isar.productLocals.where().findAll();
    final cats = await isar.categoryLocals.where().findAll();
    final officers = await isar.officerProfileLocals.where().findAll();

    final whMap = {for (final w in whs) w.id: w.namaGudang};
    final supMap = {for (final s in sups) s.id: s.namaPemasok};
    final prodMap = {for (final p in prods) p.id: p};
    final catMap = {for (final c in cats) c.id: c.namaKategori};
    final offMap = {for (final o in officers) o.id: o.namaLengkap};

    // Ambil koreksi terbaru untuk setiap GRN agar alasan & waktu tampil akurat
    corrRows.sort((a, b) => b.correctedAt.compareTo(a.correctedAt));
    final latestCorrByGrn = <String, GrnCorrectionLocal>{};
    for (final c in corrRows) {
      latestCorrByGrn.putIfAbsent(c.grnId, () => c);
    }

    prRows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    grnRows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    // Kumpulkan `prId` yang sudah punya GRN agar PR selesai tidak tampil ganda
    final prIdsWithGrn = grnRows
        .map((g) => g.prId?.trim() ?? '')
        .where((id) => id.isNotEmpty)
        .toSet();

    // Tampilkan hanya PR aktif yang belum memiliki GRN dan masih punya remainingQty > 0
    final prs = prRows
        .where(
          (p) =>
              !prIdsWithGrn.contains(p.id) &&
              p.items.any((item) => item.remainingQty > 0),
        )
        .map((p) {
      final items = p.items.map((e) {
        final prod = prodMap[e.productId];
        return PrItemLine(
          productId: e.productId,
          productName: prod?.namaProduk ?? 'Produk Gudang',
          sku: prod?.sku ?? '-',
          category: prod != null
              ? (catMap[prod.categoryId] ?? 'Elektronik')
              : 'Elektronik',
          qty: e.qtyDiminta,
          remainingQty: e.remainingQty,
          unit: e.satuan,
          note: e.catatan,
        );
      }).toList();

      return PrRecord(
        id: p.id,
        warehouseId: p.warehouseId,
        supplierId: p.supplierId,
        code: p.noPr,
        poCode: p.noPoReferensi ?? '',
        date: SalesCycleRepository.formatShortDate(p.tanggalPr),
        deliveryDate: SalesCycleRepository.formatShortDate(p.tanggalPengiriman),
        requester: offMap[p.officerId] ?? 'Petugas Gudang',
        warehouse: whMap[p.warehouseId] ?? 'Gudang Utama',
        supplier: supMap[p.supplierId] ?? 'Pemasok Umum',
        status: _prStatusToUi(p.status),
        note: p.catatan,
        items: items,
      );
    }).toList();

    final grns = grnRows.map((g) {
      final firstItem = g.items.firstOrNull;
      final prod = firstItem != null ? prodMap[firstItem.productId] : null;
      final latestCorr = latestCorrByGrn[g.id];
      final condDb = firstItem?.kondisi ?? g.kondisi;

      return GrnRecord(
        id: g.id,
        prId: g.prId,
        productId: firstItem?.productId,
        warehouseId: g.warehouseId,
        supplierId: g.supplierId,
        code: g.noGrn,
        poCode: g.noPo,
        deliveryNoteNo: g.noSuratJalan,
        date: SalesCycleRepository.formatShortDate(g.tanggalTerima),
        receivedAt: SalesCycleRepository.formatDateTime(g.receivedAt),
        warehouse: whMap[g.warehouseId] ?? 'Gudang Utama',
        supplier: supMap[g.supplierId] ?? 'Pemasok Umum',
        courier: g.kurir,
        receiver: offMap[g.officerId] ?? 'Petugas Gudang',
        productName: prod?.namaProduk ?? 'Produk Gudang',
        sku: prod?.sku ?? '-',
        category: prod != null
            ? (catMap[prod.categoryId] ?? 'Elektronik')
            : 'Elektronik',
        unit: firstItem?.satuan ?? prod?.satuan ?? 'Pcs',
        poQty: firstItem?.qtyPo ?? 0,
        originalQty: firstItem?.qtyAwal ?? 0,
        receivedQty: firstItem?.qtyDiterima ?? 0,
        condition: _conditionToUi(condDb),
        status: g.status == 'dikoreksi' ? 'Dikoreksi' : 'Diterima',
        note: g.catatan,
        correctionReason: latestCorr?.alasanKoreksi ?? '',
        correctedAt: latestCorr != null
            ? SalesCycleRepository.formatDateTime(latestCorr.correctedAt)
            : '',
      );
    }).toList();

    return (prs: prs, grns: grns);
  }

  /// Mengecek apakah dokumen PR sudah memiliki Penerimaan Barang (GRN) di Isar.
  static Future<bool> hasGrnForPr(String? prId) async {
    final isar = _isar;
    final trimmed = prId?.trim() ?? '';
    if (isar == null || trimmed.isEmpty) return false;
    final existing = await isar.goodsReceiptLocals
        .filter()
        .prIdEqualTo(trimmed)
        .findFirst();
    return existing != null;
  }

  /// Menyimpan Permintaan Pembelian (PR) baru ke Isar dan mengirim ke Supabase
  /// (`purchase_requests` + `pr_items`).
  static Future<({PrRecord? record, bool pushed})> savePr({
    required DateTime tanggalPr,
    required DateTime tanggalPengiriman,
    required String warehouseName,
    required String supplierName,
    required String catatan,
    String? lampiranFile,
    required bool isDraft,
    required List<PrItemLine> items,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) {
      return (record: null, pushed: false);
    }

    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final whs = await isar.warehouseLocals.filter().deletedAtIsNull().findAll();
    final targetWh =
        whs.firstWhereOrNull((w) => w.namaGudang == warehouseName) ??
            whs.firstOrNull;
    if (targetWh == null) {
      debugPrint('[PurchaseCycleRepo][ERROR] Gudang tidak ditemukan untuk PR.');
      return (record: null, pushed: false);
    }

    final sups = await isar.supplierLocals.where().findAll();
    final targetSup =
        sups.firstWhereOrNull((s) => s.namaPemasok == supplierName) ??
            sups.firstOrNull;

    final resolvedEmbeds = <PrItemEmbed>[];
    final uiItems = <PrItemLine>[];
    for (final line in items) {
      var prodId = line.productId;
      if (prodId == null || prodId.isEmpty) {
        final bySku = await isar.productLocals
            .filter()
            .skuEqualTo(line.sku)
            .findFirst();
        prodId = bySku?.id;
      }
      if (prodId == null || line.qty <= 0) continue;
      resolvedEmbeds.add(
        PrItemEmbed()
          ..productId = prodId
          ..qtyDiminta = line.qty
          ..remainingQty = line.qty
          ..satuan = line.unit
          ..catatan = line.note,
      );
      uiItems.add(
        PrItemLine(
          productId: prodId,
          productName: line.productName,
          sku: line.sku,
          category: line.category,
          qty: line.qty,
          remainingQty: line.qty,
          unit: line.unit,
          note: line.note,
        ),
      );
    }
    if (resolvedEmbeds.isEmpty) {
      debugPrint('[PurchaseCycleRepo][ERROR] Tidak ada item produk valid di PR.');
      return (record: null, pushed: false);
    }

    final now = DateTime.now().toUtc();
    final prDay = DateTime(tanggalPr.year, tanggalPr.month, tanggalPr.day);
    final delivDay = DateTime(
      tanggalPengiriman.year,
      tanggalPengiriman.month,
      tanggalPengiriman.day,
    );
    final id = sync.generateUuid();
    final noPr = _docCode('PR');
    final dbStatus = isDraft ? 'draf' : 'menunggu_persetujuan';

    final row = PurchaseRequestLocal()
      ..id = id
      ..noPr = noPr
      ..noPoReferensi = null
      ..warehouseId = targetWh.id
      ..supplierId = targetSup?.id
      ..officerId = cachedOfficer?.officer.id
      ..tanggalPr = prDay
      ..tanggalPengiriman = delivDay
      ..catatan = catatan.trim()
      ..lampiranFile =
          (lampiranFile?.trim().isEmpty ?? true) ? null : lampiranFile!.trim()
      ..status = dbStatus
      ..items = resolvedEmbeds
      ..syncStatus = 'pending_create'
      ..updatedAt = now;

    await isar.writeTxn(() async {
      await isar.purchaseRequestLocals.put(row);
    });

    final itemPayloads = resolvedEmbeds
        .map((e) => {
              'id': sync.generateUuid(),
              'pr_id': id,
              'product_id': e.productId,
              'qty_diminta': e.qtyDiminta,
              'remaining_qty': e.remainingQty,
              'satuan': e.satuan,
              'catatan': e.catatan,
            })
        .toList();

    final pushed = await sync.executeOrQueue(
      entityType: 'purchase_requests',
      entityId: id,
      operation: 'create',
      payload: {
        'id': id,
        'no_pr': noPr,
        'no_po_referensi': null,
        'warehouse_id': targetWh.id,
        'supplier_id': targetSup?.id,
        'officer_id': row.officerId,
        'tanggal_pr': _toIsoDate(prDay),
        'tanggal_pengiriman': _toIsoDate(delivDay),
        'catatan': row.catatan,
        'lampiran_file': row.lampiranFile,
        'status': dbStatus,
        '_items': itemPayloads,
      },
    );

    debugPrint(
      '[PurchaseCycleRepo][PUSH][PR] $noPr (status=$dbStatus, items=${itemPayloads.length}) -> '
      '${pushed ? "MASUK KE SUPABASE (tabel: purchase_requests + pr_items)" : "OFFLINE / ANTREAN SYNC"}',
    );

    final record = PrRecord(
      id: id,
      warehouseId: targetWh.id,
      supplierId: targetSup?.id,
      code: noPr,
      poCode: '',
      date: SalesCycleRepository.formatShortDate(prDay),
      deliveryDate: SalesCycleRepository.formatShortDate(delivDay),
      requester: cachedOfficer?.officer.namaLengkap ?? 'Petugas Gudang',
      warehouse: targetWh.namaGudang,
      supplier: targetSup?.namaPemasok ?? supplierName,
      status: _prStatusToUi(dbStatus),
      note: row.catatan,
      items: uiItems,
    );
    return (record: record, pushed: pushed);
  }

  /// Menyimpan Penerimaan Barang (GRN) ke Isar & Supabase (`goods_receipt_notes`
  /// + `grn_items`), memperbarui `remaining_qty` PR terkait, menambah stok fisik
  /// via RPC `apply_stock_mutation` (`masuk_grn`), serta membuat batch baru pada
  /// `stock_batches` untuk pelacakan Umur Persediaan.
  static Future<({GrnRecord? record, bool pushed})> submitGrn({
    String? prId,
    required String poCode,
    required DateTime tanggalTerima,
    required String warehouseName,
    required String supplierName,
    required String noSuratJalan,
    required String receiverName,
    required String productIdOrEmpty,
    required String productName,
    required String sku,
    required String unit,
    required int qtyPo,
    required int qtyDiterima,
    required String conditionLabel,
    required String catatan,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) {
      return (record: null, pushed: false);
    }

    // Guard keras anti-double-GRN & anti-tambah stok ganda untuk `pr_id` yang sama
    final trimmedPrId = prId?.trim() ?? '';
    if (trimmedPrId.isNotEmpty) {
      final existingGrn = await isar.goodsReceiptLocals
          .filter()
          .prIdEqualTo(trimmedPrId)
          .findFirst();
      if (existingGrn != null) {
        debugPrint(
          '[PurchaseCycleRepo][GUARD] Tolak duplikat GRN untuk prId=$trimmedPrId '
          '(sudah ada ${existingGrn.noGrn}).',
        );
        return (record: null, pushed: false);
      }
    }

    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final whs = await isar.warehouseLocals.filter().deletedAtIsNull().findAll();
    final targetWh =
        whs.firstWhereOrNull((w) => w.namaGudang == warehouseName) ??
            whs.firstOrNull;
    final sups = await isar.supplierLocals.where().findAll();
    final targetSup =
        sups.firstWhereOrNull((s) => s.namaPemasok == supplierName) ??
            sups.firstOrNull;

    var resolvedProdId = productIdOrEmpty.trim();
    ProductLocal? prod = resolvedProdId.isNotEmpty
        ? await isar.productLocals.getById(resolvedProdId)
        : null;
    prod ??= await isar.productLocals.filter().skuEqualTo(sku).findFirst();
    if (targetWh == null || targetSup == null || prod == null) {
      debugPrint(
        '[PurchaseCycleRepo][ERROR] Data referensi GRN tidak lengkap '
        '(wh=${targetWh != null}, sup=${targetSup != null}, prod=${prod != null}).',
      );
      return (record: null, pushed: false);
    }

    final invRow = await isar.inventoryLocals
            .filter()
            .productIdEqualTo(prod.id)
            .and()
            .warehouseIdEqualTo(targetWh.id)
            .findFirst() ??
        await isar.inventoryLocals
            .filter()
            .productIdEqualTo(prod.id)
            .findFirst();
    final racksInWh = await isar.rackLocals
        .filter()
        .warehouseIdEqualTo(targetWh.id)
        .and()
        .deletedAtIsNull()
        .findAll();
    final targetWhId = invRow?.warehouseId ?? targetWh.id;
    final rackId = invRow?.rackId ??
        racksInWh.firstWhereOrNull((r) => r.id == prod!.defaultRackId)?.id ??
        racksInWh.firstOrNull?.id ??
        prod.defaultRackId;
    if (rackId == null) {
      debugPrint(
        '[PurchaseCycleRepo][ERROR] Rak tujuan tidak ditemukan untuk GRN (${prod.sku}).',
      );
      return (record: null, pushed: false);
    }

    final now = DateTime.now().toUtc();
    final receiveDay = DateTime(
      tanggalTerima.year,
      tanggalTerima.month,
      tanggalTerima.day,
    );
    final grnId = sync.generateUuid();
    final noGrn = _docCode('GRN');
    final condDb = _conditionToDb(conditionLabel);
    final grnEmbed = GrnItemEmbed()
      ..productId = prod.id
      ..qtyPo = qtyPo
      ..qtyAwal = qtyDiterima
      ..qtyDiterima = qtyDiterima
      ..satuan = unit
      ..kondisi = condDb;

    final grnRow = GoodsReceiptLocal()
      ..id = grnId
      ..noGrn = noGrn
      ..prId = (prId?.trim().isEmpty ?? true) ? null : prId!.trim()
      ..noPo = poCode.trim().isEmpty ? 'PO-LANGSUNG' : poCode.trim()
      ..noSuratJalan = noSuratJalan.trim()
      ..supplierId = targetSup.id
      ..warehouseId = targetWhId
      ..officerId = cachedOfficer?.officer.id
      ..kurir = 'Kurir Internal'
      ..tanggalTerima = receiveDay
      ..receivedAt = now
      ..kondisi = condDb
      ..catatan = catatan.trim()
      ..status = 'diterima'
      ..items = [grnEmbed]
      ..syncStatus = 'pending_create'
      ..updatedAt = now;

    // 1. Simpan dokumen GRN lokal + perbarui remaining_qty PR bila terhubung
    PurchaseRequestLocal? linkedPr;
    await isar.writeTxn(() async {
      await isar.goodsReceiptLocals.put(grnRow);
      if (grnRow.prId != null) {
        final pr = await isar.purchaseRequestLocals.getById(grnRow.prId!);
        if (pr != null) {
          final updatedItems = pr.items.map((item) {
            if (item.productId == prod!.id) {
              item.remainingQty =
                  (item.remainingQty - qtyDiterima).clamp(0, item.qtyDiminta);
            }
            return item;
          }).toList();
          pr
            ..items = updatedItems
            ..syncStatus = 'pending_update'
            ..updatedAt = now;
          await isar.purchaseRequestLocals.put(pr);
          linkedPr = pr;
        }
      }
    });

    final grnItemPayload = {
      'id': sync.generateUuid(),
      'grn_id': grnId,
      'product_id': prod.id,
      'qty_po': qtyPo,
      'qty_awal': qtyDiterima,
      'qty_diterima': qtyDiterima,
      'satuan': unit,
      'kondisi': condDb,
    };

    final grnPushed = await sync.executeOrQueue(
      entityType: 'goods_receipt_notes',
      entityId: grnId,
      operation: 'create',
      payload: {
        'id': grnId,
        'no_grn': noGrn,
        'pr_id': grnRow.prId,
        'no_po': grnRow.noPo,
        'no_surat_jalan': grnRow.noSuratJalan,
        'supplier_id': targetSup.id,
        'warehouse_id': targetWhId,
        'officer_id': grnRow.officerId,
        'kurir': grnRow.kurir,
        'tanggal_terima': _toIsoDate(receiveDay),
        'received_at': now.toIso8601String(),
        'kondisi': condDb,
        'catatan': grnRow.catatan,
        'status': 'diterima',
        '_items': [grnItemPayload],
      },
    );

    if (linkedPr != null) {
      await _syncPrItemsAfterReceipt(sync, linkedPr!);
    }

    // 2. Tambah stok fisik atomik via RPC `apply_stock_mutation` (`masuk_grn`)
    final before = invRow?.qtyStok ?? 0;
    final after = before + qtyDiterima;
    final logId = sync.generateUuid();
    final targetInv = invRow ??
        (InventoryLocal()
          ..id = sync.generateUuid()
          ..productId = prod.id
          ..warehouseId = targetWhId
          ..rackId = rackId
          ..maxCapacity = 1000);
    await isar.writeTxn(() async {
      targetInv
        ..qtyStok = after
        ..syncStatus = 'pending_update'
        ..updatedAt = now;
      await isar.inventoryLocals.put(targetInv);

      await isar.inventoryLogLocals.put(
        InventoryLogLocal()
          ..id = logId
          ..productId = prod!.id
          ..warehouseId = targetWhId
          ..rackId = rackId
          ..officerId = cachedOfficer?.officer.id
          ..mutationCategory = 'Masuk'
          ..tipeMutasi = 'masuk_grn'
          ..refDocNo = noGrn
          ..qtySebelum = before
          ..qtyPerubahan = qtyDiterima
          ..qtySaldoAkhir = after
          ..catatan = 'Penerimaan barang GRN $noGrn (${grnRow.noPo})'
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
        'p_product_id': prod.id,
        'p_warehouse_id': targetWhId,
        'p_rack_id': rackId,
        'p_officer_id': cachedOfficer?.officer.id,
        'p_mutation_category': 'Masuk',
        'p_tipe_mutasi': 'masuk_grn',
        'p_ref_doc_no': noGrn,
        'p_delta': qtyDiterima,
        'p_catatan': 'Penerimaan barang GRN $noGrn (${grnRow.noPo})',
        'p_log_id': logId,
      },
    );
    if (mutOk) {
      await isar.writeTxn(() async {
        targetInv.syncStatus = 'synced';
        await isar.inventoryLocals.put(targetInv);
      });
    }

    // 3. Catat batch baru untuk Laporan Umur Persediaan (`stock_batches`)
    final batchId = sync.generateUuid();
    final batch = StockBatchLocal()
      ..id = batchId
      ..productId = prod.id
      ..warehouseId = targetWhId
      ..rackId = rackId
      ..grnId = grnId
      ..receivedAt = now
      ..qtyRemaining = qtyDiterima
      ..syncStatus = 'pending_create'
      ..updatedAt = now;
    await isar.writeTxn(() async {
      await isar.stockBatchLocals.put(batch);
    });
    final batchOk = await sync.executeOrQueue(
      entityType: 'stock_batches',
      entityId: batchId,
      operation: 'create',
      payload: {
        'id': batchId,
        'product_id': prod.id,
        'warehouse_id': targetWhId,
        'rack_id': rackId,
        'grn_id': grnId,
        'received_at': now.toIso8601String(),
        'qty_remaining': qtyDiterima,
      },
    );

    debugPrint(
      '[PurchaseCycleRepo][PUSH][GRN] $noGrn (${prod.sku} +$qtyDiterima $unit) -> '
      'grn=${grnPushed ? "OK" : "QUEUE"}, '
      'stok=${mutOk ? "OK" : "QUEUE"}, '
      'batch=${batchOk ? "OK" : "QUEUE"}',
    );

    final cat = await isar.categoryLocals.getById(prod.categoryId);
    final record = GrnRecord(
      id: grnId,
      prId: grnRow.prId,
      productId: prod.id,
      warehouseId: targetWh.id,
      supplierId: targetSup.id,
      code: noGrn,
      poCode: grnRow.noPo,
      deliveryNoteNo: grnRow.noSuratJalan,
      date: SalesCycleRepository.formatShortDate(receiveDay),
      receivedAt: SalesCycleRepository.formatDateTime(now),
      warehouse: targetWh.namaGudang,
      supplier: targetSup.namaPemasok,
      courier: grnRow.kurir,
      receiver: receiverName.trim().isEmpty
          ? (cachedOfficer?.officer.namaLengkap ?? 'Petugas Gudang')
          : receiverName.trim(),
      productName: prod.namaProduk,
      sku: prod.sku,
      category: cat?.namaKategori ?? 'Elektronik',
      unit: unit,
      poQty: qtyPo,
      originalQty: qtyDiterima,
      receivedQty: qtyDiterima,
      condition: conditionLabel,
      status: 'Diterima',
      note: grnRow.catatan,
    );
    return (record: record, pushed: grnPushed && mutOk && batchOk);
  }

  /// Menerapkan Koreksi Qty & kondisi pada GRN yang sudah diterima:
  /// - Menambah baris audit immutable pada `grn_corrections`.
  /// - Memperbarui `qty_diterima` + `kondisi` + status `'dikoreksi'` tanpa
  ///   menimpa `qty_awal` sehingga riwayat awal tetap terlihat.
  /// - Menghitung selisih `delta = correctedQty - previousQty` lalu menyesuaikan
  ///   stok fisik via RPC `apply_stock_mutation` (`koreksi_grn`) serta batch terkait.
  static Future<({bool ok, bool pushed, String correctedAtLabel})>
      applyGrnCorrection({
    required GrnRecord grn,
    required int correctedQty,
    required String conditionLabel,
    required String reason,
  }) async {
    final isar = _isar;
    final sync = _sync;
    final grnId = grn.id;
    if (isar == null || sync == null || grnId == null || grnId.isEmpty) {
      return (ok: false, pushed: false, correctedAtLabel: '');
    }

    final grnRow = await isar.goodsReceiptLocals.getById(grnId);
    if (grnRow == null || grnRow.items.isEmpty) {
      return (ok: false, pushed: false, correctedAtLabel: '');
    }

    final firstItem = grnRow.items.first;
    final previousQty = firstItem.qtyDiterima;
    final delta = correctedQty - previousQty;
    final condDb = _conditionToDb(conditionLabel);
    final now = DateTime.now().toUtc();
    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final corrId = sync.generateUuid();

    final corrRow = GrnCorrectionLocal()
      ..id = corrId
      ..grnId = grnId
      ..productId = firstItem.productId
      ..qtySebelum = previousQty
      ..qtySesudah = correctedQty
      ..alasanKoreksi = reason.trim()
      ..officerId = cachedOfficer?.officer.id
      ..correctedAt = now
      ..syncStatus = 'pending_create'
      ..updatedAt = now;

    PurchaseRequestLocal? linkedPr;
    await isar.writeTxn(() async {
      await isar.grnCorrectionLocals.put(corrRow);
      firstItem
        ..qtyDiterima = correctedQty
        ..kondisi = condDb;
      grnRow
        ..items = [firstItem, ...grnRow.items.skip(1)]
        ..kondisi = condDb
        ..status = 'dikoreksi'
        ..syncStatus = 'pending_update'
        ..updatedAt = now;
      await isar.goodsReceiptLocals.put(grnRow);

      if (grnRow.prId != null && delta != 0) {
        final pr = await isar.purchaseRequestLocals.getById(grnRow.prId!);
        if (pr != null) {
          final nextItems = pr.items.map((item) {
            if (item.productId == firstItem.productId) {
              item.remainingQty =
                  (item.remainingQty - delta).clamp(0, item.qtyDiminta);
            }
            return item;
          }).toList();
          pr
            ..items = nextItems
            ..syncStatus = 'pending_update'
            ..updatedAt = now;
          await isar.purchaseRequestLocals.put(pr);
          linkedPr = pr;
        }
      }
    });

    final corrPushed = await sync.executeOrQueue(
      entityType: 'grn_corrections',
      entityId: corrId,
      operation: 'create',
      payload: {
        'id': corrId,
        'grn_id': grnId,
        'product_id': firstItem.productId,
        'qty_sebelum': previousQty,
        'qty_sesudah': correctedQty,
        'alasan_koreksi': corrRow.alasanKoreksi,
        'officer_id': corrRow.officerId,
        'corrected_at': now.toIso8601String(),
      },
    );

    final grnItemsPayload = grnRow.items
        .map((e) => {
              'id': sync.generateUuid(),
              'grn_id': grnId,
              'product_id': e.productId,
              'qty_po': e.qtyPo,
              'qty_awal': e.qtyAwal,
              'qty_diterima': e.qtyDiterima,
              'satuan': e.satuan,
              'kondisi': e.kondisi,
            })
        .toList();

    final grnPushed = await sync.executeOrQueue(
      entityType: 'goods_receipt_notes',
      entityId: grnId,
      operation: 'update',
      payload: {
        'id': grnId,
        'kondisi': condDb,
        'status': 'dikoreksi',
        '_items': grnItemsPayload,
      },
    );

    if (linkedPr != null) {
      await _syncPrItemsAfterReceipt(sync, linkedPr!);
    }

    bool mutOk = true;
    if (delta != 0) {
      final invRow = await isar.inventoryLocals
              .filter()
              .productIdEqualTo(firstItem.productId)
              .and()
              .warehouseIdEqualTo(grnRow.warehouseId)
              .findFirst() ??
          await isar.inventoryLocals
              .filter()
              .productIdEqualTo(firstItem.productId)
              .findFirst();
      final prod = await isar.productLocals.getById(firstItem.productId);
      final rackId = invRow?.rackId ?? prod?.defaultRackId;
      if (rackId != null) {
        final before = invRow?.qtyStok ?? 0;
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
              ..productId = firstItem.productId
              ..warehouseId = invRow?.warehouseId ?? grnRow.warehouseId
              ..rackId = rackId
              ..officerId = cachedOfficer?.officer.id
              ..mutationCategory = 'Penyesuaian'
              ..tipeMutasi = 'koreksi_grn'
              ..refDocNo = grnRow.noGrn
              ..qtySebelum = before
              ..qtyPerubahan = delta
              ..qtySaldoAkhir = after
              ..catatan = 'Koreksi GRN ${grnRow.noGrn}: ${corrRow.alasanKoreksi}'
              ..createdAt = now
              ..syncStatus = 'pending_create'
              ..updatedAt = now,
          );
        });

        mutOk = await sync.executeOrQueue(
          entityType: 'inventory_logs',
          entityId: logId,
          operation: 'rpc_stock_mutation',
          payload: {
            'p_product_id': firstItem.productId,
            'p_warehouse_id': invRow?.warehouseId ?? grnRow.warehouseId,
            'p_rack_id': rackId,
            'p_officer_id': cachedOfficer?.officer.id,
            'p_mutation_category': 'Penyesuaian',
            'p_tipe_mutasi': 'koreksi_grn',
            'p_ref_doc_no': grnRow.noGrn,
            'p_delta': delta,
            'p_catatan':
                'Koreksi GRN ${grnRow.noGrn}: ${corrRow.alasanKoreksi}',
            'p_log_id': logId,
          },
        );
        if (mutOk && invRow != null) {
          await isar.writeTxn(() async {
            invRow.syncStatus = 'synced';
            await isar.inventoryLocals.put(invRow);
          });
        }

        // Sesuaikan sisa qty pada batch stok terkait GRN agar umur stok tetap akurat
        final batch = await isar.stockBatchLocals
            .filter()
            .grnIdEqualTo(grnId)
            .and()
            .productIdEqualTo(firstItem.productId)
            .findFirst();
        if (batch != null) {
          batch
            ..qtyRemaining = (batch.qtyRemaining + delta).clamp(0, 999999)
            ..syncStatus = 'pending_update'
            ..updatedAt = now;
          await isar.writeTxn(() async {
            await isar.stockBatchLocals.put(batch);
          });
          await sync.executeOrQueue(
            entityType: 'stock_batches',
            entityId: batch.id,
            operation: 'update',
            payload: {
              'id': batch.id,
              'qty_remaining': batch.qtyRemaining,
            },
          );
        }
      }
    }

    debugPrint(
      '[PurchaseCycleRepo][PUSH][KOREKSI GRN] ${grnRow.noGrn} '
      '($previousQty -> $correctedQty, delta=$delta, kondisi=$condDb) -> '
      'corr=${corrPushed ? "OK" : "QUEUE"}, '
      'grn=${grnPushed ? "OK" : "QUEUE"}, '
      'stok=${mutOk ? "OK" : "QUEUE"}',
    );
    return (
      ok: true,
      pushed: corrPushed && grnPushed && mutOk,
      correctedAtLabel: SalesCycleRepository.formatDateTime(now),
    );
  }

  /// Menyelaraskan ulang item `pr_items` ke Supabase setelah GRN / koreksi GRN.
  static Future<void> _syncPrItemsAfterReceipt(
    SyncEngine sync,
    PurchaseRequestLocal pr,
  ) async {
    final prItemsPayload = pr.items
        .map((e) => {
              'id': sync.generateUuid(),
              'pr_id': pr.id,
              'product_id': e.productId,
              'qty_diminta': e.qtyDiminta,
              'remaining_qty': e.remainingQty,
              'satuan': e.satuan,
              'catatan': e.catatan,
            })
        .toList();
    await sync.executeOrQueue(
      entityType: 'purchase_requests',
      entityId: pr.id,
      operation: 'update',
      payload: {
        'id': pr.id,
        'status': pr.status,
        '_items': prItemsPayload,
      },
    );
  }
}
