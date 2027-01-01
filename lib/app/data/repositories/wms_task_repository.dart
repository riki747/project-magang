import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';

import '../../modules/home/tugas_wms/controllers/tugas_wms_controller.dart';
import '../local/collections/master_collections.dart';
import '../local/collections/ops_collections.dart';
import '../local/isar_service.dart';
import '../sync/sync_engine.dart';
import 'auth_repository.dart';
import 'sales_cycle_repository.dart';

/// ============================================================================
/// WMS TASK REPOSITORY - Tugas Penyimpanan & Transfer Rak (Isar <-> Supabase)
/// ============================================================================
/// Peran Role Gudang:
/// - TIDAK membuat tugas baru (tugas dibuat Admin/Manager di web).
/// - Melihat daftar, memulai tugas (`menunggu` -> `sedang_diproses`),
///   memperbarui progres scan (`qty_diproses` + `kemajuan_persen`), membatalkan,
///   dan menyelesaikan tugas (`selesai`).
/// - Saat tugas **selesai**, mutasi stok dikirim atomik & idempoten via RPC
///   `apply_stock_mutation` (`p_log_id` UUID) dengan `warehouse_id` masing-masing
///   diambil dari `RackLocal` (aman untuk transfer lintas gudang).
/// ============================================================================
class WmsTaskRepository {
  WmsTaskRepository._();

  static Isar? get _isar =>
      Get.isRegistered<IsarService>() ? IsarService.to.maybeDb : null;

  static SyncEngine? get _sync =>
      Get.isRegistered<SyncEngine>() ? SyncEngine.to : null;

  static bool get hasLocalData => _isar != null;

  static String _formatSlashDate(DateTime d) {
    final l = d.toLocal();
    return '${l.day.toString().padLeft(2, '0')}/'
        '${l.month.toString().padLeft(2, '0')}/${l.year}';
  }

  static String _formatSlashDateTime(DateTime d) {
    final l = d.toLocal();
    return '${_formatSlashDate(l)} '
        '${l.hour.toString().padLeft(2, '0')}:'
        '${l.minute.toString().padLeft(2, '0')}';
  }

  static String _statusToUi(String status) => switch (status) {
        'sedang_diproses' => 'Sedang Diproses',
        'selesai' => 'Selesai',
        'dibatalkan' => 'Dibatalkan',
        _ => 'Menunggu',
      };

  /// Memuat daftar tugas WMS beserta detail item, nama rak, & barcode produk.
  static Future<List<WmsTaskRecord>> loadTasks() async {
    final isar = _isar;
    if (isar == null) return const [];

    final rows = await isar.wmsTaskLocals.where().findAll();
    if (rows.isEmpty) return const [];

    final whs = await isar.warehouseLocals.where().findAll();
    final racks = await isar.rackLocals.where().findAll();
    final prods = await isar.productLocals.where().findAll();
    final officers = await isar.officerProfileLocals.where().findAll();

    final whMap = {for (final w in whs) w.id: w.namaGudang};
    final rackMap = {for (final r in racks) r.id: r};
    final prodMap = {for (final p in prods) p.id: p};
    final offMap = {for (final o in officers) o.id: o.namaLengkap};

    // Urutkan tugas aktif di atas, lalu terbaru berdasarkan `updatedAt`
    rows.sort((a, b) {
      int rank(String s) => switch (s) {
            'sedang_diproses' => 0,
            'menunggu' => 1,
            'selesai' => 2,
            _ => 3,
          };
      final rCmp = rank(a.status).compareTo(rank(b.status));
      if (rCmp != 0) return rCmp;
      return b.updatedAt.compareTo(a.updatedAt);
    });

    return rows.map((t) {
      final items = t.items.map((e) {
        final prod = prodMap[e.productId];
        final srcRack = e.rackAsalId != null ? rackMap[e.rackAsalId!] : null;
        final dstRack = rackMap[e.rackTujuanId];
        return WmsTaskLineItem(
          productId: e.productId,
          rackAsalId: e.rackAsalId,
          rackTujuanId: e.rackTujuanId,
          productName: prod?.namaProduk ?? 'Produk Gudang',
          barcode: prod?.barcode ?? prod?.sku ?? '-',
          sourceRack: srcRack?.kodeRak ?? 'Area Terima',
          targetRack: dstRack != null ? '${dstRack.kodeRak} (Tujuan)' : '-',
          requestedQty: e.qtyDiminta,
          processedQty: e.qtyDiproses,
          unit: e.satuan,
        );
      }).toList();

      return WmsTaskRecord(
        id: t.id,
        warehouseId: t.warehouseId,
        code: t.noTugas,
        type: t.tipeTugas == 'penyimpanan' ? 'Penyimpanan' : 'Transfer',
        docTypeLabel: t.docTypeLabel,
        priority: t.prioritas,
        warehouse: whMap[t.warehouseId] ?? 'Gudang Utama',
        createdBy: offMap[t.createdById] ?? 'Admin Gudang',
        assignedTo: offMap[t.assignedToId] ?? 'Petugas Gudang',
        createdAt: SalesCycleRepository.formatDateTime(t.targetDate),
        startedAt:
            t.startedAt != null ? _formatSlashDateTime(t.startedAt!) : '-',
        completedAt:
            t.finishedAt != null ? _formatSlashDateTime(t.finishedAt!) : '-',
        targetDateLabel: _formatSlashDate(t.targetDate),
        status: _statusToUi(t.status),
        items: items,
      );
    }).toList();
  }

