import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/product_repository.dart';
import '../../../data/repositories/purchase_cycle_repository.dart';
import '../../../data/repositories/sales_cycle_repository.dart';
import '../../../data/sync/sync_engine.dart';
import '../../../routes/app_pages.dart';
import '../../notifikasi/controllers/notifikasi_controller.dart';
import '../../persediaan/stok_produk/controllers/stok_produk_controller.dart';
import '../tugas_wms/controllers/tugas_wms_controller.dart';

/// ============================================================================
/// MODEL ITEM PERINGATAN STOK RENDAH BERANDA (Sinkron `ProductLocal` & `InventoryLocal`)
/// ============================================================================
class LowStockItem {
  final String productId;
  final String name;
  final String sku;
  final String location;
  final String statusLabel;
  final bool isOutOfStock;

  const LowStockItem({
    required this.productId,
    required this.name,
    required this.sku,
    required this.location,
    required this.statusLabel,
    required this.isOutOfStock,
  });
}

/// ============================================================================
/// HOME CONTROLLER - Parent Tab 0 Beranda (StockMaster WMS)
/// ============================================================================
/// Membaca seluruh KPI & ringkasan operasional Beranda secara live dari Isar:
/// - `ProductLocal` & `InventoryLocal` -> Total SKU aktif & Peringatan Stok Rendah
/// - `SalesInvoiceLocal`               -> Antrean faktur menunggu packing
/// - `PurchaseRequestLocal`            -> PR aktif menunggu proses / GRN
/// - `WmsTaskLocal`                    -> Ringkasan & spotlight Tugas WMS
/// - `NotificationLocal`               -> Badge lonceng via [NotifikasiController]
/// ============================================================================
class HomeController extends GetxController {
  final isOnline = true.obs;
  final lastSyncTime = '09:35 WIB'.obs;
  final activeWarehouseName = 'Gudang Utama'.obs;

  // Ringkasan operasional live di Beranda
  final totalActiveProducts = 10.obs;
  final pendingPackingInvoicesCount = 2.obs;
  final activePrCount = 2.obs;
  final lowStockTotalCount = 4.obs;

  // Fallback demo peringatan stok rendah (otomatis terganti data live Isar)
  final lowStockItems = <LowStockItem>[
    const LowStockItem(
      productId: '66666666-6666-4666-8666-000000000004',
      name: 'Adaptor Charger 65W',
      sku: 'ELK-CHG-04',
      location: 'Rak A-02',
      statusLabel: 'Habis',
      isOutOfStock: true,
    ),
    const LowStockItem(
      productId: '66666666-6666-4666-8666-000000000003',
      name: 'Mouse Wireless',
      sku: 'ELK-MSE-03',
      location: 'Rak A-01',
      statusLabel: 'Kritis (4)',
      isOutOfStock: false,
    ),
    const LowStockItem(
      productId: '66666666-6666-4666-8666-000000000008',
      name: 'Kabel LAN Cat6',
      sku: 'ELK-LAN-08',
      location: 'Rak C-01',
      statusLabel: 'Habis',
      isOutOfStock: true,
    ),
    const LowStockItem(
      productId: '66666666-6666-4666-8666-000000000007',
      name: 'Powerbank 10000mAh',
      sku: 'ELK-PWB-07',
      location: 'Rak A-02',
      statusLabel: 'Kritis (8)',
      isOutOfStock: false,
    ),
  ].obs;

  @override
  void onInit() {
    super.onInit();
    // Pastikan controller notifikasi aktif sejak Beranda dibuka
    NotifikasiController.to;

    if (Get.isRegistered<SyncEngine>()) {
      final sync = SyncEngine.to;
      isOnline.value = sync.isOnline.value;
      _updateClock(sync.lastSyncAt.value);
      ever<bool>(sync.isOnline, (v) => isOnline.value = v);
      ever<DateTime?>(sync.lastSyncAt, _updateClock);
      ever<int>(sync.dataVersion, (_) => loadHomeFromIsar());
    }
    loadHomeFromIsar();
  }

  void _updateClock(DateTime? d) {
    if (d == null) return;
    final l = d.toLocal();
    lastSyncTime.value =
        '${l.hour.toString().padLeft(2, '0')}:${l.minute.toString().padLeft(2, '0')} WIB';
  }

