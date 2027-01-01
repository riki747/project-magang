import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/auth_repository.dart';
import '../../../../data/repositories/master_repository.dart';
import '../../../../data/repositories/purchase_cycle_repository.dart';
import '../../../../data/repositories/sales_cycle_repository.dart';
import '../../../../data/sync/sync_engine.dart';
import '../../../../routes/app_pages.dart';
import '../../../persediaan/controllers/persediaan_controller.dart';
import '../../../persediaan/laporan_stok/controllers/laporan_stok_controller.dart';
import '../../../persediaan/pemasok/controllers/pemasok_controller.dart';
import '../../../persediaan/stok_produk/controllers/stok_produk_controller.dart';

/// ============================================================================
/// MODEL DATA SIKLUS PEMBELIAN (Sinkron dengan Isar Collection & Supabase DTO)
/// ============================================================================
class PrItemLine {
  final String? productId;
  String productName;
  String sku;
  String category;
  int qty;
  int remainingQty;
  String unit;
  String note;

  PrItemLine({
    this.productId,
    required this.productName,
    required this.sku,
    this.category = 'Aksesoris Gadget',
    required this.qty,
    int? remainingQty,
    this.unit = 'Pcs',
    this.note = '',
  }) : remainingQty = remainingQty ?? qty;
}

class PrRecord {
  final String? id;
  final String? warehouseId;
  final String? supplierId;
  final String code;
  final String poCode; // Kosong jika belum disetujui menjadi PO
  final String date;
  final String deliveryDate;
  final String requester;
  final String warehouse;
  final String supplier;
  final String status; // 'Disetujui (PO)' | 'Menunggu Persetujuan' | 'Draf'
  final String note;
  final List<PrItemLine> items;

  const PrRecord({
    this.id,
    this.warehouseId,
    this.supplierId,
    required this.code,
    this.poCode = '',
    required this.date,
    required this.deliveryDate,
    required this.requester,
    required this.warehouse,
    required this.supplier,
    required this.status,
    this.note = '',
    required this.items,
  });

  bool get isApproved => status == 'Disetujui (PO)';
  String get summaryLabel {
    if (items.isEmpty) return '-';
    final first = items.first;
    final extra = items.length > 1 ? ' +${items.length - 1} item' : '';
    return '${first.productName} (${first.qty} ${first.unit})$extra';
  }
}

class GrnRecord {
  final String? id;
  final String? prId;
  final String? productId;
  final String? warehouseId;
  final String? supplierId;
  final String code;
  final String poCode;
  final String deliveryNoteNo; // Nomor Surat Jalan Pemasok
  final String date;
  final String receivedAt;
  final String warehouse;
  final String supplier;
  final String courier;
  final String receiver;
  final String productName;
  final String sku;
  final String category;
  final String unit;
  final int poQty;
  int originalQty;
  int receivedQty;
  String condition; // 'Baik' | 'Kurang' | 'Rusak Sebagian'
  String status; // 'Diterima' | 'Dikoreksi'
  String note;
  String correctionReason;
  String correctedAt;

  GrnRecord({
    this.id,
    this.prId,
    this.productId,
    this.warehouseId,
    this.supplierId,
    required this.code,
    required this.poCode,
    required this.deliveryNoteNo,
    required this.date,
    required this.receivedAt,
    required this.warehouse,
    required this.supplier,
    required this.courier,
    required this.receiver,
    required this.productName,
    required this.sku,
    this.category = 'Aksesoris Gadget',
    this.unit = 'Pcs',
    required this.poQty,
    int? originalQty,
    required this.receivedQty,
    this.condition = 'Baik',
    this.status = 'Diterima',
    this.note = 'Barang tiba lengkap dalam kondisi baik.',
    this.correctionReason = '',
    this.correctedAt = '',
  }) : originalQty = originalQty ?? receivedQty;

  bool get isCorrected => status == 'Dikoreksi';
  String get summaryLabel => '$productName (+$receivedQty $unit)';
}

