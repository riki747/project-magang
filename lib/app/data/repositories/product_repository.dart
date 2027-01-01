import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';

import '../../modules/persediaan/stok_produk/controllers/stok_produk_controller.dart';
import '../../widgets/fullscreen_image_viewer.dart';
import '../local/collections/master_collections.dart';
import '../local/collections/ops_collections.dart';
import '../local/isar_service.dart';
import '../sync/sync_engine.dart';
import 'auth_repository.dart';

/// ============================================================================
/// PRODUCT REPOSITORY - Master Produk, Tong Sampah & Mutasi Stok Idempoten
/// ============================================================================
/// - Pull selalu lewat view `v_products_gudang` (bebas kolom HPP/Harga Jual).
/// - Write `products` TIDAK menyertakan `harga_beli` / `harga_jual` agar nilai
///   harga ERP di server tidak tertimpa saat petugas gudang mengedit info fisik.
/// - Penyesuaian stok manual memakai RPC **`apply_stock_mutation`** dengan
///   `p_log_id` UUID client-side agar retry offline tidak menggandakan mutasi.
/// ============================================================================
class ProductRepository {
  ProductRepository._();

  static Isar? get _isar =>
      Get.isRegistered<IsarService>() ? IsarService.to.maybeDb : null;

  static SyncEngine? get _sync =>
      Get.isRegistered<SyncEngine>() ? SyncEngine.to : null;

  static bool get hasLocalData => _isar != null;

  /// Mengambil daftar produk aktif (`deleted: false`) atau Tong Sampah (`deleted: true`)
  /// dari Isar beserta relasi kategori, pemasok, rak, gudang, dan stok per lokasi.
  static Future<List<ProdukItem>> getProducts({bool deleted = false}) async {
    final isar = _isar;
    if (isar == null) return const [];

    final prods = deleted
        ? await isar.productLocals.filter().deletedAtIsNotNull().findAll()
        : await isar.productLocals.filter().deletedAtIsNull().findAll();
    if (prods.isEmpty) return const [];

    final cats = await isar.categoryLocals.where().findAll();
    final sups = await isar.supplierLocals.where().findAll();
    final racks = await isar.rackLocals.where().findAll();
    final whs = await isar.warehouseLocals.where().findAll();
    final invs = await isar.inventoryLocals.where().findAll();

    final catMap = {for (final c in cats) c.id: c.namaKategori};
    final supMap = {for (final s in sups) s.id: s.namaPemasok};
    final rackMap = {for (final r in racks) r.id: r};
    final whMap = {for (final w in whs) w.id: w};

    return prods.map((p) {
      final pInvs = invs.where((i) => i.productId == p.id).toList();
      final locs = pInvs.map((i) {
        final wh = whMap[i.warehouseId];
        final rack = rackMap[i.rackId];
        return LokasiStokItem(
          inventoryId: i.id,
          warehouseId: i.warehouseId,
          rackId: i.rackId,
          name: wh?.namaGudang ?? 'Gudang Utama',
          type: (rack?.locationType ?? 'Gudang') == 'Cabang'
              ? 'Toko / Cabang'
              : 'Gudang',
          rack: rack?.namaRak ?? 'Rak Default',
          stock: i.qtyStok,
          maxCapacity: i.maxCapacity,
        );
      }).toList();

      return ProdukItem(
        id: p.id,
        name: p.namaProduk,
        sku: p.sku,
        barcode: p.barcode ?? '',
        category: catMap[p.categoryId] ?? 'Audio & Multimedia',
        brand: p.merek,
        unit: p.satuan,
        taxLabel: 'PPN ${p.taxType.replaceFirst('Pajak ', '')} ${p.taxPercent}%',
        typeLabel: p.typeLabel,
        defaultRack: rackMap[p.defaultRackId]?.namaRak ?? 'Rak A-01',
        supplier: supMap[p.supplierId] ?? 'PT Sinar Elektronik Nusantara',
        minStock: p.minStok,
        buyPrice: 0, // Disembunyikan dari UI Role Gudang
        sellPrice: 0,
        description: p.deskripsi,
        // Prioritaskan file foto lokal jika masih ada; fallback ke `photo_url` Supabase
        photoPath: resolveDisplayImagePath(
          localPath: p.localPhotoPath,
          remoteUrl: p.photoUrl,
        ),
        isActive: p.isActive,
        locations: locs,
      );
    }).toList();
  }