  /// Membangun payload baris `wms_task_items` untuk push berurutan setelah `wms_tasks`.
  static List<Map<String, dynamic>> _buildItemPayloads(
    SyncEngine sync,
    WmsTaskLocal row,
  ) {
    return row.items
        .map((e) => {
              'id': sync.generateUuid(),
              'task_id': row.id,
              'product_id': e.productId,
              'rack_asal_id': e.rackAsalId,
              'rack_tujuan_id': e.rackTujuanId,
              'qty_diminta': e.qtyDiminta,
              'qty_diproses': e.qtyDiproses,
              'satuan': e.satuan,
            })
        .toList();
  }

  /// Memulai tugas (`menunggu` -> `sedang_diproses`) di Isar & Supabase.
  static Future<bool> startTask(String? taskId) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null || taskId == null || taskId.isEmpty) {
      return false;
    }

    final row = await isar.wmsTaskLocals.getById(taskId);
    if (row == null || row.status != 'menunggu') return false;

    final now = DateTime.now().toUtc();
    row
      ..status = 'sedang_diproses'
      ..startedAt = row.startedAt ?? now
      ..syncStatus = 'pending_update'
      ..updatedAt = now;
    await isar.writeTxn(() async => isar.wmsTaskLocals.put(row));

    final pushed = await sync.executeOrQueue(
      entityType: 'wms_tasks',
      entityId: row.id,
      operation: 'update',
      payload: {
        'id': row.id,
        'status': 'sedang_diproses',
        'started_at': row.startedAt!.toIso8601String(),
      },
    );
    debugPrint(
      '[WmsTaskRepo][PUSH][MULAI] ${row.noTugas} -> ${pushed ? "OK" : "QUEUE"}',
    );
    return pushed;
  }

  /// Menyimpan progres hasil scan barcode (`qty_diproses` & `kemajuan_persen`).
  static Future<bool> updateTaskProgress({
    required String? taskId,
    required List<WmsTaskLineItem> items,
    required int progressPercent,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null || taskId == null || taskId.isEmpty) {
      return false;
    }

    final row = await isar.wmsTaskLocals.getById(taskId);
    if (row == null || row.status == 'selesai' || row.status == 'dibatalkan') {
      return false;
    }

    final now = DateTime.now().toUtc();
    for (int i = 0; i < row.items.length && i < items.length; i++) {
      row.items[i].qtyDiproses =
          items[i].processedQty.clamp(0, row.items[i].qtyDiminta);
    }
    row
      ..kemajuanPersen = progressPercent.clamp(0, 100)
      ..status = 'sedang_diproses'
      ..startedAt = row.startedAt ?? now
      ..syncStatus = 'pending_update'
      ..updatedAt = now;

    await isar.writeTxn(() async => isar.wmsTaskLocals.put(row));

    final pushed = await sync.executeOrQueue(
      entityType: 'wms_tasks',
      entityId: row.id,
      operation: 'update',
      payload: {
        'id': row.id,
        'status': row.status,
        'kemajuan_persen': row.kemajuanPersen,
        'started_at': row.startedAt!.toIso8601String(),
        '_items': _buildItemPayloads(sync, row),
      },
    );
    debugPrint(
      '[WmsTaskRepo][PUSH][PROGRES] ${row.noTugas} (${row.kemajuanPersen}%) '
      '-> ${pushed ? "OK" : "QUEUE"}',
    );
    return pushed;
  }

  /// Menyelesaikan tugas (`selesai`) sekaligus menjalankan mutasi stok atomik
  /// via RPC `apply_stock_mutation`:
  /// - Jika `rackAsalId != null` (`TRF` atau `PUT` pindah rak): 2 mutasi berpasangan
  ///   (`transfer_keluar` delta `-qty` dari `rackAsalId`, `transfer_masuk` delta `+qty`
  ///   ke `rackTujuanId`) dengan `warehouse_id` masing-masing dari `RackLocal`.
  /// - Jika `rackAsalId == null` (`PUT` dari area terima): 1 mutasi `transfer_masuk`
  ///   delta `+qty` ke `rackTujuanId`.
  static Future<({bool ok, bool pushed, String startedLabel, String doneLabel})>
      completeTask({required String? taskId}) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null || taskId == null || taskId.isEmpty) {
      return (ok: false, pushed: false, startedLabel: '', doneLabel: '');
    }

    final row = await isar.wmsTaskLocals.getById(taskId);
    // Guard keras: tolak eksekusi ulang agar stok tidak berpindah dua kali
    if (row == null || row.status == 'selesai' || row.status == 'dibatalkan') {
      debugPrint(
        '[WmsTaskRepo][GUARD] Tolak penyelesaian ulang tugas id=$taskId '
        '(status=${row?.status}).',
      );
      return (ok: false, pushed: false, startedLabel: '', doneLabel: '');
    }

    final now = DateTime.now().toUtc();
    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final startedAt = row.startedAt ?? now;

    for (final item in row.items) {
      item.qtyDiproses = item.qtyDiminta;
    }
    row
      ..kemajuanPersen = 100
      ..status = 'selesai'
      ..startedAt = startedAt
      ..finishedAt = now
      ..syncStatus = 'pending_update'
      ..updatedAt = now;

    await isar.writeTxn(() async => isar.wmsTaskLocals.put(row));

    bool allPushed = true;
    // Jalankan mutasi stok untuk setiap baris item tugas
    for (final item in row.items) {
      final qty = item.qtyDiminta;
      if (qty <= 0) continue;

      final dstRack = await isar.rackLocals.getById(item.rackTujuanId);
      final dstWhId = dstRack?.warehouseId ?? row.warehouseId;

      if (item.rackAsalId != null && item.rackAsalId!.trim().isNotEmpty) {
        final srcRackId = item.rackAsalId!.trim();
        final srcRack = await isar.rackLocals.getById(srcRackId);
        final srcWhId = srcRack?.warehouseId ?? row.warehouseId;

        final outOk = await _applySingleRackMutation(
          isar: isar,
          sync: sync,
          productId: item.productId,
          warehouseId: srcWhId,
          rackId: srcRackId,
          officerId: cachedOfficer?.officer.id,
          mutationCategory: 'Keluar',
          tipeMutasi: 'transfer_keluar',
          refDocNo: row.noTugas,
          delta: -qty,
          note: 'Transfer keluar tugas ${row.noTugas}',
          now: now,
        );
        if (!outOk) allPushed = false;
      }

      final inOk = await _applySingleRackMutation(
        isar: isar,
        sync: sync,
        productId: item.productId,
        warehouseId: dstWhId,
        rackId: item.rackTujuanId,
        officerId: cachedOfficer?.officer.id,
        mutationCategory: 'Masuk',
        tipeMutasi: 'transfer_masuk',
        refDocNo: row.noTugas,
        delta: qty,
        note: row.tipeTugas == 'penyimpanan'
            ? 'Penyimpanan rak tugas ${row.noTugas}'
            : 'Transfer masuk tugas ${row.noTugas}',
        now: now,
      );
      if (!inOk) allPushed = false;
    }

    final taskOk = await sync.executeOrQueue(
      entityType: 'wms_tasks',
      entityId: row.id,
      operation: 'update',
      payload: {
        'id': row.id,
        'status': 'selesai',
        'kemajuan_persen': 100,
        'started_at': startedAt.toIso8601String(),
        'finished_at': now.toIso8601String(),
        '_items': _buildItemPayloads(sync, row),
      },
    );

    debugPrint(
      '[WmsTaskRepo][PUSH][SELESAI] ${row.noTugas} (items=${row.items.length}) '
      '-> task=${taskOk ? "OK" : "QUEUE"}, stok=${allPushed ? "OK" : "QUEUE"}',
    );

    return (
      ok: true,
      pushed: taskOk && allPushed,
      startedLabel: _formatSlashDateTime(startedAt),
      doneLabel: _formatSlashDateTime(now),
    );
  }

  /// Helper tunggal mutasi 1 sisi rak (`transfer_keluar` atau `transfer_masuk`)
  /// ke Isar dan Supabase RPC `apply_stock_mutation` dengan `p_log_id` UUID idempoten.
  static Future<bool> _applySingleRackMutation({
    required Isar isar,
    required SyncEngine sync,
    required String productId,
    required String warehouseId,
    required String rackId,
    required String? officerId,
    required String mutationCategory,
    required String tipeMutasi,
    required String refDocNo,
    required int delta,
    required String note,
    required DateTime now,
  }) async {
    final invRow = await isar.inventoryLocals
        .filter()
        .productIdEqualTo(productId)
        .and()
        .warehouseIdEqualTo(warehouseId)
        .and()
        .rackIdEqualTo(rackId)
        .findFirst();

    final before = invRow?.qtyStok ?? 0;
    final after = (before + delta).clamp(0, 999999);
    final logId = sync.generateUuid();
    final targetInv = invRow ??
        (InventoryLocal()
          ..id = sync.generateUuid()
          ..productId = productId
          ..warehouseId = warehouseId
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
          ..productId = productId
          ..warehouseId = warehouseId
          ..rackId = rackId
          ..officerId = officerId
          ..mutationCategory = mutationCategory
          ..tipeMutasi = tipeMutasi
          ..refDocNo = refDocNo
          ..qtySebelum = before
          ..qtyPerubahan = delta
          ..qtySaldoAkhir = after
          ..catatan = note
          ..createdAt = now
          ..syncStatus = 'pending_create'
          ..updatedAt = now,
      );
    });

    final pushed = await sync.executeOrQueue(
      entityType: 'inventory_logs',
      entityId: logId,
      operation: 'rpc_stock_mutation',
      payload: {
        'p_product_id': productId,
        'p_warehouse_id': warehouseId,
        'p_rack_id': rackId,
        'p_officer_id': officerId,
        'p_mutation_category': mutationCategory,
        'p_tipe_mutasi': tipeMutasi,
        'p_ref_doc_no': refDocNo,
        'p_delta': delta,
        'p_catatan': note,
        'p_log_id': logId,
      },
    );
    if (pushed) {
      await isar.writeTxn(() async {
        targetInv.syncStatus = 'synced';
        await isar.inventoryLocals.put(targetInv);
      });
    }
    return pushed;
  }

  /// Menandai tugas dibatalkan (`dibatalkan`) tanpa memindahkan stok.
  static Future<bool> cancelTask(String? taskId) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null || taskId == null || taskId.isEmpty) {
      return false;
    }

    final row = await isar.wmsTaskLocals.getById(taskId);
    if (row == null || row.status == 'selesai' || row.status == 'dibatalkan') {
      return false;
    }

    row
      ..status = 'dibatalkan'
      ..syncStatus = 'pending_update'
      ..updatedAt = DateTime.now().toUtc();
    await isar.writeTxn(() async => isar.wmsTaskLocals.put(row));

    final pushed = await sync.executeOrQueue(
      entityType: 'wms_tasks',
      entityId: row.id,
      operation: 'update',
      payload: {'id': row.id, 'status': 'dibatalkan'},
    );
    debugPrint(
      '[WmsTaskRepo][PUSH][BATAL] ${row.noTugas} -> ${pushed ? "OK" : "QUEUE"}',
    );
    return pushed;
  }
}
