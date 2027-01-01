import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/product_repository.dart';
import '../../../data/sync/sync_engine.dart';

/// ============================================================================
/// PERSEDIAAN CONTROLLER - Parent Tab 2 (Isar Offline-First + Sync)
/// ============================================================================
class PersediaanController extends GetxController {
  final totalProduk = 10.obs;
  final stokMenipis = 2.obs;
  final stokHabis = 2.obs;
  final activeWarehouse = 'Gudang Utama'.obs;

  final gridMenus = const [
    (
      icon: Icons.warehouse_outlined,
      title: 'Rak & Lokasi',
      subtitle: 'Atur zona & posisi rak',
      destination: 'Halaman Manajemen Rak & Zona (Isar `racks`)',
    ),
    (
      icon: Icons.category_outlined,
      title: 'Kategori',
      subtitle: 'Kelompok jenis produk',
      destination: 'Halaman Kategori Produk (Isar `categories`)',
    ),
    (
      icon: Icons.local_shipping_outlined,
      title: 'Daftar Pemasok',
      subtitle: 'Lihat data & kontak vendor',
      destination: 'Halaman Data Pemasok (Isar `suppliers`)',
    ),
    (
      icon: Icons.storefront_outlined,
      title: 'Kelola Gudang',
      subtitle: 'Lokasi & kapasitas ruang',
      destination: 'Halaman Master Gudang (Isar `warehouses`)',
    ),
  ];

  /// Inisialisasi controller: muat ringkasan persediaan dan pantau pembaruan sync.
  @override
  void onInit() {
    super.onInit();
    loadSummaryFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadSummaryFromIsar());
    }
  }

  /// Menghitung ulang total produk, stok menipis, stok habis, dan gudang aktif dari Isar.
  Future<void> loadSummaryFromIsar() async {
    final cached = await AuthRepository.loadCachedOfficer();
    if (cached != null) {
      activeWarehouse.value = cached.warehouseName;
    }
    if (!ProductRepository.hasLocalData) return;
    final counts = await ProductRepository.getSummaryCounts();
    debugPrint(
      '[PersediaanController] loadSummaryFromIsar -> total=${counts.total}, '
      'menipis=${counts.low}, habis=${counts.empty}',
    );
    if (counts.total > 0 || counts.empty > 0) {
      totalProduk.value = counts.total;
      stokMenipis.value = counts.low;
      stokHabis.value = counts.empty;
    }
  }

  /// Menyinkronkan data dari Supabase (bila online) lalu memperbarui KPI Persediaan.
  Future<void> refreshSummary() async {
    debugPrint('[PersediaanController][BUTTON] Pull-to-refresh Ringkasan Persediaan');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    } else {
      await Future.delayed(const Duration(milliseconds: 450));
    }
    await loadSummaryFromIsar();
  }

  /// Menampilkan pratinjau navigasi sementara untuk menu yang belum aktif.
  void openMenuPreview(String title, String destination) {
    debugPrint('[PersediaanController][BUTTON] Preview menu "$title" -> $destination');
    Get.snackbar(
      title,
      'Demo UI: Menuju $destination',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }
}
