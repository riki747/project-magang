import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/persediaan_ops_repository.dart';
import '../../../../data/sync/sync_engine.dart';

/// ============================================================================
/// MODEL DATA LAPORAN & KARTU STOK (Terhubung dengan Isar & Supabase)
/// ============================================================================
class AgingBucket {
  final String qtyLabel;
  final String statusLabel; // Metrik operasional tanpa nominal Rupiah
  const AgingBucket({this.qtyLabel = '-', this.statusLabel = 'Kosong'});
}

class UmurPersediaanItem {
  final String? productId;
  final String name;
  final String sku;
  final String category;
  final String location;
  final String rack;
  final String unit;
  final int currentStock;
  final String totalQtyLabel;
  final String totalValueLabel;
  final String lastUpdate;
  final AgingBucket age0to30;
  final AgingBucket age31to60;
  final AgingBucket age61to90;
  final AgingBucket ageOver90;

  const UmurPersediaanItem({
    this.productId,
    required this.name,
    required this.sku,
    required this.category,
    required this.location,
    required this.rack,
    required this.unit,
    required this.currentStock,
    required this.totalQtyLabel,
    required this.totalValueLabel,
    required this.lastUpdate,
    required this.age0to30,
    this.age31to60 = const AgingBucket(),
    this.age61to90 = const AgingBucket(),
    this.ageOver90 = const AgingBucket(),
  });
}

class PergerakanItem {
  final String? productId;
  final String name;
  final String sku;
  final String category;
  final String rack;
  final String unit;
  final int startBalance;
  final int endBalance;
  final int inBuy;
  final int inReturnSell;
  final int inTransfer;
  final int inAdjust;
  final int outReturnBuy;
  final int outSell;
  final int outTransfer;
  final int outAdjust;
  final String lastMutation;

  const PergerakanItem({
    this.productId,
    required this.name,
    required this.sku,
    required this.category,
    required this.rack,
    required this.unit,
    required this.startBalance,
    required this.endBalance,
    this.inBuy = 0,
    this.inReturnSell = 0,
    this.inTransfer = 0,
    this.inAdjust = 0,
    this.outReturnBuy = 0,
    this.outSell = 0,
    this.outTransfer = 0,
    this.outAdjust = 0,
    required this.lastMutation,
  });

  int get totalIn => inBuy + inReturnSell + inTransfer + inAdjust;
  int get totalOut => outReturnBuy + outSell + outTransfer + outAdjust;
}

class KartuStokEntry {
  final String dateTime;
  final String docNumber;
  final String mutationType; // GRN | DO | Retur | Opname
  final int delta; // positif = masuk, negatif = keluar
  final int runningBalance;
  final String officer;

  const KartuStokEntry({
    required this.dateTime,
    required this.docNumber,
    required this.mutationType,
    required this.delta,
    required this.runningBalance,
    required this.officer,
  });
}

class KartuStokDetailData {
  final String name;
  final String sku;
  final String category;
  final String rack;
  final String unit;
  final int startBalance;
  final int totalIn;
  final int totalOut;
  final int endBalance;
  final List<KartuStokEntry> entries;

  const KartuStokDetailData({
    required this.name,
    required this.sku,
    required this.category,
    required this.rack,
    required this.unit,
    required this.startBalance,
    required this.totalIn,
    required this.totalOut,
    required this.endBalance,
    required this.entries,
  });
}

/// ============================================================================
/// LAPORAN STOK CONTROLLER - Sub-Modul Persediaan (StockMaster WMS)
/// ============================================================================
/// Mengelola 2 tab laporan gudang:
///   0 -> [Umur Persediaan]   (masa simpan 0-30, 31-60, 61-90, >90 hari mengendap)
///   1 -> [Pergerakan Barang] (saldo awal, masuk/keluar per tipe, saldo akhir)
///
/// Serta membuka **Detail Kartu Stok (Buku Mutasi Kronologis)** via bottom sheet
/// saat tombol "Lihat Kartu Stok >" ditekan.
///
/// Rencana Integrasi Database (Offline-First):
/// - Offline (Flutter Isar) : `Product`, `StockMovement`, `StockBatch`
/// - Online (Supabase)      : `stock_movements`, view `inventory_aging_summary`
/// ============================================================================
class LaporanStokController extends GetxController {
  final activeTab = 0.obs; // 0 = Umur Persediaan, 1 = Pergerakan Barang
  final agingSearch = ''.obs;
  final agingLocation = 'Semua Lokasi'.obs;
  final agingCategory = 'Semua Kategori'.obs;

  final moveSearch = ''.obs;
  final movePeriod = 'Bulan Ini'.obs;

  static const locationOptions = [
    'Semua Lokasi',
    'Gudang Utama',
    'Cabang Selatan',
  ];
  static const categoryOptions = [
    'Semua Kategori',
    'Audio & Multimedia',
    'Periferal & Komputer',
    'Kabel & Konektor',
    'Kelistrikan & Lampu',
    'Aksesoris Gadget',
  ];
  static const periodOptions = [
    'Bulan Ini',
    '7 Hari Terakhir',
    'Hari Ini',
  ];