  /// Memuat seluruh KPI Beranda & peringatan stok rendah langsung dari Isar.
  Future<void> loadHomeFromIsar() async {
    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    if (cachedOfficer != null && cachedOfficer.warehouseName.isNotEmpty) {
      activeWarehouseName.value = cachedOfficer.warehouseName;
    }

    if (ProductRepository.hasLocalData) {
      final activeProducts = await ProductRepository.getProducts(deleted: false);
      totalActiveProducts.value = activeProducts.length;

      final alerts = activeProducts
          .where((p) => p.totalStock <= p.minStock)
          .toList()
        ..sort((a, b) => a.totalStock.compareTo(b.totalStock));
      lowStockTotalCount.value = alerts.length;
      lowStockItems.assignAll(
        alerts.take(5).map((p) {
          final total = p.totalStock;
          return LowStockItem(
            productId: p.id,
            name: p.name,
            sku: p.sku,
            location: p.locations.isNotEmpty
                ? p.locations.first.rack
                : p.defaultRack,
            statusLabel: total == 0 ? 'Habis' : 'Kritis ($total)',
            isOutOfStock: total == 0,
          );
        }),
      );
    }

    if (SalesCycleRepository.hasLocalData) {
      final sales = await SalesCycleRepository.loadLists();
      pendingPackingInvoicesCount.value = sales.invoices.length;
    }

    if (PurchaseCycleRepository.hasLocalData) {
      final purchases = await PurchaseCycleRepository.loadLists();
      activePrCount.value = purchases.prs.length;
    }

    if (Get.isRegistered<TugasWmsController>()) {
      await Get.find<TugasWmsController>().loadFromIsar();
    }
    await NotifikasiController.to.loadFromIsar();

    debugPrint(
      '[HomeController] loadHomeFromIsar -> '
      'sku=${totalActiveProducts.value}, lowStock=${lowStockTotalCount.value}, '
      'packing=${pendingPackingInvoicesCount.value}, pr=${activePrCount.value}, '
      'notifUnread=${NotifikasiController.to.unreadCount}',
    );
  }

  /// Membuka Detail Produk langsung dari kartu Peringatan Stok Rendah.
  Future<void> openLowStockProductDetail(LowStockItem item) async {
    final opened = await StokProdukController.openDetailSafely(
      productId: item.productId,
      sku: item.sku,
    );
    if (!opened) {
      Get.toNamed(Routes.STOK_PRODUK);
    }
  }

  /// 1) Card "Katalog & Stok" -> membuka StokProdukView
  void goToKatalogStok() => Get.toNamed(Routes.STOK_PRODUK);

  /// 2) Card "Terima Barang" -> membuka tab Aktivitas Siklus Pembelian (PR & GRN)
  void goToTerimaBarang() =>
      Get.offAllNamed(Routes.AKTIVITAS, arguments: {'cycleTab': 1});

  /// 3) Card "Mutasi & Opname" -> membuka StokOpnameView
  void goToMutasiOpname() => Get.toNamed(Routes.STOK_OPNAME);

  /// 4) Pill "Semua Tugas" -> membuka daftar Tugas WMS
  void goToTugasWms() => Get.toNamed(Routes.TUGAS_WMS);

  /// 5) Tombol "Mulai Hitung / Lihat" -> membuka DetailTugasWmsView
  void openSpotlightTaskDetail(WmsTaskRecord task) =>
      Get.find<TugasWmsController>().openTaskDetail(task);

  /// 6) Banner "Scan Barcode Cepat (Ad-Hoc)" -> buka live camera mobile_scanner
  void openQuickBarcodeScanner() => Get.toNamed(
        Routes.SCAN_BARCODE,
        arguments: {
          'mode': 'adhoc',
          'title': 'Scan Barcode Cepat',
        },
      );

  /// Pull-to-refresh Beranda: sinkronkan dengan Supabase lalu muat ulang Isar.
  Future<void> refreshHome() async {
    if (Get.isRegistered<SyncEngine>() &&
        AuthRepository.isSupabaseConfigured &&
        SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    } else {
      await Future.delayed(const Duration(milliseconds: 300));
      _updateClock(DateTime.now());
    }
    await loadHomeFromIsar();
  }

  /// Sinkronisasi manual dari baris "Sinkronisasi Terakhir" di Beranda.
  Future<void> syncNow() async {
    if (Get.isRegistered<SyncEngine>() && AuthRepository.isSupabaseConfigured) {
      final ok = await SyncEngine.to.syncAndPull();
      await loadHomeFromIsar();
      Get.snackbar(
        ok ? 'Sinkronisasi Selesai' : 'Sinkronisasi Tertunda',
        ok
            ? 'Seluruh data Beranda telah disinkronkan dengan Supabase.'
            : 'Sebagian data masih tersimpan lokal (mode offline).',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    _updateClock(DateTime.now());
    Get.snackbar(
      'Sinkronisasi Demo',
      'Data stok lokal (Isar) disinkronkan dengan server (Supabase).',
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }
}