  /// Menghitung ringkasan jumlah produk aktif, stok menipis, dan stok habis.
  static Future<({int total, int low, int empty})> getSummaryCounts() async {
    final active = await getProducts(deleted: false);
    int low = 0;
    int empty = 0;
    for (final p in active) {
      final t = p.totalStock;
      if (t == 0) {
        empty++;
      } else if (t <= p.minStock) {
        low++;
      }
    }
    return (total: active.length, low: low, empty: empty);
  }

  /// Mengambil riwayat mutasi Kartu Stok untuk satu produk (terbaru di atas).
  static Future<List<StokRiwayatItem>> getProductHistory(
      String productId) async {
    final isar = _isar;
    if (isar == null) return const [];

    final logs = await isar.inventoryLogLocals
        .filter()
        .productIdEqualTo(productId)
        .sortByCreatedAtDesc()
        .findAll();
    if (logs.isEmpty) return const [];

    final whs = await isar.warehouseLocals.where().findAll();
    final officers = await isar.officerProfileLocals.where().findAll();
    final whMap = {for (final w in whs) w.id: w.namaGudang};
    final offMap = {for (final o in officers) o.id: o.namaLengkap};

    return logs.map((l) {
      final sign = l.qtyPerubahan >= 0 ? '+' : '';
      return StokRiwayatItem(
        title: _labelForMutation(l.tipeMutasi),
        category: l.mutationCategory,
        deltaLabel: '$sign${l.qtyPerubahan}',
        routeInfo: '${whMap[l.warehouseId] ?? 'Gudang Utama'} • ${l.refDocNo}',
        note: l.catatan.isEmpty ? '-' : l.catatan,
        stockFlow: 'Stok: ${l.qtySebelum} → ${l.qtySaldoAkhir}',
        officer: 'Oleh: ${offMap[l.officerId] ?? 'Petugas Gudang'}',
      );
    }).toList();
  }

  /// Memetakan kode `tipe_mutasi` database menjadi label UI Bahasa Indonesia.
  static String _labelForMutation(String t) => switch (t) {
        'masuk_grn' => 'Penerimaan Barang (GRN)',
        'koreksi_grn' => 'Koreksi Penerimaan (GRN)',
        'keluar_sj' => 'Pengeluaran Barang (SJ)',
        'opname_surplus' => 'Opname (Surplus)',
        'opname_susut' => 'Opname (Susut)',
        'transfer_masuk' => 'Transfer Masuk Rak',
        'transfer_keluar' => 'Transfer Keluar Rak',
        'retur_pelanggan' => 'Retur Pelanggan',
        _ => 'Penyesuaian Stok',
      };

