import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/master_repository.dart';
import '../../../../data/repositories/product_repository.dart';
import '../../../../data/sync/sync_engine.dart';
import '../../../../routes/app_pages.dart';

class SupplierProductPreview {
  final String name;
  final String sku;
  final String stockBadge;
  final String level; // 'ok' | 'low' | 'empty'

  const SupplierProductPreview({
    required this.name,
    required this.sku,
    required this.stockBadge,
    required this.level,
  });
}

class SupplierGrnPreview {
  final String code;
  final String info;
  final String qtyDelta;

  const SupplierGrnPreview({
    required this.code,
    required this.info,
    required this.qtyDelta,
  });
}

class PemasokItem {
  final String id;
  final String code;
  final String name;
  final String category;
  final String regionAddress;
  final String leadTime;
  final int skuCount;
  final String lastGrnLabel;
  final bool isActive;
  final List<SupplierProductPreview> suppliedProducts;
  final List<SupplierGrnPreview> recentGrns;

  const PemasokItem({
    required this.id,
    required this.code,
    required this.name,
    required this.category,
    required this.regionAddress,
    required this.leadTime,
    required this.skuCount,
    required this.lastGrnLabel,
    required this.isActive,
    required this.suppliedProducts,
    required this.recentGrns,
  });
}

/// ============================================================================
/// PEMASOK CONTROLLER - Read-Only Role Gudang (Isar Offline-First + Sync)
/// ============================================================================
class PemasokController extends GetxController {
  final searchQuery = ''.obs;
  final statusFilter = 'Semua'.obs;

  final suppliers = <PemasokItem>[
    const PemasokItem(
      id: '44444444-4444-4444-8444-000000000001',
      code: 'SUP-001',
      name: 'PT Sinar Elektronik Nusantara',
      category: 'Audio & Multimedia',
      regionAddress: 'Kawasan Industri Blok C-12, Kec. Utara',
      leadTime: '1-2 Hari',
      skuCount: 3,
      lastGrnLabel: 'GRN terakhir: 20 Okt 2026',
      isActive: true,
      suppliedProducts: [
        SupplierProductPreview(
            name: 'Speaker Bluetooth Mini',
            sku: 'ELK-SPK-01',
            stockBadge: 'Stok 60 Unit',
            level: 'ok'),
        SupplierProductPreview(
            name: 'Adaptor Charger 65W',
            sku: 'ELK-CHG-04',
            stockBadge: 'Habis (0)',
            level: 'empty'),
        SupplierProductPreview(
            name: 'Powerbank 10000mAh',
            sku: 'ELK-PWB-07',
            stockBadge: 'Stok 8 Unit',
            level: 'low'),
      ],
      recentGrns: [
        SupplierGrnPreview(
            code: 'RCV2610-0002',
            info: '20 Okt 2026 • Diterima',
            qtyDelta: '+20 Unit'),
      ],
    ),
    const PemasokItem(
      id: '44444444-4444-4444-8444-000000000002',
      code: 'SUP-002',
      name: 'CV Tech Mandiri',
      category: 'Periferal & Komputer',
      regionAddress: 'Jl. Teknologi Timur No. 28, Kec. Barat',
      leadTime: '2-3 Hari',
      skuCount: 2,
      lastGrnLabel: 'GRN terakhir: 15 Okt 2026',
      isActive: true,
      suppliedProducts: [
        SupplierProductPreview(
            name: 'Keyboard Mekanikal',
            sku: 'ELK-KBD-02',
            stockBadge: 'Stok 36 Unit',
            level: 'ok'),
        SupplierProductPreview(
            name: 'Mouse Wireless',
            sku: 'ELK-MSE-03',
            stockBadge: 'Stok 4 Pcs',
            level: 'low'),
      ],
      recentGrns: [],
    ),
    const PemasokItem(
      id: '44444444-4444-4444-8444-000000000003',
      code: 'SUP-003',
      name: 'UD Prima Komponen',
      category: 'Kabel & Konektor',
      regionAddress: 'Komplek Pergudangan Niaga Kav. 5',
      leadTime: '1-3 Hari',
      skuCount: 2,
      lastGrnLabel: 'GRN terakhir: 10 Okt 2026',
      isActive: true,
      suppliedProducts: [
        SupplierProductPreview(
            name: 'Kabel HDMI 2m',
            sku: 'ELK-HDM-05',
            stockBadge: 'Stok 32 Pcs',
            level: 'ok'),
        SupplierProductPreview(
            name: 'Kabel LAN Cat6',
            sku: 'ELK-LAN-08',
            stockBadge: 'Habis (0)',
            level: 'empty'),
      ],
      recentGrns: [],
    ),
    const PemasokItem(
      id: '44444444-4444-4444-8444-000000000004',
      code: 'SUP-004',
      name: 'PT Daya Listrik Utama',
      category: 'Kelistrikan & Lampu',
      regionAddress: 'Jl. Merdeka Selatan No. 88',
      leadTime: '2-4 Hari',
      skuCount: 3,
      lastGrnLabel: 'Belum ada GRN bulan ini',
      isActive: false,
      suppliedProducts: [
        SupplierProductPreview(
            name: 'Lampu LED 12W',
            sku: 'ELK-LMP-06',
            stockBadge: 'Stok 80 Box',
            level: 'ok'),
        SupplierProductPreview(
            name: 'Baterai Alkaline AA',
            sku: 'ELK-BAT-09',
            stockBadge: 'Stok 140 Pack',
            level: 'ok'),
      ],
      recentGrns: [],
    ),
  ].obs;

