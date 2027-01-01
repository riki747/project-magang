import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';

import '../local/collections/master_collections.dart';
import '../local/isar_service.dart';
import '../sync/sync_engine.dart';

/// ============================================================================
/// MASTER REPOSITORY - Gudang, Pemasok, Rak & Kategori (Isar + SyncEngine)
/// ============================================================================
class MasterRepository {
  MasterRepository._();

  static Isar? get _isar =>
      Get.isRegistered<IsarService>() ? IsarService.to.maybeDb : null;

  static SyncEngine? get _sync =>
      Get.isRegistered<SyncEngine>() ? SyncEngine.to : null;

  /// Mengambil seluruh gudang aktif (Read-Only untuk Role Gudang).
  static Future<List<WarehouseLocal>> getWarehouses() async {
    final isar = _isar;
    if (isar == null) return const [];
    return isar.warehouseLocals.filter().deletedAtIsNull().findAll();
  }

  /// Menghitung jumlah rak aktif di dalam suatu gudang.
  static Future<int> countRacksInWarehouse(String warehouseId) async {
    final isar = _isar;
    if (isar == null) return 0;
    return isar.rackLocals
        .filter()
        .warehouseIdEqualTo(warehouseId)
        .and()
        .deletedAtIsNull()
        .count();
  }

  /// Menghitung jumlah SKU unik yang masih memiliki stok > 0 di gudang.
  static Future<int> countActiveSkuInWarehouse(String warehouseId) async {
    final isar = _isar;
    if (isar == null) return 0;
    final invs = await isar.inventoryLocals
        .filter()
        .warehouseIdEqualTo(warehouseId)
        .and()
        .qtyStokGreaterThan(0)
        .findAll();
    return invs.map((e) => e.productId).toSet().length;
  }

  /// Mengambil daftar pemasok dari Isar (Read-Only untuk Role Gudang).
  static Future<List<SupplierLocal>> getSuppliers() async {
    final isar = _isar;
    if (isar == null) return const [];
    return isar.supplierLocals.where().findAll();
  }

  /// Mengambil daftar rak aktif beserta nama gudang dan jumlah SKU terisi.
  static Future<List<({RackLocal rack, String warehouseName, int usedSku})>>
      getRacks() async {
    final isar = _isar;
    if (isar == null) return const [];

    final racks = await isar.rackLocals.filter().deletedAtIsNull().findAll();
    final whs = await isar.warehouseLocals.where().findAll();
    final whMap = {for (final w in whs) w.id: w.namaGudang};
    final invs = await isar.inventoryLocals
        .filter()
        .qtyStokGreaterThan(0)
        .findAll();

    return racks.map((r) {
      final used =
          invs.where((i) => i.rackId == r.id).map((i) => i.productId).toSet();
      return (
        rack: r,
        warehouseName: whMap[r.warehouseId] ?? 'Gudang Utama',
        usedSku: used.length,
      );
    }).toList();
  }

  /// Menyimpan rak baru atau hasil edit ke Isar lalu sinkronisasi ke Supabase.
  static Future<RackLocal?> saveRack({
    String? id,
    required String namaRak,
    required String kodeRak,
    required String warehouseName,
    required String locationType,
    required int maxSku,
    required String deskripsi,
    required bool isActive,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return null;

    final wh = await isar.warehouseLocals
            .filter()
            .namaGudangEqualTo(warehouseName)
            .findFirst() ??
        await isar.warehouseLocals.where().findFirst();
    if (wh == null) return null;

    final isEdit = id != null;
    final entityId = id ?? sync.generateUuid();
    final existing = isEdit ? await isar.rackLocals.getById(entityId) : null;
    final now = DateTime.now().toUtc();

    final row = (existing ?? RackLocal())
      ..id = entityId
      ..warehouseId = wh.id
      ..kodeRak = kodeRak
      ..namaRak = namaRak
      ..locationType = locationType
      ..maxSku = maxSku
      ..deskripsi = deskripsi
      ..isActive = isActive
      ..syncStatus = isEdit ? 'pending_update' : 'pending_create'
      ..updatedAt = now
      ..deletedAt = null;

    await isar.writeTxn(() async => isar.rackLocals.put(row));
    // Online -> langsung push ke Supabase (tanpa menunggu klik Sinkronkan Sekarang).
    // Offline -> otomatis masuk `SyncQueueLocal`.
    final pushed = await sync.executeOrQueue(
      entityType: 'racks',
      entityId: row.id,
      operation: isEdit ? 'update' : 'create',
      payload: {
        'id': row.id,
        'warehouse_id': row.warehouseId,
        'kode_rak': row.kodeRak,
        'nama_rak': row.namaRak,
        'location_type': row.locationType,
        'max_sku': row.maxSku,
        'deskripsi': row.deskripsi,
        'is_active': row.isActive,
        'deleted_at': null,
      },
    );
    debugPrint(
      '[MasterRepository] saveRack ${row.kodeRak} (${isEdit ? "EDIT" : "CREATE"}) -> '
      '${pushed ? "DIRECT PUSH OK" : "DIANTREKAN / GAGAL"}',
    );
    return row;
  }

  /// Soft-delete rak di belakang layar (`deleted_at`) setelah Delete Guard lolos
  static Future<bool> softDeleteRack(String id) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return false;

    final used = await isar.inventoryLocals
        .filter()
        .rackIdEqualTo(id)
        .and()
        .qtyStokGreaterThan(0)
        .count();
    if (used > 0) return false;

    final row = await isar.rackLocals.getById(id);
    if (row == null) return false;
    final now = DateTime.now().toUtc();
    row
      ..deletedAt = now
      ..isActive = false
      ..syncStatus = 'pending_delete'
      ..updatedAt = now;

    await isar.writeTxn(() async => isar.rackLocals.put(row));
    final pushed = await sync.executeOrQueue(
      entityType: 'racks',
      entityId: id,
      operation: 'delete',
      payload: {'deleted_at': now.toIso8601String(), 'is_active': false},
    );
    debugPrint(
      '[MasterRepository] softDeleteRack ${row.kodeRak} (UTC=${now.toIso8601String()}) -> '
      '${pushed ? "DIRECT PUSH OK" : "DIANTREKAN / GAGAL"}',
    );
    return true;
  }

