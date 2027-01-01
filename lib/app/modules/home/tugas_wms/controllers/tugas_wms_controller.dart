import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/wms_task_repository.dart';
import '../../../../data/sync/sync_engine.dart';
import '../../../../routes/app_pages.dart';
import '../../../persediaan/controllers/persediaan_controller.dart';
import '../../../persediaan/laporan_stok/controllers/laporan_stok_controller.dart';
import '../../../persediaan/stok_produk/controllers/stok_produk_controller.dart';
import '../../controllers/home_controller.dart';

/// ============================================================================
/// MODEL DATA TUGAS WMS (Sinkron `WmsTaskLocal` & `wms_tasks` Supabase)
/// ============================================================================
class WmsTaskLineItem {
  final String? productId;
  final String? rackAsalId;
  final String? rackTujuanId;
  final String productName;
  final String barcode;
  final String sourceRack;
  final String targetRack;
  final int requestedQty;
  int processedQty;
  final String unit;

  WmsTaskLineItem({
    this.productId,
    this.rackAsalId,
    this.rackTujuanId,
    required this.productName,
    required this.barcode,
    required this.sourceRack,
    required this.targetRack,
    required this.requestedQty,
    this.processedQty = 0,
    this.unit = 'Unit',
  });
}

class WmsTaskRecord {
  final String? id;
  final String? warehouseId;
  final String code;
  final String type; // 'Transfer' | 'Penyimpanan'
  final String docTypeLabel; // 'Transfer Stok' | 'Penyimpanan Rak'
  final String priority; // 'Normal' | 'Tinggi'
  final String warehouse;
  final String createdBy;
  final String assignedTo;
  final String createdAt;
  String startedAt;
  String completedAt;
  String targetDateLabel;
  String status; // 'Menunggu' | 'Sedang Diproses' | 'Selesai' | 'Dibatalkan'
  final List<WmsTaskLineItem> items;

  WmsTaskRecord({
    this.id,
    this.warehouseId,
    required this.code,
    required this.type,
    required this.docTypeLabel,
    this.priority = 'Normal',
    this.warehouse = 'Gudang Utama',
    this.createdBy = 'Azmi Pratama',
    required this.assignedTo,
    required this.createdAt,
    this.startedAt = '-',
    this.completedAt = '-',
    this.targetDateLabel = '19/10/2026',
    required this.status,
    required this.items,
  });

  bool get isTransfer => type == 'Transfer';
  bool get isWaiting => status == 'Menunggu';
  bool get isInProgress => status == 'Sedang Diproses';
  bool get isCompleted => status == 'Selesai';
  bool get isCancelled => status == 'Dibatalkan';

  int get totalRequested => items.fold(0, (s, e) => s + e.requestedQty);
  int get totalProcessed => items.fold(0, (s, e) => s + e.processedQty);

  double get progressRatio {
    if (totalRequested <= 0) return 0;
    return (totalProcessed / totalRequested).clamp(0.0, 1.0);
  }

  int get progressPercent => (progressRatio * 100).round();

  String get itemsSummary {
    if (items.isEmpty) return '0 Item';
    return '${items.length} Item (${items.first.productName})';
  }
}

/// ============================================================================
/// TUGAS WMS CONTROLLER - Sub-Modul Beranda (StockMaster WMS)
/// ============================================================================
/// Mengelola daftar tugas gudang (Transfer & Penyimpanan / Putaway) dari tombol
/// `Semua Tugas` atau `Mulai Hitung / Lihat` di Beranda:
/// - [TugasWmsView]       : Filter Status/Tipe, Reset Ulang, kartu Proses/Detail
/// - [DetailTugasWmsView] : Eksekusi tugas via Scan Barcode + Konfirmasi Qty,
///                          Progress bar real-time, Selesai!, Batalkan Tugas,
///                          hingga tampilan Berita Acara Selesai (100%).
///
/// Rencana Integrasi Database (Offline-First):
/// - Offline (Flutter Isar) : `WmsTask`, `WmsTaskLine`, `RackStock`,
///   `StockMovement` (update stok asal & tujuan saat tugas Selesai).
/// - Online (Supabase)      : `warehouse_tasks`, `warehouse_task_items`,
///   `stock_movements` (antre sinkronisasi otomatis saat koneksi online).
/// ============================================================================
class TugasWmsController extends GetxController {
  // Filter aktif & guard anti double-submit pada halaman Tugas WMS
  final statusFilter = 'Semua Status'.obs;
  final typeFilter = 'Semua Tipe'.obs;
  final isActionLoading = false.obs;
  final isSubmitting = false.obs;