/// ============================================================================
/// SIKLUS PEMBELIAN CONTROLLER - Sub-Modul Aktivitas (StockMaster WMS)
/// ============================================================================
/// Mengelola seluruh alur pembelian & penerimaan fisik khusus Role Gudang:
///   - Daftar PR & Daftar GRN terpadu (TANPA sub-tab Faktur Pembelian/Finance)
///   - Filter chip status GRN: `Semua` | `Diterima` | `Dikoreksi`
///   - Step 1: [BuatPrView]    -> Kirim Permintaan / Simpan Draf
///   - Step 2: [DetailPrView]  -> Proses Penerimaan Barang (GRN)
///   - Step 3: [BuatGrnView]   -> Simpan & Tambah Stok
///   - Step 4: [DetailGrnView] -> Koreksi Qty (modal blur, langsung terlihat!)
///
/// Catatan RBAC / Pemisahan Peran:
/// - Faktur Pembelian (harga modal/tagihan) merupakan ranah Role Finance,
///   sehingga sengaja tidak ditampilkan pada halaman Detail Penerimaan Gudang.
///
/// Integrasi Database (Offline-First Isar <-> Supabase):
/// - Offline (Isar) : `PurchaseRequestLocal`, `GoodsReceiptLocal`,
///   `GrnCorrectionLocal`, `InventoryLocal`, `InventoryLogLocal`, `StockBatchLocal`
/// - Online (Supabase) : `purchase_requests`, `pr_items`, `goods_receipt_notes`,
///   `grn_items`, `grn_corrections`, `inventory`, `inventory_logs`, `stock_batches`
/// ============================================================================
class SiklusPembelianController extends GetxController {
  // Filter pencarian & status GRN terpadu pada tab Siklus Pembelian
  final grnSearch = ''.obs;
  final grnStatusFilter = 'Semua'.obs; // 'Semua' | 'Diterima' | 'Dikoreksi'
  final isActionLoading = false.obs;
  final isSubmitting = false.obs;
  // Guard agar PR yang sudah punya GRN tidak dapat diproses ulang
  final hasGrnForActivePr = false.obs;
  String? _activePrCodeForGrn;

  // Opsi gudang & pemasok dinamis dari Isar (fallback demo saat widget test)
  final warehouseOptions = <String>['Gudang Utama', 'Cabang Selatan'].obs;
  final supplierOptions = <String>[
    'PT Sinar Elektronik Nusantara',
    'CV Tech Mandiri',
    'UD Prima Komponen',
    'PT Daya Listrik Utama',
  ].obs;

  // Fallback demo PR (otomatis terganti data Isar di perangkat)
  final purchaseRequests = <PrRecord>[
    PrRecord(
      code: 'PR2610-0001',
      poCode: 'PUR2610-0001',
      date: '19 Okt 2026',
      deliveryDate: '20 Okt 2026',
      requester: 'Rhiki Sulistiyo',
      warehouse: 'Gudang Utama',
      supplier: 'PT Sinar Elektronik Nusantara',
      status: 'Disetujui (PO)',
      note: 'Restok cepat Adaptor Charger 65W yang habis.',
      items: [
        PrItemLine(
          productName: 'Adaptor Charger 65W',
          sku: 'ELK-CHG-04',
          category: 'Aksesoris Gadget',
          qty: 50,
          unit: 'Pcs',
          note: 'Stok habis',
        ),
      ],
    ),
    PrRecord(
      code: 'PR2610-0002',
      date: '18 Okt 2026',
      deliveryDate: '22 Okt 2026',
      requester: 'Azmi Pratama',
      warehouse: 'Gudang Utama',
      supplier: 'UD Prima Komponen',
      status: 'Menunggu Persetujuan',
      note: 'Pengajuan restok Kabel LAN Cat6.',
      items: [
        PrItemLine(
          productName: 'Kabel LAN Cat6',
          sku: 'ELK-LAN-08',
          category: 'Kabel & Konektor',
          qty: 10,
          unit: 'Roll',
        ),
      ],
    ),
  ].obs;

  // TODO (Isar DB): Muat 1 daftar GRN terpadu dari collection `GoodsReceiptLocal`
  final grnList = <GrnRecord>[
    GrnRecord(
      code: 'RCV2610-0002',
      poCode: 'PUR2610-0001',
      deliveryNoteNo: 'SJ-PO-8821',
      date: '20 Okt 2026',
      receivedAt: '20 Okt 2026 10:30',
      warehouse: 'Gudang Utama',
      supplier: 'PT Sinar Elektronik Nusantara',
      courier: 'Kurir Internal',
      receiver: 'Rhiki Sulistiyo',
      productName: 'Speaker Bluetooth Mini',
      sku: 'ELK-SPK-01',
      category: 'Audio & Multimedia',
      unit: 'Unit',
      poQty: 20,
      receivedQty: 20,
      status: 'Diterima',
    ),
    GrnRecord(
      code: 'RCV2610-0001',
      poCode: 'PUR2610-0000',
      deliveryNoteNo: 'SJ-PO-8704',
      date: '10 Okt 2026',
      receivedAt: '10 Okt 2026 14:10',
      warehouse: 'Gudang Utama',
      supplier: 'UD Prima Komponen',
      courier: 'Ekspedisi Vendor',
      receiver: 'Rhiki Sulistiyo',
      productName: 'Kabel HDMI 2m',
      sku: 'ELK-HDM-05',
      category: 'Kabel & Konektor',
      unit: 'Pcs',
      poQty: 35,
      receivedQty: 35,
      status: 'Diterima',
    ),
    GrnRecord(
      code: 'RCV2609-0009',
      poCode: 'PUR2609-0014',
      deliveryNoteNo: 'SJ-PO-8590',
      date: '29 Sep 2026',
      receivedAt: '29 Sep 2026 09:45',
      warehouse: 'Cabang Selatan',
      supplier: 'CV Tech Mandiri',
      courier: 'Kurir Vendor',
      receiver: 'Azmi Pratama',
      productName: 'Mouse Wireless',
      sku: 'ELK-MSE-03',
      category: 'Periferal & Komputer',
      unit: 'Pcs',
      poQty: 50,
      originalQty: 50,
      receivedQty: 48,
      condition: 'Rusak Sebagian',
      status: 'Dikoreksi',
      note: '2 box kemasan penyok saat bongkar muat.',
      correctionReason: 'Kemasan penyok saat cek fisik di gudang.',
      correctedAt: '29 Sep 2026 11:15',
    ),
  ].obs;