  /// Mengambil daftar kategori aktif beserta jumlah produk yang menggunakannya.
  static Future<List<({CategoryLocal category, int itemCount})>>
      getCategories() async {
    final isar = _isar;
    if (isar == null) return const [];

    final cats =
        await isar.categoryLocals.filter().deletedAtIsNull().findAll();
    final prods =
        await isar.productLocals.filter().deletedAtIsNull().findAll();

    return cats.map((c) {
      final count = prods.where((p) => p.categoryId == c.id).length;
      return (category: c, itemCount: count);
    }).toList();
  }

  /// Menyimpan kategori baru atau hasil edit ke Isar lalu sinkron ke Supabase.
  static Future<CategoryLocal?> saveCategory({
    String? id,
    required String kodeKategori,
    required String namaKategori,
    required String tipe,
    required String locationScope,
    required String deskripsi,
    required bool isActive,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return null;

    final isEdit = id != null;
    final entityId = id ?? sync.generateUuid();
    final existing =
        isEdit ? await isar.categoryLocals.getById(entityId) : null;
    final now = DateTime.now().toUtc();

    final row = (existing ?? CategoryLocal())
      ..id = entityId
      ..kodeKategori = kodeKategori
      ..namaKategori = namaKategori
      ..tipe = tipe
      ..locationScope = locationScope
      ..deskripsi = deskripsi
      ..isActive = isActive
      ..syncStatus = isEdit ? 'pending_update' : 'pending_create'
      ..updatedAt = now
      ..deletedAt = null;

    await isar.writeTxn(() async => isar.categoryLocals.put(row));
    final pushed = await sync.executeOrQueue(
      entityType: 'categories',
      entityId: row.id,
      operation: isEdit ? 'update' : 'create',
      payload: {
        'id': row.id,
        'kode_kategori': row.kodeKategori,
        'nama_kategori': row.namaKategori,
        'tipe': row.tipe,
        'location_scope': row.locationScope,
        'deskripsi': row.deskripsi,
        'is_active': row.isActive,
        'deleted_at': null,
      },
    );
    debugPrint(
      '[MasterRepository] saveCategory ${row.kodeKategori} (${isEdit ? "EDIT" : "CREATE"}) -> '
      '${pushed ? "DIRECT PUSH OK" : "DIANTREKAN / GAGAL"}',
    );
    return row;
  }

  /// Soft-delete kategori di belakang layar (`deleted_at`) setelah Delete Guard lolos
  static Future<bool> softDeleteCategory(String id) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return false;

    final count = await isar.productLocals
        .filter()
        .categoryIdEqualTo(id)
        .and()
        .deletedAtIsNull()
        .count();
    if (count > 0) return false;

    final row = await isar.categoryLocals.getById(id);
    if (row == null) return false;
    final now = DateTime.now().toUtc();
    row
      ..deletedAt = now
      ..isActive = false
      ..syncStatus = 'pending_delete'
      ..updatedAt = now;

    await isar.writeTxn(() async => isar.categoryLocals.put(row));
    final pushed = await sync.executeOrQueue(
      entityType: 'categories',
      entityId: id,
      operation: 'delete',
      payload: {'deleted_at': now.toIso8601String(), 'is_active': false},
    );
    debugPrint(
      '[MasterRepository] softDeleteCategory ${row.kodeKategori} (UTC=${now.toIso8601String()}) -> '
      '${pushed ? "DIRECT PUSH OK" : "DIANTREKAN / GAGAL"}',
    );
    return true;
  }
}