  static const statusOptions = [
    'Semua Status',
    'Menunggu',
    'Sedang Diproses',
    'Selesai',
    'Dibatalkan',
  ];

  static const typeOptions = [
    'Semua Tipe',
    'Transfer',
    'Penyimpanan',
  ];

  // Tugas aktif yang sedang dibuka pada DetailTugasWmsView
  final Rxn<WmsTaskRecord> selectedTask = Rxn<WmsTaskRecord>();

  // State input Scan Barcode pada DetailTugasWmsView
  final scanProductName = ''.obs;
  final scanBarcodeC = TextEditingController();
  final scanQtyC = TextEditingController(text: '1');

  // Data Daftar Tugas WMS (TODO Isar DB: watch collection `WmsTaskLocal`)
  final tasks = <WmsTaskRecord>[
    WmsTaskRecord(
      code: 'TRF-261019-001',
      type: 'Transfer',
      docTypeLabel: 'Transfer Stok',
      priority: 'Normal',
      warehouse: 'Gudang Utama',
      createdBy: 'Azmi Pratama',
      assignedTo: 'Rhiki Sulistiyo',
      createdAt: '19 Okt 2026 09:51',
      startedAt: '19/10/2026 11:57',
      targetDateLabel: '19/10/2026',
      status: 'Sedang Diproses',
      items: [
        WmsTaskLineItem(
          productName: 'Keyboard Mekanikal',
          // Sinkron dengan barcode di StokProdukController & seed_demo.sql
          barcode: '8991001000028',
          sourceRack: 'Rak A-01',
          targetRack: 'Rak D-01 (Tujuan)',
          requestedQty: 24,
          processedQty: 1,
          unit: 'Unit',
        ),
      ],
    ),
    WmsTaskRecord(
      code: 'TRF-261019-002',
      type: 'Transfer',
      docTypeLabel: 'Mutasi Stok',
      priority: 'Normal',
      warehouse: 'Gudang Utama',
      createdBy: 'Azmi Pratama',
      assignedTo: 'Rhiki Sulistiyo',
      createdAt: '19 Okt 2026 08:30',
      targetDateLabel: '19/10/2026',
      status: 'Menunggu',
      items: [
        WmsTaskLineItem(
          productName: 'Speaker Bluetooth Mini',
          // Sinkron dengan barcode di StokProdukController & seed_demo.sql
          barcode: '8991001000011',
          sourceRack: 'Rak A-02',
          targetRack: 'Rak D-01 (Tujuan)',
          requestedQty: 20,
          processedQty: 0,
          unit: 'Unit',
        ),
      ],
    ),
    WmsTaskRecord(
      code: 'PUT-261018-001',
      type: 'Penyimpanan',
      docTypeLabel: 'Penyimpanan Rak',
      priority: 'Normal',
      warehouse: 'Gudang Utama',
      createdBy: 'Azmi Pratama',
      assignedTo: 'Naufal Hakim',
      createdAt: '18 Okt 2026 08:52',
      startedAt: '18/10/2026 09:05',
      completedAt: '18/10/2026 09:20',
      targetDateLabel: '18/10/2026',
      status: 'Selesai',
      items: [
        WmsTaskLineItem(
          productName: 'Kabel HDMI 2m',
          barcode: '8991001000059',
          sourceRack: 'Area Terima',
          targetRack: 'Rak C-01 (Tujuan)',
          requestedQty: 40,
          processedQty: 40,
          unit: 'Pcs',
        ),
      ],
    ),
    WmsTaskRecord(
      code: 'PUT-261015-001',
      type: 'Penyimpanan',
      docTypeLabel: 'Penyimpanan Rak',
      priority: 'Normal',
      warehouse: 'Gudang Utama',
      createdBy: 'Azmi Pratama',
      assignedTo: 'Siti Rahma',
      createdAt: '15 Okt 2026 08:21',
      startedAt: '15/10/2026 08:30',
      completedAt: '15/10/2026 08:45',
      targetDateLabel: '15/10/2026',
      status: 'Selesai',
      items: [
        WmsTaskLineItem(
          productName: 'Lampu LED 12W',
          barcode: '8991001000066',
          sourceRack: 'Area Terima',
          targetRack: 'Rak B-01 (Tujuan)',
          requestedQty: 15,
          processedQty: 15,
          unit: 'Box',
        ),
      ],
    ),
  ].obs;