  // Record aktif yang sedang dibuka di DetailPrView / DetailGrnView
  final Rxn<PrRecord> selectedPr = Rxn<PrRecord>();
  final Rxn<GrnRecord> selectedGrn = Rxn<GrnRecord>();

  // --- Form Controllers: Buat PR Baru ---
  final prNoDisplay = 'PR/202610-0002'.obs;
  final prDateC = TextEditingController(text: '19 Okt 2026');
  final prDeliveryDateC = TextEditingController(text: '20 Okt 2026');
  final prDateValue = DateTime(2026, 10, 19).obs;
  final prDeliveryDateValue = DateTime(2026, 10, 20).obs;
  final prLocation = 'Gudang Utama'.obs;
  final prSupplier = 'PT Sinar Elektronik Nusantara'.obs;
  final prSearchProductC = TextEditingController();
  final prProductQuery = ''.obs;
  final showPrCatalogPicker = false.obs;
  final prNoteC = TextEditingController();
  final prDraftItems = <PrItemLine>[].obs;
  final prAttachmentName = ''.obs;

  // --- Form Controllers: Buat GRN Baru ---
  String? _activePrIdForGrn;
  final grnPoRef = 'PUR2610-0001'.obs;
  final grnDateC = TextEditingController(text: '20 Okt 2026');
  final grnDateValue = DateTime(2026, 10, 20).obs;
  final grnLocation = 'Gudang Utama'.obs;
  final grnSupplier = 'PT Sinar Elektronik Nusantara'.obs;
  final grnDeliveryNoC = TextEditingController(text: 'SJ-PO-8821');
  final grnReceiverC = TextEditingController(text: 'Rhiki Sulistiyo');
  final grnNoteC = TextEditingController(
    text: 'Barang tiba lengkap dalam kondisi baik.',
  );
  final grnQtyC = TextEditingController(text: '50');
  final grnCondition = 'Baik'.obs;
  final grnPoQty = 50.obs;
  final grnProductId = ''.obs;
  final grnProductName = 'Adaptor Charger 65W'.obs;
  final grnProductSku = 'ELK-CHG-04'.obs;
  final grnProductUnit = 'Pcs'.obs;

  // Satuan elektronik terkunci sesuai keputusan final audit DB
  static const unitOptions = [
    'Unit',
    'Pcs',
    'Set',
    'Pack',
    'Box',
    'Dus',
    'Roll',
    'Meter',
  ];
  static const conditionOptions = ['Baik', 'Kurang', 'Rusak Sebagian'];
  static const grnFilterChips = ['Semua', 'Diterima', 'Dikoreksi'];