  /// Inisialisasi controller: muat daftar pemasok dari Isar dan pantau sync.
  @override
  void onInit() {
    super.onInit();
    loadFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadFromIsar());
    }
  }

  /// Memuat ulang daftar pemasok (Read-Only) beserta preview SKU yang dipasok.
  Future<void> loadFromIsar() async {
    final rows = await MasterRepository.getSuppliers();
    debugPrint('[PemasokController] loadFromIsar -> count=${rows.length}');
    if (rows.isEmpty) return;
    final prods = await ProductRepository.getProducts(deleted: false);

    suppliers.assignAll(rows.map((s) {
      final matching = prods.where((p) => p.supplier == s.namaPemasok).toList();
      final previews = matching.map((p) {
        final t = p.totalStock;
        final level = t == 0 ? 'empty' : (t <= p.minStock ? 'low' : 'ok');
        final badge = t == 0 ? 'Habis (0)' : 'Stok $t ${p.unit}';
        return SupplierProductPreview(
          name: p.name,
          sku: p.sku,
          stockBadge: badge,
          level: level,
        );
      }).toList();

      return PemasokItem(
        id: s.id,
        code: s.kodePemasok,
        name: s.namaPemasok,
        category: s.kategoriUtama,
        regionAddress: s.alamatWilayah,
        leadTime: s.leadTime,
        skuCount: matching.length,
        lastGrnLabel: 'Data tersinkron lokal (Isar)',
        isActive: s.isActive,
        suppliedProducts: previews,
        recentGrns: const [],
      );
    }));
  }

  int get activeCount => suppliers.where((s) => s.isActive).length;
  int get inactiveCount => suppliers.where((s) => !s.isActive).length;

  List<PemasokItem> get filteredSuppliers {
    final q = searchQuery.value.toLowerCase();
    final filter = statusFilter.value;
    return suppliers.where((s) {
      final matchQ = q.isEmpty ||
          s.name.toLowerCase().contains(q) ||
          s.code.toLowerCase().contains(q) ||
          s.regionAddress.toLowerCase().contains(q) ||
          s.category.toLowerCase().contains(q);
      final matchS = switch (filter) {
        'Aktif' => s.isActive,
        'Nonaktif' => !s.isActive,
        _ => true,
      };
      return matchQ && matchS;
    }).toList();
  }

  /// Menyinkronkan data pemasok dengan Supabase lalu memuat ulang dari Isar.
  Future<void> refreshSuppliers() async {
    debugPrint('[PemasokController][BUTTON] Refresh daftar pemasok (sync + pull)');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    }
    await loadFromIsar();
  }

  /// Mengarahkan petugas ke tab Siklus Pembelian untuk membuat PR restock.
  void requestRestockPr(PemasokItem supplier) {
    debugPrint('[PemasokController][BUTTON] Ajukan Restock (PR) untuk: ${supplier.name}');
    Get.offAllNamed(Routes.AKTIVITAS, arguments: {'cycleTab': 1});
    Get.snackbar(
      'Pengajuan Restock (PR)',
      'Membuat PR baru untuk ${supplier.name} di Siklus Pembelian.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }
}