  @override
  void onInit() {
    super.onInit();
    loadFromIsar();
    ever<String>(movePeriod, (_) => loadMovementFromIsar());
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadFromIsar());
    }
  }

  /// Memuat data Umur Persediaan & Pergerakan Barang dari Isar.
  Future<void> loadFromIsar() async {
    if (!PersediaanOpsRepository.hasLocalData) return;
    final aging = await PersediaanOpsRepository.getAgingReport();
    final moves = await PersediaanOpsRepository.getMovementReport(
      period: movePeriod.value,
    );
    debugPrint(
      '[LaporanStokController] loadFromIsar -> aging=${aging.length}, movement=${moves.length}',
    );
    if (aging.isNotEmpty) agingItems.assignAll(aging);
    if (moves.isNotEmpty) movementItems.assignAll(moves);
  }

  Future<void> loadMovementFromIsar() async {
    if (!PersediaanOpsRepository.hasLocalData) return;
    final moves = await PersediaanOpsRepository.getMovementReport(
      period: movePeriod.value,
    );
    if (moves.isNotEmpty) movementItems.assignAll(moves);
  }

  /// Pull-to-refresh: sinkronkan `stock_batches` & `inventory_logs` lalu reload.
  Future<void> refreshReports() async {
    debugPrint('[LaporanStokController][BUTTON] Refresh Laporan & Kartu Stok');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    }
    await loadFromIsar();
  }

  // Ringkasan KPI dinamis untuk Tab 0 (Umur Persediaan)
  int get agingTotalSku => agingItems.length;
  int get agingTotalQty =>
      agingItems.fold(0, (s, e) => s + e.currentStock);
  int get agingStagnantSkuCount => agingItems
      .where((e) => e.ageOver90.statusLabel != 'Kosong')
      .length;

  // Ringkasan KPI dinamis untuk Tab 1 (Pergerakan Barang)
  int get movementTotalSku => movementItems.length;
  int get movementTotalStart =>
      movementItems.fold(0, (s, e) => s + e.startBalance);
  int get movementTotalEnd =>
      movementItems.fold(0, (s, e) => s + e.endBalance);

  // Fallback demo UI (otomatis terganti data Isar saat berjalan di perangkat)
  final agingItems = <UmurPersediaanItem>[
    UmurPersediaanItem(
      name: 'Speaker Bluetooth Mini',
      sku: 'ELK-SPK-01',
      category: 'Audio & Multimedia',
      location: 'Gudang Utama',
      rack: 'Rak A-02',
      unit: 'Unit',
      currentStock: 45,
      totalQtyLabel: '45 Unit',
      totalValueLabel: 'Aktif (0-30 hr)',
      lastUpdate: '19 Okt 2026',
      age0to30: AgingBucket(qtyLabel: '45 Unit', statusLabel: 'Lancar'),
    ),
    UmurPersediaanItem(
      name: 'Lampu LED 12W',
      sku: 'ELK-LMP-06',
      category: 'Kelistrikan & Lampu',
      location: 'Gudang Utama',
      rack: 'Rak B-01',
      unit: 'Box',
      currentStock: 60,
      totalQtyLabel: '60 Box',
      totalValueLabel: 'Ada stok >90 hr',
      lastUpdate: '14 Okt 2026',
      age0to30: AgingBucket(qtyLabel: '40 Box', statusLabel: 'Lancar'),
      age31to60: AgingBucket(qtyLabel: '12 Box', statusLabel: 'Sedang'),
      ageOver90: AgingBucket(qtyLabel: '8 Box', statusLabel: 'Mengendap'),
    ),
    UmurPersediaanItem(
      name: 'Kabel HDMI 2m',
      sku: 'ELK-HDM-05',
      category: 'Kabel & Konektor',
      location: 'Cabang Selatan',
      rack: 'Rak C-01',
      unit: 'Pcs',
      currentStock: 32,
      totalQtyLabel: '32 Pcs',
      totalValueLabel: 'Perlu rotasi',
      lastUpdate: '12 Okt 2026',
      age0to30: AgingBucket(qtyLabel: '22 Pcs', statusLabel: 'Lancar'),
      age31to60: AgingBucket(qtyLabel: '10 Pcs', statusLabel: 'Sedang'),
    ),
  ].obs;

  // Fallback demo UI (otomatis terganti data Isar dari `InventoryLogLocal`)
  final movementItems = <PergerakanItem>[
    PergerakanItem(
      name: 'Keyboard Mekanikal',
      sku: 'ELK-KBD-02',
      category: 'Periferal & Komputer',
      rack: 'Rak A-01',
      unit: 'Unit',
      startBalance: 30,
      endBalance: 24,
      outSell: 6,
      lastMutation: '19 Okt 2026',
    ),
    PergerakanItem(
      name: 'Baterai Alkaline AA',
      sku: 'ELK-BAT-09',
      category: 'Kelistrikan & Lampu',
      rack: 'Rak B-01',
      unit: 'Pack',
      startBalance: 135,
      endBalance: 140,
      inBuy: 15,
      inAdjust: 2,
      outSell: 12,
      lastMutation: '15 Okt 2026',
    ),
    PergerakanItem(
      name: 'Stop Kontak 4 Lubang',
      sku: 'ELK-STK-10',
      category: 'Kelistrikan & Lampu',
      rack: 'Rak B-01',
      unit: 'Set',
      startBalance: 20,
      endBalance: 28,
      inBuy: 12,
      outSell: 4,
      lastMutation: '14 Okt 2026',
    ),
  ].obs;

  List<UmurPersediaanItem> get filteredAgingItems {
    final q = agingSearch.value.toLowerCase();
    final loc = agingLocation.value;
    final cat = agingCategory.value;
    return agingItems.where((e) {
      final matchQ = q.isEmpty ||
          e.name.toLowerCase().contains(q) ||
          e.sku.toLowerCase().contains(q);
      final matchLoc = loc == 'Semua Lokasi' || e.location == loc;
      final matchCat = cat == 'Semua Kategori' || e.category == cat;
      return matchQ && matchLoc && matchCat;
    }).toList();
  }

  List<PergerakanItem> get filteredMovementItems {
    final q = moveSearch.value.toLowerCase();
    return movementItems
        .where((e) =>
            q.isEmpty ||
            e.name.toLowerCase().contains(q) ||
            e.sku.toLowerCase().contains(q))
        .toList();
  }

  // Bangun data Buku Mutasi Kronologis untuk modal Detail Kartu Stok
  Future<KartuStokDetailData> buildKartuStokFromAging(
      UmurPersediaanItem item) async {
    final entries = (PersediaanOpsRepository.hasLocalData &&
            item.productId != null)
        ? await PersediaanOpsRepository.getKartuStokEntries(item.productId!)
        : _sampleEntries(item.currentStock);

    final totalIn = entries.where((e) => e.delta > 0).fold(0, (s, e) => s + e.delta);
    final totalOut = entries.where((e) => e.delta < 0).fold(0, (s, e) => s + e.delta.abs());
    final start = (item.currentStock - totalIn + totalOut).clamp(0, 999999);

    debugPrint(
      '[LaporanStokController][BUTTON] Buka Kartu Stok (Umur): ${item.sku} -> ${entries.length} mutasi',
    );
    return KartuStokDetailData(
      name: item.name,
      sku: item.sku,
      category: item.category,
      rack: '${item.location} • ${item.rack}',
      unit: item.unit,
      startBalance: start,
      totalIn: totalIn,
      totalOut: totalOut,
      endBalance: item.currentStock,
      entries: entries,
    );
  }

  Future<KartuStokDetailData> buildKartuStokFromMovement(
      PergerakanItem item) async {
    final entries = (PersediaanOpsRepository.hasLocalData &&
            item.productId != null)
        ? await PersediaanOpsRepository.getKartuStokEntries(item.productId!)
        : _sampleEntries(item.endBalance);

    debugPrint(
      '[LaporanStokController][BUTTON] Buka Kartu Stok (Pergerakan): ${item.sku} -> ${entries.length} mutasi',
    );
    return KartuStokDetailData(
      name: item.name,
      sku: item.sku,
      category: item.category,
      rack: item.rack,
      unit: item.unit,
      startBalance: item.startBalance,
      totalIn: item.totalIn,
      totalOut: item.totalOut,
      endBalance: item.endBalance,
      entries: entries,
    );
  }

  List<KartuStokEntry> _sampleEntries(int currentEnd) {
    return [
      KartuStokEntry(
        dateTime: '19 Des 2026 • 14:20',
        docNumber: 'DO-2026-089',
        mutationType: 'Pengeluaran Barang (DO)',
        delta: -7,
        runningBalance: currentEnd,
        officer: 'Rhiki Sulistiyo',
      ),
      KartuStokEntry(
        dateTime: '17 Des 2026 • 10:15',
        docNumber: 'GRN-2026-041',
        mutationType: 'Penerimaan Pemasok (GRN)',
        delta: 20,
        runningBalance: currentEnd + 7,
        officer: 'Rhiki Sulistiyo',
      ),
      KartuStokEntry(
        dateTime: '14 Des 2026 • 16:05',
        docNumber: 'OPN-2026-012',
        mutationType: 'Penyesuaian (Opname)',
        delta: 5,
        runningBalance: (currentEnd - 13).clamp(0, 999999),
        officer: 'Azmi Pratama',
      ),
      KartuStokEntry(
        dateTime: '10 Des 2026 • 09:40',
        docNumber: 'RET-2026-005',
        mutationType: 'Retur Pelanggan',
        delta: 2,
        runningBalance: (currentEnd - 18).clamp(0, 999999),
        officer: 'Rhiki Sulistiyo',
      ),
    ];
  }

  void exportReportPreview() {
    final tabName =
        activeTab.value == 0 ? 'Umur Persediaan' : 'Pergerakan Barang';
    Get.snackbar(
      'Ekspor Laporan (Demo)',
      'Menyiapkan file PDF/Excel untuk laporan $tabName.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
    );
  }
}
