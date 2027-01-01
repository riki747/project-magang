import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/persediaan_ops_repository.dart';
import '../../../../data/sync/sync_engine.dart';
import '../../../../routes/app_pages.dart';
import '../../controllers/persediaan_controller.dart';
import '../../laporan_stok/controllers/laporan_stok_controller.dart';
import '../../stok_produk/controllers/stok_produk_controller.dart';

/// ============================================================================
/// MODEL DATA STOK OPNAME (Terhubung dengan `StockOpnameLocal` & Supabase)
/// ============================================================================
class OpnameItem {
  final String? productId;
  final String? warehouseId;
  final String? rackId;
  final String? inventoryId;
  final String sku;
  final String productName;
  final String location;
  final String category;
  final String brand;
  final String unit;
  final int systemQty;
  int physicalQty;

  OpnameItem({
    this.productId,
    this.warehouseId,
    this.rackId,
    this.inventoryId,
    required this.sku,
    required this.productName,
    this.location = 'Gudang',
    this.category = 'Audio & Multimedia',
    this.brand = 'SoundMax',
    this.unit = 'Unit',
    required this.systemQty,
    required this.physicalQty,
  });

  int get diff => physicalQty - systemQty;
  bool get isSurplus => diff > 0;
  bool get isShrinkage => diff < 0;
  bool get isMatched => diff == 0;
}

class OpnameSession {
  final String? id;
  final String? warehouseId;
  final String? officerId;
  final String code;
  final String date;
  String completedAt;
  final String officer;
  final String location;
  final String categoryFilter;
  final String brandFilter;
  String status; // 'Selesai' | 'Menghitung'
  String note;
  final List<OpnameItem> items;

  OpnameSession({
    this.id,
    this.warehouseId,
    this.officerId,
    required this.code,
    required this.date,
    this.completedAt = '-',
    required this.officer,
    required this.location,
    this.categoryFilter = 'Semua Kategori',
    this.brandFilter = 'Semua Merek',
    required this.status,
    this.note = '',
    required this.items,
  });

  bool get isCompleted => status == 'Selesai';
  int get totalChecked => items.length;
  int get surplusItemsCount => items.where((e) => e.isSurplus).length;
  int get shrinkageItemsCount => items.where((e) => e.isShrinkage).length;
  int get totalNetDiff => items.fold(0, (sum, e) => sum + e.diff);

  String get summaryStatusText {
    if (!isCompleted) return 'Sedang Berjalan';
    final net = totalNetDiff;
    if (net > 0) return '+$net Pcs Surplus';
    if (net < 0) return '$net Pcs Susut';
    return 'Sesuai Semua';
  }
}

/// ============================================================================
/// STOK OPNAME CONTROLLER - Sub-Modul Persediaan (StockMaster WMS)
/// ============================================================================
/// Mengelola alur audit fisik & penyesuaian stok:
/// - [StokOpnameView]  : Form "Hitung Stok Langsung" & Riwayat Opname Stok
/// - [SesiOpnameView]  : Sesi penghitungan real-time (+/- stok fisik & selisih)
/// - Modal Blur Detail : Berita acara audit (Item Diperiksa, Susut, Surplus)
///
/// Rencana Integrasi Database (Offline-First):
/// - Offline (Flutter Isar) : `StockOpnameSession`, `StockOpnameItem`,
///   `ProductStock` (update stok akhir saat klik "Selesaikan & Sesuaikan"),
///   `StockMovement` (catat jurnal mutasi surplus/susut otomatis ke Kartu Stok).
/// - Online (Supabase)      : `stock_opnames`, `stock_opname_items`,
///   `stock_movements` (antre sinkronisasi otomatis saat koneksi aktif).
/// ============================================================================
class StokOpnameController extends GetxController {
  // Form Konfigurasi Sesi Baru (Hitung Stok Langsung)
  // Menggunakan DateTime reaktif agar input memakai DatePicker kalender
  // (bukan ketik manual), siap disimpan sebagai ISO date ke Isar & Supabase.
  final selectedDate = DateTime(2026, 10, 19).obs;
  final selectedLocation = 'Gudang Utama'.obs;
  final selectedCategory = 'Semua Kategori'.obs;
  final selectedBrand = 'Semua Merek'.obs;