  /// Menyimpan produk baru atau perubahan edit ke Isar lalu mengirim langsung
  /// ke Supabase (atau masuk antrean `SyncQueueLocal` bila sedang offline).
  /// Kolom `harga_beli` & `harga_jual` sengaja tidak dikirim dari Role Gudang.
  static Future<void> saveProduct({
    required ProdukItem item,
    required bool isEdit,
    required String taxType,
    required int taxPercent,
    required List<Map<String, dynamic>> mappedLocations,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return;

    final cat = await isar.categoryLocals
            .filter()
            .namaKategoriEqualTo(item.category)
            .findFirst() ??
        await isar.categoryLocals.filter().deletedAtIsNull().findFirst();
    if (cat == null) {
      debugPrint(
        '[ProductRepository][ERROR] Kategori aktif tidak ditemukan untuk produk ${item.name}',
      );
      return;
    }

    final sup = await isar.supplierLocals
        .filter()
        .namaPemasokEqualTo(item.supplier)
        .findFirst();
    final defaultRack = await isar.rackLocals
            .filter()
            .deletedAtIsNull()
            .findFirst();

    final now = DateTime.now().toUtc();
    final existing = isEdit ? await isar.productLocals.getById(item.id) : null;
    final trimmedPhoto = item.photoPath.trim();
    final isUrlPhoto = isNetworkImagePath(trimmedPhoto);
    final hadExistingPhoto = existing != null &&
        ((existing.localPhotoPath?.trim().isNotEmpty ?? false) ||
            (existing.photoUrl?.trim().isNotEmpty ?? false));
    // Dianggap file gambar baru/diperbarui jika path lokal berubah atau belum punya `photoUrl` di server
    final isNewLocalPhoto = trimmedPhoto.isNotEmpty &&
        !isUrlPhoto &&
        (trimmedPhoto != (existing?.localPhotoPath ?? '').trim() ||
            (existing?.photoUrl?.trim().isEmpty ?? true));
    final photoAction =
        (!isEdit || !hadExistingPhoto) ? 'UPLOAD BARU' : 'UPDATE';

    final prod = (existing ?? ProductLocal())
      ..id = item.id
      ..sku = item.sku
      ..barcode = item.barcode.trim().isEmpty ? null : item.barcode.trim()
      ..namaProduk = item.name
      ..categoryId = cat.id
      ..supplierId = sup?.id ?? existing?.supplierId
      ..defaultRackId = existing?.defaultRackId ?? defaultRack?.id
      ..merek = item.brand
      ..satuan = item.unit
      ..taxType = taxType
      ..taxPercent = taxPercent
      ..typeLabel = item.typeLabel
      ..minStok = item.minStock
      ..deskripsi = item.description
      // Simpan file lokal ke Isar (`localPhotoPath`), lalu SyncEngine meng-upload
      // dari Isar ke Storage untuk mengisi `photoUrl` / `photo_url` Supabase.
      ..localPhotoPath = trimmedPhoto.isEmpty
          ? null
          : (isUrlPhoto ? existing?.localPhotoPath : trimmedPhoto)
      ..photoUrl = trimmedPhoto.isEmpty
          ? null
          : (isUrlPhoto
              ? trimmedPhoto
              : (isNewLocalPhoto ? null : existing?.photoUrl))
      ..isActive = item.isActive
      ..syncStatus = isEdit ? 'pending_update' : 'pending_create'
      ..updatedAt = now
      ..deletedAt = null;

    await isar.writeTxn(() async => isar.productLocals.put(prod));
    debugPrint(
      '[ProductRepository] Simpan produk lokal (${isEdit ? "EDIT" : "CREATE"}): '
      '${prod.namaProduk} [${prod.sku}] id=${prod.id}',
    );
    // DEBUG TERMINAL: Catat penyimpanan gambar produk di Isar (Upload Baru / Update / Hapus)
    if (trimmedPhoto.isEmpty && hadExistingPhoto) {
      debugPrint(
        '[ProductRepository][GAMBAR][HAPUS] Gambar produk dikosongkan di Isar '
        '-> sku=${prod.sku}, id=${prod.id}',
      );
    } else if (isNewLocalPhoto) {
      debugPrint(
        '[ProductRepository][GAMBAR][$photoAction] Gambar tersimpan di Isar '
        '-> sku=${prod.sku}, id=${prod.id}, localPhotoPath=${prod.localPhotoPath}',
      );
    }

    // Online -> langsung upload gambar dari Isar & kirim ke Supabase.
    // Offline -> masuk SyncQueueLocal lalu auto-upload saat internet kembali.
    // Catatan: `harga_beli` & `harga_jual` sengaja TIDAK disertakan pada payload.
    final payload = <String, dynamic>{
      'id': prod.id,
      'sku': prod.sku,
      'barcode': prod.barcode,
      'nama_produk': prod.namaProduk,
      'category_id': prod.categoryId,
      'supplier_id': prod.supplierId,
      'default_rack_id': prod.defaultRackId,
      'merek': prod.merek,
      'satuan': prod.satuan,
      'tax_type': prod.taxType,
      'tax_percent': prod.taxPercent,
      'type_label': prod.typeLabel,
      'min_stok': prod.minStok,
      'deskripsi': prod.deskripsi,
      'is_active': prod.isActive,
      'deleted_at': null,
    };

    if (trimmedPhoto.isEmpty) {
      payload['photo_url'] = null;
    } else if (isUrlPhoto) {
      payload['photo_url'] = trimmedPhoto;
    } else if (isNewLocalPhoto) {
      // Penanda agar SyncEngine mengambil gambar dari Isar & update `photo_url` otomatis
      payload['_upload_photo_from_isar'] = true;
      payload['_photo_action'] = photoAction;
    } else if (prod.photoUrl != null && prod.photoUrl!.isNotEmpty) {
      payload['photo_url'] = prod.photoUrl;
    }

    final pushed = await sync.executeOrQueue(
      entityType: 'products',
      entityId: prod.id,
      operation: isEdit ? 'update' : 'create',
      payload: payload,
    );
    debugPrint(
      '[ProductRepository] Sync produk ${prod.sku} -> ${pushed ? "DIRECT PUSH OK" : "DIANTREKAN / GAGAL"}',
    );

    // Pemetaan gudang/cabang memakai `default_rack` saat create produk baru
    if (!isEdit) {
      for (final loc in mappedLocations.where((l) => l['checked'] == true)) {
        final whName = loc['name'] as String;
        final wh = await isar.warehouseLocals
            .filter()
            .namaGudangEqualTo(whName)
            .findFirst();
        if (wh == null) continue;
        final rack = await isar.rackLocals
                .filter()
                .warehouseIdEqualTo(wh.id)
                .and()
                .deletedAtIsNull()
                .findFirst() ??
            defaultRack;
        if (rack == null) continue;

        final initStock = int.tryParse('${loc['init']}') ?? 0;
        final maxCap = int.tryParse('${loc['max']}') ?? 1000;
        final inv = InventoryLocal()
          ..id = sync.generateUuid()
          ..productId = prod.id
          ..warehouseId = wh.id
          ..rackId = rack.id
          ..qtyStok = initStock
          ..maxCapacity = maxCap
          ..syncStatus = 'pending_create'
          ..updatedAt = now;

        await isar.writeTxn(() async => isar.inventoryLocals.put(inv));
        await sync.executeOrQueue(
          entityType: 'inventory',
          entityId: inv.id,
          operation: 'create',
          payload: {
            'id': inv.id,
            'product_id': inv.productId,
            'warehouse_id': inv.warehouseId,
            'rack_id': inv.rackId,
            'qty_stok': inv.qtyStok,
            'max_capacity': inv.maxCapacity,
          },
        );
      }
    }
  }

  /// Mengubah status aktif/nonaktif produk (`is_active`) di Isar & Supabase.
  static Future<void> toggleActive(String productId, bool isActive) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return;

    final row = await isar.productLocals.getById(productId);
    if (row == null) {
      debugPrint('[ProductRepository][WARN] toggleActive: produk $productId tidak ditemukan di Isar');
      return;
    }
    row
      ..isActive = isActive
      ..syncStatus = 'pending_update'
      ..updatedAt = DateTime.now().toUtc();
    await isar.writeTxn(() async => isar.productLocals.put(row));
    debugPrint('[ProductRepository] toggleActive ${row.sku} -> isActive=$isActive');
    await sync.executeOrQueue(
      entityType: 'products',
      entityId: productId,
      operation: 'update',
      payload: {'id': productId, 'is_active': isActive},
    );
  }