  // Getter daftar GRN terfilter sesuai chip status & kolom pencarian
  List<GrnRecord> get filteredGrnList {
    final q = grnSearch.value.trim().toLowerCase();
    final filter = grnStatusFilter.value;
    return grnList.where((g) {
      final matchFilter = filter == 'Semua' || g.status == filter;
      final matchQuery = q.isEmpty ||
          g.code.toLowerCase().contains(q) ||
          g.poCode.toLowerCase().contains(q) ||
          g.supplier.toLowerCase().contains(q) ||
          g.deliveryNoteNo.toLowerCase().contains(q) ||
          g.productName.toLowerCase().contains(q);
      return matchFilter && matchQuery;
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

  /// Memuat master gudang/pemasok serta daftar PR & GRN dari Isar lokal.
  Future<void> loadFromIsar() async {
    if (!PurchaseCycleRepository.hasLocalData) return;

    final whs = await MasterRepository.getWarehouses();
    if (whs.isNotEmpty) {
      final whNames = whs.map((w) => w.namaGudang).toList();
      warehouseOptions.assignAll(whNames);
      if (!whNames.contains(prLocation.value)) prLocation.value = whNames.first;
      if (!whNames.contains(grnLocation.value)) {
        grnLocation.value = whNames.first;
      }
    }

    final sups = await MasterRepository.getSuppliers();
    if (sups.isNotEmpty) {
      final supNames = sups.map((s) => s.namaPemasok).toList();
      supplierOptions.assignAll(supNames);
      if (!supNames.contains(prSupplier.value)) {
        prSupplier.value = supNames.first;
      }
      if (!supNames.contains(grnSupplier.value)) {
        grnSupplier.value = supNames.first;
      }
    }

    final cachedOfficer = await AuthRepository.loadCachedOfficer();
    if (cachedOfficer != null && grnReceiverC.text.trim().isEmpty) {
      grnReceiverC.text = cachedOfficer.officer.namaLengkap;
    }

    final bundle = await PurchaseCycleRepository.loadLists();
    purchaseRequests.assignAll(bundle.prs);
    grnList.assignAll(bundle.grns);
    if (selectedPr.value?.id != null) {
      final updatedPr =
          bundle.prs.firstWhereOrNull((p) => p.id == selectedPr.value!.id);
      if (updatedPr != null) selectedPr.value = updatedPr;
    }
    if (selectedGrn.value?.id != null) {
      final updatedGrn =
          bundle.grns.firstWhereOrNull((g) => g.id == selectedGrn.value!.id);
      if (updatedGrn != null) selectedGrn.value = updatedGrn;
    }
    debugPrint(
      '[SiklusPembelianController] loadFromIsar -> '
      'pr=${bundle.prs.length}, grn=${bundle.grns.length}',
    );
  }

  @override
  void onClose() {
    prDateC.dispose();
    prDeliveryDateC.dispose();
    prSearchProductC.dispose();
    prNoteC.dispose();
    grnDateC.dispose();
    grnDeliveryNoC.dispose();
    grnReceiverC.dispose();
    grnNoteC.dispose();
    grnQtyC.dispose();
    super.onClose();
  }

  String formatIndoDate(DateTime d) => SalesCycleRepository.formatShortDate(d);

  String get prDateLabel => formatIndoDate(prDateValue.value);
  String get prDeliveryDateLabel => formatIndoDate(prDeliveryDateValue.value);
  String get grnDateLabel => formatIndoDate(grnDateValue.value);

  // Pilih tanggal via kalender (showDatePicker) tanpa ketik manual
  Future<DateTime?> _openEmeraldDatePicker(
    BuildContext context, {
    required DateTime initialDate,
    required String helpText,
  }) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
      helpText: helpText,
      cancelText: 'Batal',
      confirmText: 'Pilih',
      builder: (ctx, child) => Theme(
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
      ),
    );
  }

  // Kalender untuk Tanggal PR & Tanggal Pengiriman PR (tanpa input manual)
  Future<void> pickPrDate(
    BuildContext context, {
    required bool isDelivery,
  }) async {
    final picked = await _openEmeraldDatePicker(
      context,
      initialDate: isDelivery ? prDeliveryDateValue.value : prDateValue.value,
      helpText: isDelivery ? 'Pilih Tanggal Pengiriman' : 'Pilih Tanggal PR',
    );
    if (picked == null) return;
    final formatted = formatIndoDate(picked);
    if (isDelivery) {
      prDeliveryDateValue.value = picked;
      prDeliveryDateC.text = formatted;
    } else {
      prDateValue.value = picked;
      prDateC.text = formatted;
    }
  }

  // Kalender untuk Tanggal Terima GRN (tanpa input manual)
  Future<void> pickGrnDate(BuildContext context) async {
    final picked = await _openEmeraldDatePicker(
      context,
      initialDate: grnDateValue.value,
      helpText: 'Pilih Tanggal Terima Barang',
    );
    if (picked == null) return;
    grnDateValue.value = picked;
    grnDateC.text = formatIndoDate(picked);
  }

  // Ambil katalog produk dari StokProdukController agar sinkron dengan Master Produk
  // TODO (Isar + Supabase): Ganti dengan query live `isar.products` (LIKE nama / SKU)
  List<ProdukItem> get catalogProducts {
    if (!Get.isRegistered<StokProdukController>()) {
      Get.put(StokProdukController(), permanent: false);
    }
    return Get.find<StokProdukController>().products;
  }

  // Hasil filter pencarian produk pada form Buat PR berdasarkan Nama / SKU
  List<ProdukItem> get filteredPrCatalog {
    final q = prProductQuery.value.trim().toLowerCase();
    final list = catalogProducts;
    if (q.isEmpty) return list;
    return list
        .where((p) =>
            p.name.toLowerCase().contains(q) ||
            p.sku.toLowerCase().contains(q))
        .toList();
  }

  /// Menjalankan aksi simpan/transisi dengan overlay loading blur singkat
  /// (seragam dengan alur Siklus Penjualan) dan mencegah klik ganda.
  Future<void> _runWithLoading(Future<void> Function() task) async {
    if (isActionLoading.value) return;
    isActionLoading.value = true;
    try {
      if (!Get.testMode) {
        await Future.delayed(const Duration(milliseconds: 350));
      }
      await task();
    } finally {
      isActionLoading.value = false;
    }
  }

  // Pull-to-refresh daftar PR & GRN dari Supabase lalu muat ulang Isar
  Future<void> refreshPurchaseData() async {
    debugPrint('[SiklusPembelianController][BUTTON] Pull-to-refresh Siklus Pembelian');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    } else {
      await Future.delayed(const Duration(milliseconds: 300));
    }
    await loadFromIsar();
    purchaseRequests.refresh();
    grnList.refresh();
  }