  @override
  void onInit() {
    super.onInit();
    if (PersediaanOpsRepository.hasLocalData) {
      selectedDate.value = DateTime.now();
    }
    loadFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadFromIsar());
    }
  }

  /// Memuat riwayat sesi Stok Opname dari Isar (`StockOpnameLocal`).
  Future<void> loadFromIsar() async {
    if (!PersediaanOpsRepository.hasLocalData) return;
    final loaded = await PersediaanOpsRepository.getOpnameSessions();
    debugPrint('[StokOpnameController] loadFromIsar -> count=${loaded.length}');
    if (loaded.isNotEmpty) {
      sessions.assignAll(loaded);
    }
  }

  /// Pull-to-refresh: sinkronkan dengan Supabase lalu muat ulang dari Isar.
  Future<void> refreshSessions() async {
    debugPrint('[StokOpnameController][BUTTON] Refresh Riwayat Stok Opname');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    }
    await loadFromIsar();
  }

  static const _shortMonths = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];

  // Format tampilan tanggal konsisten dengan riwayat opname (cth: 19 Okt 2026)
  String get formattedSelectedDate {
    final d = selectedDate.value;
    final dd = d.day.toString().padLeft(2, '0');
    return '$dd ${_shortMonths[d.month - 1]} ${d.year}';
  }

  // Pencarian pada Sesi Perhitungan Stok & kunci anti double-submit
  final countSearch = ''.obs;
  final isSubmitting = false.obs;
  final Rxn<OpnameSession> activeSession = Rxn<OpnameSession>();

  static const locationOptions = [
    'Gudang Utama',
    'Cabang Selatan',
    'Semua Lokasi',
  ];
  static const categoryOptions = [
    'Semua Kategori',
    'Audio & Multimedia',
    'Periferal & Komputer',
    'Kabel & Konektor',
    'Kelistrikan & Lampu',
    'Aksesoris Gadget',
  ];
  static const brandOptions = [
    'Semua Merek',
    'SoundMax',
    'KeyPro',
    'VoltFast',
    'LinkCore',
    'LumenTech',
    'DayaMax',
  ];

  // Data Riwayat Opname Stok (TODO Isar DB: watch collection `StockOpnameLocal`)
  final sessions = <OpnameSession>[
    OpnameSession(
      code: 'OPN-6AD57FE438B97',
      date: '19 Okt 2026',
      completedAt: '19 Okt 2026 11:45',
      officer: 'Rhiki Sulistiyo',
      location: 'Gudang Utama',
      categoryFilter: 'Kelistrikan & Lampu',
      brandFilter: 'Semua Merek',
      status: 'Selesai',
      note: 'Audit bulanan area Kelistrikan & Lampu, ditemukan 1 surplus box LED.',
      items: [
        OpnameItem(
          sku: 'ELK-LMP-06',
          productName: 'Lampu LED 12W',
          location: 'Gudang',
          category: 'Kelistrikan & Lampu',
          brand: 'LumenTech',
          unit: 'Box',
          systemQty: 59,
          physicalQty: 60,
        ),
      ],
    ),
    OpnameSession(
      code: 'OPN-6AD57D2DA3703',
      date: '19 Okt 2026',
      officer: 'Rhiki Sulistiyo',
      location: 'Gudang Utama',
      status: 'Menghitung',
      note: 'Audit stok berkala rak periferal & audio.',
      items: _buildSampleCountItems(),
    ),
    OpnameSession(
      code: 'OPN-6AD55A19C0411',
      date: '12 Okt 2026',
      completedAt: '12 Okt 2026 16:20',
      officer: 'Azmi Pratama',
      location: 'Cabang Selatan',
      status: 'Selesai',
      note: 'Terdapat 2 pcs mouse wireless kemasan rusak (susut).',
      items: [
        OpnameItem(
          sku: 'ELK-MSE-03',
          productName: 'Mouse Wireless',
          location: 'Cabang',
          category: 'Periferal & Komputer',
          brand: 'KeyPro',
          unit: 'Pcs',
          systemQty: 6,
          physicalQty: 4,
        ),
        OpnameItem(
          sku: 'ELK-SPK-01',
          productName: 'Speaker Bluetooth Mini',
          location: 'Cabang',
          category: 'Audio & Multimedia',
          brand: 'SoundMax',
          unit: 'Unit',
          systemQty: 15,
          physicalQty: 15,
        ),
      ],
    ),
  ].obs;

  static List<OpnameItem> _buildSampleCountItems() {
    return [
      OpnameItem(
        sku: 'ELK-SPK-01',
        productName: 'Speaker Bluetooth Mini',
        location: 'Gudang',
        category: 'Audio & Multimedia',
        brand: 'SoundMax',
        unit: 'Unit',
        systemQty: 45,
        physicalQty: 46,
      ),
      OpnameItem(
        sku: 'ELK-KBD-02',
        productName: 'Keyboard Mekanikal',
        location: 'Gudang',
        category: 'Periferal & Komputer',
        brand: 'KeyPro',
        unit: 'Unit',
        systemQty: 24,
        physicalQty: 24,
      ),
      OpnameItem(
        sku: 'ELK-MSE-03',
        productName: 'Mouse Wireless',
        location: 'Gudang',
        category: 'Periferal & Komputer',
        brand: 'KeyPro',
        unit: 'Pcs',
        systemQty: 4,
        physicalQty: 4,
      ),
      OpnameItem(
        sku: 'ELK-HDM-05',
        productName: 'Kabel HDMI 2m',
        location: 'Gudang',
        category: 'Kabel & Konektor',
        brand: 'LinkCore',
        unit: 'Pcs',
        systemQty: 32,
        physicalQty: 32,
      ),
      OpnameItem(
        sku: 'ELK-BAT-09',
        productName: 'Baterai Alkaline AA',
        location: 'Gudang',
        category: 'Kelistrikan & Lampu',
        brand: 'DayaMax',
        unit: 'Pack',
        systemQty: 140,
        physicalQty: 140,
      ),
      OpnameItem(
        sku: 'ELK-STK-10',
        productName: 'Stop Kontak 4 Lubang',
        location: 'Gudang',
        category: 'Kelistrikan & Lampu',
        brand: 'DayaMax',
        unit: 'Set',
        systemQty: 28,
        physicalQty: 28,
      ),
    ];
  }

  List<OpnameItem> get filteredSessionItems {
    final session = activeSession.value;
    if (session == null) return const [];
    final q = countSearch.value.trim().toLowerCase();
    return session.items.where((item) {
      final matchCat = session.categoryFilter == 'Semua Kategori' ||
          item.category == session.categoryFilter;
      final matchBrand = session.brandFilter == 'Semua Merek' ||
          item.brand == session.brandFilter;
      final matchQuery = q.isEmpty ||
          item.productName.toLowerCase().contains(q) ||
          item.sku.toLowerCase().contains(q) ||
          item.brand.toLowerCase().contains(q);
      return matchCat && matchBrand && matchQuery;
    }).toList();
  }

  // Buka kalender DatePicker saat kolom Tanggal Opname diketuk
  Future<void> pickDate(BuildContext context) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
      helpText: 'Pilih Tanggal Opname',
      cancelText: 'Batal',
      confirmText: 'Pilih',
      builder: (ctx, child) {
        return Theme(
          data: Theme.of(ctx).copyWith(
            colorScheme: isDark
                ? const ColorScheme.dark(
                    primary: Color(0xFF0E7C61),
                    onPrimary: Colors.white,
                  )
                : const ColorScheme.light(
                    primary: Color(0xFF0E5C49),
                    onPrimary: Colors.white,
                  ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  // Mulai sesi perhitungan stok opname baru dari form "Hitung Stok Langsung"
  Future<void> startNewSession() async {
    // DEBUG TERMINAL: Mencatat tombol Mulai Sesi Perhitungan + parameter filter
    debugPrint(
      '[StokOpnameController][BUTTON][PUSH] Mulai Sesi Perhitungan -> '
      'tanggal=$formattedSelectedDate, lokasi=${selectedLocation.value}, '
      'kategori=${selectedCategory.value}, merek=${selectedBrand.value}',
    );

    if (PersediaanOpsRepository.hasLocalData) {
      final created = await PersediaanOpsRepository.createSession(
        tanggal: selectedDate.value,
        locationName: selectedLocation.value,
        categoryFilter: selectedCategory.value,
        brandFilter: selectedBrand.value,
      );
      if (created == null) {
        Get.snackbar(
          'Gagal Memulai Opname',
          'Data gudang atau produk di Isar belum tersedia.',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
        );
        return;
      }
      sessions.insert(0, created);
      activeSession.value = created;
      countSearch.value = '';
      Get.toNamed(Routes.SESI_OPNAME);
      return;
    }

    // Fallback mode demo UI / widget test tanpa Isar native
    final codeSuffix =
        DateTime.now().millisecondsSinceEpoch.toRadixString(16).toUpperCase();
    final shortHex = codeSuffix.length > 10
        ? codeSuffix.substring(codeSuffix.length - 10)
        : codeSuffix.padLeft(10, '6');

    final session = OpnameSession(
      code: 'OPN-$shortHex',
      date: formattedSelectedDate,
      officer: 'Rhiki Sulistiyo',
      location: selectedLocation.value,
      categoryFilter: selectedCategory.value,
      brandFilter: selectedBrand.value,
      status: 'Menghitung',
      note: 'Sesi audit fisik langsung dari aplikasi gudang.',
      items: _buildSampleCountItems().map((e) {
        return OpnameItem(
          sku: e.sku,
          productName: e.productName,
          location: selectedLocation.value == 'Cabang Selatan' ? 'Cabang' : 'Gudang',
          category: e.category,
          brand: e.brand,
          unit: e.unit,
          systemQty: e.systemQty,
          physicalQty: e.systemQty,
        );
      }).toList(),
    );

    sessions.insert(0, session);
    activeSession.value = session;
    countSearch.value = '';
    Get.toNamed(Routes.SESI_OPNAME);
  }

  void continueSession(OpnameSession session) {
    debugPrint(
      '[StokOpnameController][BUTTON] Lanjutkan sesi opname: ${session.code}',
    );
    activeSession.value = session;
    countSearch.value = '';
    Get.toNamed(Routes.SESI_OPNAME);
  }

  /// Mengubah qty fisik item selama sesi belum selesai dan tidak sedang disimpan.
  void updateItemPhysicalQty(OpnameItem item, int nextQty) {
    final current = activeSession.value;
    if (current == null || current.isCompleted || isSubmitting.value) {
      debugPrint(
        '[StokOpnameController][BLOCKED] Edit qty ditolak (sesi selesai atau sedang diproses).',
      );
      return;
    }
    item.physicalQty = nextQty.clamp(0, 999999);
    // DEBUG TERMINAL: Catat aksi PUT update qty fisik lokal di sesi aktif
    debugPrint(
      '[StokOpnameController][BUTTON][PUT] ${item.sku} qtyFisik=${item.physicalQty} '
      '(sistem=${item.systemQty}, selisih=${item.diff})',
    );
    activeSession.refresh();
    if (PersediaanOpsRepository.hasLocalData) {
      PersediaanOpsRepository.saveDraftQuantities(current);
    }
  }

  /// Menyelesaikan sesi opname dengan lock `isSubmitting` & guard status `selesai`.
  /// Item berselisih (`selisih != 0`) dimutasi atomik ke `InventoryLocal`,
  /// `InventoryLogLocal`, dan RPC `public.apply_stock_mutation` (idempoten `p_log_id`).
  Future<void> completeActiveSession() async {
    if (isSubmitting.value) {
      debugPrint(
        '[StokOpnameController][BLOCKED] Selesaikan & Sesuaikan sedang diproses.',
      );
      return;
    }
    final session = activeSession.value;
    if (session == null) return;
    if (session.isCompleted) {
      debugPrint(
        '[StokOpnameController][BLOCKED] Sesi ${session.code} sudah berstatus Selesai.',
      );
      Get.snackbar(
        'Sesi Sudah Selesai',
        'Sesi ${session.code} tidak dapat disesuaikan ulang.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isSubmitting.value = true;
    try {
      // DEBUG TERMINAL: Mencatat tombol Selesaikan & Sesuaikan sebelum push ke Supabase
      debugPrint(
        '[StokOpnameController][BUTTON][PUSH] Selesaikan & Sesuaikan sesi '
        '${session.code} (items=${session.totalChecked}, netDiff=${session.totalNetDiff})',
      );

      final now = DateTime.now();
      final prevStatus = session.status;
      final prevCompletedAt = session.completedAt;
      session.status = 'Selesai';
      session.completedAt =
          '${session.date} ${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
      if (session.note.isEmpty) {
        session.note = 'Penyesuaian stok fisik selesai diproses.';
      }

      bool syncedToSupabase = false;
      if (PersediaanOpsRepository.hasLocalData) {
        syncedToSupabase =
            await PersediaanOpsRepository.completeSession(session);
        await loadFromIsar();
        final stored = sessions.firstWhereOrNull((s) => s.id == session.id);
        if (stored != null && !stored.isCompleted) {
          // Kembalikan state lokal jika repository menolak/gagal menyimpan
          session.status = prevStatus;
          session.completedAt = prevCompletedAt;
        }
        if (Get.isRegistered<StokProdukController>()) {
          await Get.find<StokProdukController>().loadFromIsar();
        }
        if (Get.isRegistered<PersediaanController>()) {
          await Get.find<PersediaanController>().loadSummaryFromIsar();
        }
        if (Get.isRegistered<LaporanStokController>()) {
          await Get.find<LaporanStokController>().loadFromIsar();
        }
      } else {
        sessions.refresh();
      }

      Get.back();
      Get.snackbar(
        'Opname Selesai & Disesuaikan',
        PersediaanOpsRepository.hasLocalData
            ? 'Sesi ${session.code} disimpan (${syncedToSupabase ? "Tersinkron ke Supabase" : "Tersimpan lokal, antre sync"}).'
            : 'Sesi ${session.code} disimpan (${session.summaryStatusText}).',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isSubmitting.value = false;
    }
  }
}