  /// Memindahkan produk ke Tong Sampah (soft-delete: `deleted_at = now`, `is_active = false`).
  static Future<void> softDeleteProduct(String productId) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return;

    final row = await isar.productLocals.getById(productId);
    if (row == null) {
      debugPrint('[ProductRepository][WARN] softDeleteProduct: produk $productId tidak ditemukan');
      return;
    }
    final now = DateTime.now().toUtc();
    row
      ..deletedAt = now
      ..isActive = false
      ..syncStatus = 'pending_delete'
      ..updatedAt = now;
    await isar.writeTxn(() async => isar.productLocals.put(row));
    debugPrint('[ProductRepository] Soft-delete ${row.sku} (UTC=${now.toIso8601String()})');
    await sync.executeOrQueue(
      entityType: 'products',
      entityId: productId,
      operation: 'delete',
      payload: {'deleted_at': now.toIso8601String(), 'is_active': false},
    );
  }

  /// Memulihkan produk dari Tong Sampah (`deleted_at = null`, `is_active = true`).
  static Future<void> restoreProduct(String productId) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return;

    final row = await isar.productLocals.getById(productId);
    if (row == null) {
      debugPrint('[ProductRepository][WARN] restoreProduct: produk $productId tidak ditemukan');
      return;
    }
    row
      ..deletedAt = null
      ..isActive = true
      ..syncStatus = 'pending_update'
      ..updatedAt = DateTime.now().toUtc();
    await isar.writeTxn(() async => isar.productLocals.put(row));
    final pushed = await sync.executeOrQueue(
      entityType: 'products',
      entityId: productId,
      operation: 'update',
      payload: {
        'id': productId,
        'deleted_at': null,
        'is_active': true,
      },
    );
    debugPrint(
      '[ProductRepository] Pulihkan ${row.sku} (deleted_at=null, is_active=true) -> '
      '${pushed ? "DIRECT PUSH OK" : "DIANTREKAN / GAGAL"}',
    );
  }

  // Catatan Integritas Referensial (`ON DELETE RESTRICT`):
  // Penghapusan permanen (`hardDeleteProduct`) dinonaktifkan untuk Role Gudang
  // agar riwayat `inventory` dan `inventory_logs` produk terarsip tetap terjaga.

  /// Penyesuaian stok manual atomik & idempoten (`apply_stock_mutation` + `p_log_id`)
  static Future<void> adjustStock({
    required ProdukItem product,
    required LokasiStokItem location,
    required int before,
    required int after,
    required String note,
  }) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return;

    final whId = location.warehouseId;
    final rackId = location.rackId;
    if (whId == null || rackId == null) return;

    final delta = after - before;
    if (delta == 0) return;

    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    final logId = sync.generateUuid();
    final now = DateTime.now().toUtc();
    final refDoc = 'ADJ-${now.millisecondsSinceEpoch.toString().substring(7)}';

    // Update Isar lokal secara atomik
    await isar.writeTxn(() async {
      final inv = location.inventoryId != null
          ? await isar.inventoryLocals.getById(location.inventoryId!)
          : await isar.inventoryLocals
              .filter()
              .productIdEqualTo(product.id)
              .and()
              .warehouseIdEqualTo(whId)
              .and()
              .rackIdEqualTo(rackId)
              .findFirst();
      if (inv != null) {
        inv
          ..qtyStok = after
          ..syncStatus = 'pending_update'
          ..updatedAt = now;
        await isar.inventoryLocals.put(inv);
      }

      final log = InventoryLogLocal()
        ..id = logId
        ..productId = product.id
        ..warehouseId = whId
        ..rackId = rackId
        ..officerId = cachedOfficer?.officer.id
        ..mutationCategory = 'Penyesuaian'
        ..tipeMutasi = 'penyesuaian_manual'
        ..refDocNo = refDoc
        ..qtySebelum = before
        ..qtyPerubahan = delta
        ..qtySaldoAkhir = after
        ..catatan = note.isEmpty ? 'Penyesuaian stok manual' : note
        ..createdAt = now
        ..syncStatus = 'pending_create'
        ..updatedAt = now;
      await isar.inventoryLogLocals.put(log);
    });

    final rpcParams = {
      'p_product_id': product.id,
      'p_warehouse_id': whId,
      'p_rack_id': rackId,
      'p_officer_id': cachedOfficer?.officer.id,
      'p_mutation_category': 'Penyesuaian',
      'p_tipe_mutasi': 'penyesuaian_manual',
      'p_ref_doc_no': refDoc,
      'p_delta': delta,
      'p_catatan': note.isEmpty ? 'Penyesuaian stok manual' : note,
      'p_log_id': logId,
    };

    // Direct push RPC idempoten saat online; otomatis masuk SyncQueueLocal saat offline/gagal
    debugPrint(
      '[ProductRepository] adjustStock ${product.sku} di ${location.name}: '
      '$before -> $after (delta=$delta, logId=$logId)',
    );
    final pushed = await sync.executeOrQueue(
      entityType: 'inventory_logs',
      entityId: logId,
      operation: 'rpc_stock_mutation',
      payload: rpcParams,
    );
    if (pushed && location.inventoryId != null) {
      await isar.writeTxn(() async {
        final inv = await isar.inventoryLocals.getById(location.inventoryId!);
        if (inv != null) {
          inv.syncStatus = 'synced';
          await isar.inventoryLocals.put(inv);
        }
      });
    }
  }
}