  // Ringkasan KPI status tugas untuk sinkronisasi tampilan Beranda
  int get waitingCount => tasks.where((t) => t.isWaiting).length;
  int get inProgressCount => tasks.where((t) => t.isInProgress).length;
  int get completedCount => tasks.where((t) => t.isCompleted).length;

  WmsTaskRecord? get spotlightTask =>
      tasks.firstWhereOrNull((t) => t.isWaiting || t.isInProgress) ??
      tasks.firstOrNull;

  List<WmsTaskRecord> get filteredTasks {
    final s = statusFilter.value;
    final t = typeFilter.value;
    return tasks.where((item) {
      final matchS = s == 'Semua Status' || item.status == s;
      final matchT = t == 'Semua Tipe' || item.type == t;
      return matchS && matchT;
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    loadFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadFromIsar());
    }
  }

  /// Memuat daftar tugas WMS dari Isar lokal (offline-first).
  Future<void> loadFromIsar() async {
    if (!WmsTaskRepository.hasLocalData) return;
    final rows = await WmsTaskRepository.loadTasks();
    tasks.assignAll(rows);
    if (selectedTask.value?.id != null) {
      final updated =
          rows.firstWhereOrNull((t) => t.id == selectedTask.value!.id);
      if (updated != null) selectedTask.value = updated;
    }
    debugPrint('[TugasWmsController] loadFromIsar -> total=${rows.length}');
  }

  Future<void> _runWithLoading(Future<void> Function() action) async {
    if (isActionLoading.value) return;
    isActionLoading.value = true;
    try {
      if (!Get.testMode) {
        await Future.delayed(const Duration(milliseconds: 300));
      }
      await action();
    } finally {
      isActionLoading.value = false;
    }
  }

  @override
  void onClose() {
    scanBarcodeC.dispose();
    scanQtyC.dispose();
    super.onClose();
  }

  void resetFilters() {
    statusFilter.value = 'Semua Status';
    typeFilter.value = 'Semua Tipe';
  }

  // Buka daftar Tugas WMS dari tombol "Semua Tugas" di Beranda
  void openTaskList() => Get.toNamed(Routes.TUGAS_WMS);

