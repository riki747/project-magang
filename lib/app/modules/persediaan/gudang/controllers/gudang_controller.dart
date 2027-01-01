import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/master_repository.dart';
import '../../../../data/sync/sync_engine.dart';

class GudangItem {
  final String id;
  final String code;
  final String name;
  final String branchLocation;
  final String address;
  final int rackCount;
  final int skuCount;
  final int maxSkuCapacity;
  final bool isActive;

  const GudangItem({
    required this.id,
    required this.code,
    required this.name,
    required this.branchLocation,
    required this.address,
    required this.rackCount,
    required this.skuCount,
    required this.maxSkuCapacity,
    this.isActive = true,
  });

  double get capacityRatio =>
      maxSkuCapacity > 0 ? (skuCount / maxSkuCapacity).clamp(0.0, 1.0) : 0.0;

  int get capacityPercent => (capacityRatio * 100).round();
}

/// ============================================================================
/// GUDANG CONTROLLER - Read-Only Role Gudang (Isar Offline-First + Sync)
/// ============================================================================
class GudangController extends GetxController {
  final searchQuery = ''.obs;
  final statusFilter = 'Semua'.obs;

  final warehouses = <GudangItem>[
    const GudangItem(
      id: '11111111-1111-4111-8111-000000000001',
      code: 'GDG-001',
      name: 'Gudang Utama',
      branchLocation: 'Kantor Pusat',
      address: 'Jl. Raya Industri No. 45',
      rackCount: 4,
      skuCount: 10,
      maxSkuCapacity: 167,
      isActive: true,
    ),
    const GudangItem(
      id: '11111111-1111-4111-8111-000000000002',
      code: 'GDG-002',
      name: 'Cabang Selatan',
      branchLocation: 'Cabang Selatan',
      address: 'Jl. Ahmad Yani No. 12',
      rackCount: 2,
      skuCount: 3,
      maxSkuCapacity: 129,
      isActive: true,
    ),
    const GudangItem(
      id: '11111111-1111-4111-8111-000000000003',
      code: 'GDG-003',
      name: 'Gudang Cadangan Timur',
      branchLocation: 'Kantor Pusat',
      address: 'Jl. Lingkar Timur No. 3',
      rackCount: 0,
      skuCount: 0,
      maxSkuCapacity: 100,
      isActive: false,
    ),
  ].obs;

  /// Inisialisasi controller: muat daftar gudang dari Isar dan pantau sync.
  @override
  void onInit() {
    super.onInit();
    loadFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadFromIsar());
    }
  }

  /// Memuat ulang seluruh master gudang (Read-Only) beserta jumlah rak & SKU.
  Future<void> loadFromIsar() async {
    final rows = await MasterRepository.getWarehouses();
    debugPrint('[GudangController] loadFromIsar -> count=${rows.length}');
    if (rows.isEmpty) return;

    final loaded = <GudangItem>[];
    for (final w in rows) {
      final racks = await MasterRepository.countRacksInWarehouse(w.id);
      final skus = await MasterRepository.countActiveSkuInWarehouse(w.id);
      loaded.add(GudangItem(
        id: w.id,
        code: w.kodeGudang,
        name: w.namaGudang,
        branchLocation: w.lokasiCabang,
        address: w.alamat ?? '-',
        rackCount: racks,
        skuCount: skus,
        maxSkuCapacity: w.maxSkuCapacity,
        isActive: w.isActive,
      ));
    }
    warehouses.assignAll(loaded);
  }

  /// Menyinkronkan data gudang dengan Supabase lalu memuat ulang dari Isar.
  Future<void> refreshWarehouses() async {
    debugPrint('[GudangController][BUTTON] Refresh daftar gudang (sync + pull)');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    }
    await loadFromIsar();
  }

  List<GudangItem> get filteredWarehouses {
    final q = searchQuery.value.toLowerCase();
    final filter = statusFilter.value;
    return warehouses.where((g) {
      final matchQ = q.isEmpty ||
          g.name.toLowerCase().contains(q) ||
          g.code.toLowerCase().contains(q);
      final matchS = switch (filter) {
        'Aktif' => g.isActive,
        'Nonaktif' => !g.isActive,
        _ => true,
      };
      return matchQ && matchS;
    }).toList();
  }
}