  // --- Navigasi & Aksi Permintaan Pembelian (PR) ---
  Future<void> startNewPr({String? prefillSupplier}) async {
    final nextNum = (purchaseRequests.length + 1).toString().padLeft(4, '0');
    final now = DateTime.now();
    final hasDb = PurchaseCycleRepository.hasLocalData;
    prNoDisplay.value = hasDb
        ? 'OTOMATIS (PR-...)'
        : 'PR/202610-$nextNum';
    prLocation.value = warehouseOptions.first;
    if (prefillSupplier != null && supplierOptions.contains(prefillSupplier)) {
      prSupplier.value = prefillSupplier;
    } else if (!supplierOptions.contains(prSupplier.value)) {
      prSupplier.value = supplierOptions.first;
    }
    prDateValue.value = hasDb
        ? DateTime(now.year, now.month, now.day)
        : DateTime(2026, 10, 19);
    prDateC.text = formatIndoDate(prDateValue.value);
    prDeliveryDateValue.value = hasDb
        ? DateTime(now.year, now.month, now.day).add(const Duration(days: 1))
        : DateTime(2026, 10, 20);
    prDeliveryDateC.text = formatIndoDate(prDeliveryDateValue.value);
    prSearchProductC.clear();
    prProductQuery.value = '';
    showPrCatalogPicker.value = hasDb;
    prNoteC.text = prefillSupplier != null
        ? 'Pengajuan restok ke pemasok $prefillSupplier.'
        : '';
    prAttachmentName.value = '';
    if (hasDb) {
      prDraftItems.clear();
    } else {
      prDraftItems.assignAll([
        PrItemLine(
          productName: 'Adaptor Charger 65W',
          sku: 'ELK-CHG-04',
          category: 'Aksesoris Gadget',
          qty: 50,
          unit: 'Pcs',
          note: 'Stok habis',
        ),
      ]);
    }
    Get.toNamed(Routes.BUAT_PR);
  }