  // Pull-to-refresh daftar Tugas WMS dari Supabase lalu muat ulang Isar
  Future<void> refreshTasks() async {
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    } else {
      await Future.delayed(const Duration(milliseconds: 300));
    }
    await loadFromIsar();
    tasks.refresh();
  }

  // Buka Detail Tugas WMS; jika status masih 'Menunggu', ubah ke 'Sedang Diproses'
  Future<void> openTaskDetail(WmsTaskRecord task) async {
    if (task.isWaiting) {
      task.status = 'Sedang Diproses';
      if (task.startedAt == '-') {
        task.startedAt = '${task.targetDateLabel} 09:00';
      }
      tasks.refresh();
      if (WmsTaskRepository.hasLocalData) {
        await WmsTaskRepository.startTask(task.id);
      }
    }
    selectedTask.value = task;
    if (task.items.isNotEmpty) {
      scanProductName.value = task.items.first.productName;
      scanBarcodeC.text = task.items.first.barcode;
      scanQtyC.text = '1';
    }
    Get.toNamed(Routes.DETAIL_TUGAS_WMS);
  }

  // Pilih tanggal target tugas via DatePicker kalender (tanpa ketik manual)
  Future<void> pickTaskDate(BuildContext context, WmsTaskRecord task) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 10, 19),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
      helpText: 'Pilih Tanggal Target Tugas',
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
      final dd = picked.day.toString().padLeft(2, '0');
      final mm = picked.month.toString().padLeft(2, '0');
      task.targetDateLabel = '$dd/$mm/${picked.year}';
      selectedTask.refresh();
      tasks.refresh();
    }
  }

  /// Buka kamera live scanner (TANPA upload gambar) untuk verifikasi item tugas.
  /// Setiap 1x scan berhasil default menambah +1 item (atau sesuai qty yang diinput).
  Future<void> openCameraScanForTask() async {
    final result = await Get.toNamed(
      Routes.SCAN_BARCODE,
      arguments: {
        'mode': 'result',
        'title': 'Scan Barcode Tugas',
      },
    );
    if (result is String && result.trim().isNotEmpty) {
      scanBarcodeC.text = result.trim();
      confirmBarcodeScan();
    }
  }

  // Konfirmasi scan barcode & tambah progres item tugas secara real-time
  Future<void> confirmBarcodeScan() async {
    final task = selectedTask.value;
    if (task == null ||
        task.items.isEmpty ||
        isSubmitting.value ||
        task.isCompleted ||
        task.isCancelled) {
      return;
    }

    final item = task.items.firstWhereOrNull(
          (e) => e.productName == scanProductName.value,
        ) ??
        task.items.first;

    final scanned = scanBarcodeC.text.trim();
    if (scanned.isNotEmpty &&
        scanned.toLowerCase() != item.barcode.trim().toLowerCase()) {
      Get.snackbar(
        'Barcode Tidak Sesuai',
        'Kode "$scanned" tidak cocok dengan ${item.productName} (${item.barcode}).',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFFDECEC),
        colorText: const Color(0xFFB3261E),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    final qty = (int.tryParse(scanQtyC.text.trim()) ?? 1).clamp(1, 9999);
    item.processedQty = (item.processedQty + qty).clamp(0, item.requestedQty);

    if (task.totalProcessed >= task.totalRequested) {
      await completeTask(task, fromScan: true);
      return;
    }

    if (WmsTaskRepository.hasLocalData) {
      await WmsTaskRepository.updateTaskProgress(
        taskId: task.id,
        items: task.items,
        progressPercent: task.progressPercent,
      );
    }
    selectedTask.refresh();
    tasks.refresh();
    Get.snackbar(
      'Scan Dikonfirmasi',
      '${item.productName}: +$qty ${item.unit} (${task.totalProcessed}/${task.totalRequested}).',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  /// Tandai tugas selesai (100%) & jalankan mutasi stok atomik rak asal -> tujuan.
  Future<void> completeTask(WmsTaskRecord task, {bool fromScan = false}) async {
    // Guard anti double-submit: cegah mutasi stok ganda
    if (isSubmitting.value ||
        isActionLoading.value ||
        task.isCompleted ||
        task.isCancelled) {
      return;
    }

    isSubmitting.value = true;
    try {
      bool ok = true;
      await _runWithLoading(() async {
        if (WmsTaskRepository.hasLocalData && task.id != null) {
          final res = await WmsTaskRepository.completeTask(taskId: task.id);
          ok = res.ok;
          if (!ok) return;
          task.startedAt = res.startedLabel;
          task.completedAt = res.doneLabel;
        } else {
          if (task.startedAt == '-') {
            task.startedAt = '${task.targetDateLabel} 11:57';
          }
          task.completedAt = '${task.targetDateLabel} 11:58';
        }
        for (final item in task.items) {
          item.processedQty = item.requestedQty;
        }
        task.status = 'Selesai';
        selectedTask.refresh();
        tasks.refresh();
        await _reloadRelatedViews();
      });

      if (!ok) {
        Get.snackbar(
          'Tugas Sudah Diproses',
          'Tugas ${task.code} tidak dapat diselesaikan ulang.',
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
        );
        return;
      }

      Get.snackbar(
        fromScan ? 'Tugas Otomatis Selesai' : 'Tugas Selesai',
        '${task.code} telah tuntas 100% dan stok rak diperbarui.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> cancelTask(WmsTaskRecord task) async {
    if (isSubmitting.value || task.isCompleted || task.isCancelled) return;
    isSubmitting.value = true;
    try {
      if (WmsTaskRepository.hasLocalData && task.id != null) {
        await WmsTaskRepository.cancelTask(task.id);
      }
      task.status = 'Dibatalkan';
      selectedTask.refresh();
      tasks.refresh();
      Get.back();
      Get.snackbar(
        'Tugas Dibatalkan',
        '${task.code} ditandai dibatalkan.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Segarkan saldo stok & KPI Beranda setelah tugas WMS selesai.
  Future<void> _reloadRelatedViews() async {
    if (Get.isRegistered<StokProdukController>()) {
      await Get.find<StokProdukController>().loadFromIsar();
    }
    if (Get.isRegistered<PersediaanController>()) {
      await Get.find<PersediaanController>().loadSummaryFromIsar();
    }
    if (Get.isRegistered<LaporanStokController>()) {
      await Get.find<LaporanStokController>().loadFromIsar();
    }
    if (Get.isRegistered<HomeController>()) {
      await Get.find<HomeController>().loadHomeFromIsar();
    }
  }
}
