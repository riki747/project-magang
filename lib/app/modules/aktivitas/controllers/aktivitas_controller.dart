import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repositories/sales_cycle_repository.dart';
import '../../../data/sync/sync_engine.dart';

/// ============================================================================
/// AKTIVITAS CONTROLLER - Parent Tab 1 (StockMaster WMS)
/// ============================================================================
/// Mengelola state UI halaman Aktivitas Gudang:
/// - Tab utama [mainCycleTab]:
///   0 -> Siklus Penjualan (Faktur Menunggu Packing, Daftar Pengepakan, Surat Jalan)
///   1 -> Siklus Pembelian (dikelola oleh [SiklusPembelianController])
///
/// Terintegrasi Offline-First (Isar <-> Supabase):
/// - Penjualan : `invoices`, `invoice_items`, `packings`, `packing_items`,
///   `delivery_orders`, `proof_of_deliveries`
/// ============================================================================
class AktivitasController extends GetxController {
  final mainCycleTab = 0.obs; // 0 = Siklus Penjualan, 1 = Siklus Pembelian

  final salesSearch = ''.obs;
  final salesStatusFilter = 'Semua Status'.obs;

  // Checkbox seleksi faktur menunggu packing
  final selectedInvoices = <String>{}.obs;

  // Status operasional khusus Role Gudang (tanpa status 'Dibatalkan' karena
  // pembatalan pesanan merupakan wewenang Kasir/Sales/Admin, bukan Gudang).
  static const statusFilterOptions = [
    'Semua Status',
    'Menunggu',
    'Sudah Dipacking',
    'Dalam Pengiriman',
    'Dikonfirmasi',
  ];

  // Fallback demo Faktur Menunggu Packing (otomatis terganti data Isar di perangkat)
  final pendingPackingInvoices = <SalesInvoiceSummary>[
    (
      code: 'POS2610-0010',
      customer: 'Pelanggan Toko',
      date: '13 Okt 2026',
      note: 'Faktur walk-in harus dipacking terpisah.',
      isWalkIn: true,
    ),
    (
      code: 'INV2610-0005',
      customer: 'Toko Elektronik Sentosa',
      date: '18 Okt 2026',
      note: '',
      isWalkIn: false,
    ),
  ].obs;

  // Fallback demo Daftar Pengepakan (otomatis terganti data Isar di perangkat)
  final packingList = <SalesPackingSummary>[
    (
      code: 'PK2610-0006',
      invoice: 'INV2607-0009',
      officer: 'Mas Faiz',
      koli: '1 Koli',
      date: '06 Okt 2026',
      status: 'Sudah Dipacking',
      isCancelled: false,
    ),
    (
      code: 'PK2610-0001',
      invoice: 'INV2610-0001',
      officer: 'Azmi',
      koli: '2 Koli',
      date: '05 Okt 2026',
      status: 'Menunggu',
      isCancelled: false,
    ),
  ].obs;

  // Fallback demo Surat Jalan Penjualan (otomatis terganti data Isar di perangkat)
  final salesDeliveries = <SalesDeliverySummary>[
    (
      code: 'SJ2610-0005',
      invoice: 'INV2610-0005',
      date: '18 Okt 2026',
      courier: 'GoSend (Instant)',
      receiver: 'Penerima: Toko Elektronik Sentosa',
      status: 'Dikonfirmasi',
      isConfirmed: true,
    ),
    (
      code: 'SJ2610-0002',
      invoice: 'INV2610-0003',
      date: '12 Okt 2026',
      courier: 'Kurir Internal',
      receiver: 'Penerima: Toko Sentosa',
      status: 'Dalam Pengiriman',
      isConfirmed: false,
    ),
  ].obs;

  @override
  void onInit() {
    super.onInit();
    // Jika dibuka dari menu "Terima Barang", langsung arahkan ke tab Siklus Pembelian
    if (Get.arguments is Map && Get.arguments['cycleTab'] is int) {
      mainCycleTab.value = Get.arguments['cycleTab'] as int;
    }
    loadSalesFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadSalesFromIsar());
    }
  }

  /// Memuat data Faktur, Packing, dan Surat Jalan dari Isar lokal.
  Future<void> loadSalesFromIsar() async {
    if (!SalesCycleRepository.hasLocalData) return;
    final bundle = await SalesCycleRepository.loadLists();
    debugPrint(
      '[AktivitasController] loadSalesFromIsar -> '
      'invoices=${bundle.invoices.length}, packings=${bundle.packings.length}, '
      'deliveries=${bundle.deliveries.length}',
    );
    pendingPackingInvoices.assignAll(bundle.invoices);
    packingList.assignAll(bundle.packings);
    salesDeliveries.assignAll(bundle.deliveries);
  }

  void toggleInvoiceSelect(String code) {
    if (selectedInvoices.contains(code)) {
      selectedInvoices.remove(code);
    } else {
      selectedInvoices.add(code);
    }
  }

  /// Pull-to-refresh Siklus Penjualan: sync & pull tabel penjualan dari Supabase.
  Future<void> refreshSalesCycle() async {
    debugPrint('[AktivitasController][BUTTON] Pull-to-refresh Siklus Penjualan');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    } else {
      await Future.delayed(const Duration(milliseconds: 300));
    }
    await loadSalesFromIsar();
    selectedInvoices.refresh();
  }

  void openDetailPreview(String title, String destination) {
    Get.snackbar(
      title,
      'Demo UI: Menuju $destination',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }
}