  // Tambahkan produk hasil pencarian ke Daftar Barang PR (cegah duplikat SKU)
  void addProductToPrDraft(ProdukItem product) {
    final existing = prDraftItems.firstWhereOrNull(
      (e) => e.sku.toLowerCase() == product.sku.toLowerCase(),
    );
    if (existing != null) {
      existing.qty += 1;
      prDraftItems.refresh();
      Get.snackbar(
        'Jumlah Diperbarui',
        '${product.name} sudah ada di daftar (+1 ${product.unit}).',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    prDraftItems.add(
      PrItemLine(
        productId: product.id,
        productName: product.name,
        sku: product.sku,
        category: product.category,
        qty: 10,
        unit: unitOptions.contains(product.unit) ? product.unit : 'Pcs',
      ),
    );
    prSearchProductC.clear();
    prProductQuery.value = '';
    showPrCatalogPicker.value = false;
  }

  void togglePrCatalogPicker() {
    showPrCatalogPicker.value = !showPrCatalogPicker.value;
  }

  void removePrDraftItem(int index) {
    if (PurchaseCycleRepository.hasLocalData) {
      if (index >= 0 && index < prDraftItems.length) {
        prDraftItems.removeAt(index);
      }
      return;
    }
    if (prDraftItems.length <= 1) return;
    prDraftItems.removeAt(index);
  }

  Future<void> submitPr({required bool isDraft}) async {
    if (isSubmitting.value) return;
    if (prDraftItems.isEmpty) {
      Get.snackbar(
        'Daftar Barang Kosong',
        'Tambahkan minimal 1 produk yang akan diajukan restok.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    if (prDraftItems.any((e) => e.qty <= 0)) {
      Get.snackbar(
        'Qty Tidak Valid',
        'Pastikan jumlah setiap barang PR lebih dari 0.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isSubmitting.value = true;
    try {
      String? savedCode;
      bool pushed = false;
      bool failedDb = false;

      await _runWithLoading(() async {
        if (PurchaseCycleRepository.hasLocalData) {
          final res = await PurchaseCycleRepository.savePr(
            tanggalPr: prDateValue.value,
            tanggalPengiriman: prDeliveryDateValue.value,
            warehouseName: prLocation.value,
            supplierName: prSupplier.value,
            catatan: prNoteC.text,
            lampiranFile: prAttachmentName.value,
            isDraft: isDraft,
            items: prDraftItems,
          );
          if (res.record == null) {
            failedDb = true;
            return;
          }
          await loadFromIsar();
          selectedPr.value = res.record;
          savedCode = res.record!.code;
          pushed = res.pushed;
          return;
        }

        // Fallback mode demo / widget test
        final nextNum = (purchaseRequests.length + 1).toString().padLeft(4, '0');
        final newPr = PrRecord(
          code: 'PR2610-$nextNum',
          date: prDateC.text.trim().isEmpty ? '19 Okt 2026' : prDateC.text.trim(),
          deliveryDate: prDeliveryDateC.text.trim().isEmpty
              ? '20 Okt 2026'
              : prDeliveryDateC.text.trim(),
          requester: 'Rhiki Sulistiyo',
          warehouse: prLocation.value,
          supplier: prSupplier.value,
          status: isDraft ? 'Draf' : 'Menunggu Persetujuan',
          note: prNoteC.text.trim(),
          items: prDraftItems
              .map((e) => PrItemLine(
                    productId: e.productId,
                    productName: e.productName,
                    sku: e.sku,
                    category: e.category,
                    qty: e.qty,
                    unit: e.unit,
                    note: e.note,
                  ))
              .toList(),
        );
        purchaseRequests.insert(0, newPr);
        selectedPr.value = newPr;
        savedCode = newPr.code;
      });

      if (failedDb || savedCode == null) {
        Get.snackbar(
          'Gagal Menyimpan PR',
          'Pastikan data gudang dan produk tersedia di perangkat.',
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
        );
        return;
      }

      // Setelah animasi loading selesai, kembali ke halaman depan Siklus Pembelian
      Get.back();
      if (isDraft) {
        Get.snackbar(
          'Draf PR Disimpan',
          PurchaseCycleRepository.hasLocalData
              ? (pushed
                  ? '$savedCode disimpan sebagai draf di Supabase.'
                  : '$savedCode disimpan sebagai draf lokal (antrean sync).')
              : '$savedCode disimpan sebagai draf lokal (Isar).',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
        );
      } else {
        Get.snackbar(
          'Menunggu Persetujuan',
          'PR $savedCode berhasil dikirim. Mohon menunggu persetujuan Manager/Procurement menjadi PO.',
          snackPosition: SnackPosition.TOP,
          backgroundColor: const Color(0xFFFFF7EB),
          colorText: const Color(0xFF92400E),
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 3),
        );
      }
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> openPrDetail(PrRecord pr) async {
    selectedPr.value = pr;
    hasGrnForActivePr.value = false;
    if (PurchaseCycleRepository.hasLocalData) {
      hasGrnForActivePr.value =
          await PurchaseCycleRepository.hasGrnForPr(pr.id);
    } else {
      hasGrnForActivePr.value =
          (pr.id != null && grnList.any((g) => g.prId == pr.id)) ||
              (pr.items.isNotEmpty &&
                  pr.items.every((e) => e.remainingQty <= 0));
    }
    Get.toNamed(Routes.DETAIL_PR);
  }

  // --- Navigasi & Aksi Penerimaan Barang (GRN) ---
  /// Membuka form GRN hanya dari PR `Disetujui (PO)` yang belum punya GRN.
  Future<void> startNewGrn({required PrRecord fromPr}) async {
    if (isSubmitting.value || isActionLoading.value) return;
    if (!fromPr.isApproved) {
      Get.snackbar(
        'Menunggu Persetujuan',
        'PR ${fromPr.code} masih berstatus "${fromPr.status}". Mohon menunggu persetujuan lebih lanjut hingga PO terbit sebelum memproses penerimaan barang (GRN).',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFFFF7EB),
        colorText: const Color(0xFF92400E),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      );
      return;
    }

    final alreadyHasGrn = PurchaseCycleRepository.hasLocalData
        ? await PurchaseCycleRepository.hasGrnForPr(fromPr.id)
        : ((fromPr.id != null && grnList.any((g) => g.prId == fromPr.id)) ||
            (fromPr.items.isNotEmpty &&
                fromPr.items.every((e) => e.remainingQty <= 0)));
    if (alreadyHasGrn) {
      hasGrnForActivePr.value = true;
      Get.snackbar(
        'GRN Sudah Diterbitkan',
        'PR ${fromPr.code} sudah memiliki Penerimaan Barang (GRN) dan tidak dapat diproses ulang.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (fromPr.items.isEmpty) {
      Get.snackbar(
        'Item PR Kosong',
        'Dokumen PR ${fromPr.code} tidak memiliki daftar barang untuk diterima.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    await _runWithLoading(() async {
      final hasDb = PurchaseCycleRepository.hasLocalData;
      final now = DateTime.now();
      _activePrIdForGrn = fromPr.id;
      _activePrCodeForGrn = fromPr.code;
      grnDateValue.value = hasDb
          ? DateTime(now.year, now.month, now.day)
          : DateTime(2026, 10, 20);
      grnDateC.text = formatIndoDate(grnDateValue.value);

      if (hasDb) {
        final cachedOfficer = await AuthRepository.loadCachedOfficer();
        if (cachedOfficer != null) {
          grnReceiverC.text = cachedOfficer.officer.namaLengkap;
        }
      }

      final first = fromPr.items.first;
      final defaultQty =
          first.remainingQty > 0 ? first.remainingQty : first.qty;
      grnPoRef.value = fromPr.poCode.isNotEmpty
          ? fromPr.poCode
          : (hasDb ? 'PO-${fromPr.code}' : 'PUR2610-0001');
      grnLocation.value = warehouseOptions.contains(fromPr.warehouse)
          ? fromPr.warehouse
          : warehouseOptions.first;
      grnSupplier.value = supplierOptions.contains(fromPr.supplier)
          ? fromPr.supplier
          : supplierOptions.first;
      grnProductId.value = first.productId ?? '';
      grnProductName.value = first.productName;
      grnProductSku.value = first.sku;
      grnProductUnit.value = first.unit;
      grnPoQty.value = defaultQty;
      grnQtyC.text = '$defaultQty';
      grnDeliveryNoC.text = hasDb
          ? 'SJ-${now.millisecondsSinceEpoch.toString().substring(7)}'
          : 'SJ-PO-8821';
      grnNoteC.text = 'Barang tiba lengkap dalam kondisi baik.';
      grnCondition.value = 'Baik';
      Get.toNamed(Routes.BUAT_GRN);
    });
  }

  Future<void> submitGrn() async {
    if (isSubmitting.value || isActionLoading.value) return;
    final qty = int.tryParse(grnQtyC.text.trim()) ?? 0;
    if (qty <= 0) {
      Get.snackbar(
        'Qty Diterima Tidak Valid',
        'Masukkan jumlah barang diterima lebih dari 0.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    if (grnDeliveryNoC.text.trim().isEmpty) {
      Get.snackbar(
        'No. Surat Jalan Kosong',
        'Mohon isi nomor surat jalan dari pemasok.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    if (grnReceiverC.text.trim().isEmpty) {
      Get.snackbar(
        'Nama Penerima Kosong',
        'Mohon isi nama petugas penerima barang.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    // Cegah double-GRN & penambahan stok ulang sebelum mulai transaksi simpan
    if (PurchaseCycleRepository.hasLocalData &&
        await PurchaseCycleRepository.hasGrnForPr(_activePrIdForGrn)) {
      hasGrnForActivePr.value = true;
      Get.snackbar(
        'GRN Sudah Diterbitkan',
        'Dokumen PR ini sudah diproses menjadi GRN. Stok tidak ditambahkan ulang.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      await _reloadAllRelatedViews();
      return;
    }

    isSubmitting.value = true;
    try {
      bool failedDb = false;
      GrnRecord? savedGrn;
      bool pushed = false;

      await _runWithLoading(() async {
        if (PurchaseCycleRepository.hasLocalData) {
          final res = await PurchaseCycleRepository.submitGrn(
            prId: _activePrIdForGrn,
            poCode: grnPoRef.value,
            tanggalTerima: grnDateValue.value,
            warehouseName: grnLocation.value,
            supplierName: grnSupplier.value,
            noSuratJalan: grnDeliveryNoC.text,
            receiverName: grnReceiverC.text,
            productIdOrEmpty: grnProductId.value,
            productName: grnProductName.value,
            sku: grnProductSku.value,
            unit: grnProductUnit.value,
            qtyPo: grnPoQty.value,
            qtyDiterima: qty,
            conditionLabel: grnCondition.value,
            catatan: grnNoteC.text,
          );
          if (res.record == null) {
            failedDb = true;
            return;
          }
          savedGrn = res.record;
          pushed = res.pushed;
          hasGrnForActivePr.value = true;
          selectedGrn.value = res.record;
          await _reloadAllRelatedViews();
          return;
        }

        // Fallback mode demo / widget test
        final nextNum = (grnList.length + 1).toString().padLeft(4, '0');
        final newGrn = GrnRecord(
          prId: _activePrCodeForGrn,
          code: 'RCV2610-$nextNum',
          poCode: grnPoRef.value,
          deliveryNoteNo: grnDeliveryNoC.text.trim(),
          date:
              grnDateC.text.trim().isEmpty ? '20 Okt 2026' : grnDateC.text.trim(),
          receivedAt: '${grnDateC.text.trim()} 10:30',
          warehouse: grnLocation.value,
          supplier: grnSupplier.value,
          courier: 'Kurir Internal',
          receiver: grnReceiverC.text.trim(),
          productName: grnProductName.value,
          sku: grnProductSku.value,
          unit: grnProductUnit.value,
          poQty: grnPoQty.value,
          receivedQty: qty,
          condition: grnCondition.value,
          status: 'Diterima',
          note: grnNoteC.text.trim(),
        );
        grnList.insert(0, newGrn);
        if (_activePrCodeForGrn != null) {
          purchaseRequests.removeWhere((p) => p.code == _activePrCodeForGrn);
        }
        hasGrnForActivePr.value = true;
        selectedGrn.value = newGrn;
        savedGrn = newGrn;
      });

      if (failedDb || savedGrn == null) {
        Get.snackbar(
          'Gagal Menyimpan GRN',
          'Pastikan PR belum pernah diproses dan data pemasok/gudang/rak/produk lengkap.',
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(16),
        );
        return;
      }

      // Langsung kembali ke tab Siklus Pembelian (tidak redirect otomatis ke DetailGrnView)
      finishAndReturn();
      Get.snackbar(
        'Penerimaan Barang Disimpan',
        PurchaseCycleRepository.hasLocalData
            ? 'GRN ${savedGrn!.code} tersimpan${pushed ? " di Supabase" : " lokal (antrean sync)"} & stok ${savedGrn!.productName} bertambah +$qty ${savedGrn!.unit}.'
            : 'GRN ${savedGrn!.code} tersimpan & stok ${savedGrn!.productName} bertambah +$qty ${savedGrn!.unit}.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: const Color(0xFFE6F4EE),
        colorText: const Color(0xFF0B4A3B),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Kembali langsung ke daftar utama Siklus Pembelian setelah GRN selesai.
  void finishAndReturn() {
    Get.until((route) => route.settings.name == Routes.AKTIVITAS || route.isFirst);
  }

  void openGrnDetail(GrnRecord grn) {
    selectedGrn.value = grn;
    Get.toNamed(Routes.DETAIL_GRN);
  }

  /// Menerapkan Koreksi Qty & kondisi pada GRN (audit immutable + selisih stok).
  Future<bool> applyGrnCorrection({
    required GrnRecord grn,
    required int correctedQty,
    String? conditionLabel,
    required String reason,
  }) async {
    if (isSubmitting.value) return false;
    final nextCondition = conditionLabel ?? grn.condition;
    if (correctedQty == grn.receivedQty && nextCondition == grn.condition) {
      Get.snackbar(
        'Tidak Ada Perubahan',
        'Ubah jumlah atau kondisi barang terlebih dahulu sebelum menyimpan koreksi.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return false;
    }

    isSubmitting.value = true;
    try {
      if (PurchaseCycleRepository.hasLocalData && grn.id != null) {
        final res = await PurchaseCycleRepository.applyGrnCorrection(
          grn: grn,
          correctedQty: correctedQty,
          conditionLabel: nextCondition,
          reason: reason,
        );
        if (!res.ok) return false;
        grn.receivedQty = correctedQty;
        grn.condition = nextCondition;
        grn.status = 'Dikoreksi';
        grn.correctionReason = reason.trim();
        grn.correctedAt = res.correctedAtLabel;
        await _reloadAllRelatedViews();
        selectedGrn.refresh();
        grnList.refresh();
        return true;
      }

      grn.receivedQty = correctedQty;
      grn.condition = nextCondition;
      grn.status = 'Dikoreksi';
      grn.correctionReason = reason.trim();
      grn.correctedAt = 'Baru saja';
      selectedGrn.refresh();
      grnList.refresh();
      return true;
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> _reloadAllRelatedViews() async {
    await loadFromIsar();
    if (Get.isRegistered<StokProdukController>()) {
      await Get.find<StokProdukController>().loadFromIsar();
    }
    if (Get.isRegistered<PersediaanController>()) {
      await Get.find<PersediaanController>().loadSummaryFromIsar();
    }
    if (Get.isRegistered<LaporanStokController>()) {
      await Get.find<LaporanStokController>().loadFromIsar();
    }
    if (Get.isRegistered<PemasokController>()) {
      await Get.find<PemasokController>().loadFromIsar();
    }
  }
}
