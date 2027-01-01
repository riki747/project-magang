import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../data/repositories/product_repository.dart';
import '../../../../data/sync/sync_engine.dart';
import '../../../../routes/app_pages.dart';
import '../../../theme/theme_service.dart';
import '../../controllers/persediaan_controller.dart';

class LokasiStokItem {
  final String? inventoryId;
  final String? warehouseId;
  final String? rackId;
  final String name;
  final String type; // 'Gudang' | 'Toko / Cabang'
  final String rack;
  int stock;
  final int maxCapacity;

  LokasiStokItem({
    this.inventoryId,
    this.warehouseId,
    this.rackId,
    required this.name,
    required this.type,
    required this.rack,
    required this.stock,
    required this.maxCapacity,
  });
}

class StokRiwayatItem {
  final String title;
  final String category; // 'Masuk' | 'Keluar' | 'Penyesuaian'
  final String deltaLabel;
  final String routeInfo;
  final String note;
  final String stockFlow;
  final String officer;

  const StokRiwayatItem({
    required this.title,
    required this.category,
    required this.deltaLabel,
    required this.routeInfo,
    required this.note,
    required this.stockFlow,
    required this.officer,
  });
}

class PrintQueueItem {
  final String name;
  final String sku;
  int qty;

  PrintQueueItem({required this.name, required this.sku, required this.qty});
}

class ProdukItem {
  final String id;
  String name;
  String sku;
  String barcode;
  String category;
  String brand;
  String unit;
  String taxLabel;
  String typeLabel;
  String defaultRack;
  String supplier;
  int minStock;
  int buyPrice;
  int sellPrice;
  String description;
  String photoPath;
  bool isActive;
  final List<LokasiStokItem> locations;

  ProdukItem({
    required this.id,
    required this.name,
    required this.sku,
    this.barcode = '',
    required this.category,
    this.brand = 'SoundMax',
    required this.unit,
    this.taxLabel = 'PPN Eksklusif 11%',
    this.typeLabel = 'Standar',
    this.defaultRack = 'Rak A-01',
    this.supplier = 'PT Sinar Elektronik Nusantara',
    this.minStock = 10,
    this.buyPrice = 0, // Disembunyikan dari UI Role Gudang
    this.sellPrice = 0,
    this.description =
        'Produk elektronik bergaransi resmi, simpan di area kering Gudang Utama.',
    this.photoPath = '',
    this.isActive = true,
    required this.locations,
  });

  int get totalStock => locations.fold(0, (sum, e) => sum + e.stock);
}

/// ============================================================================
/// STOK PRODUK CONTROLLER - Isar Offline-First + Sync `v_products_gudang`
/// ============================================================================
/// - Pull dari Supabase via view `v_products_gudang` (bebas kolom harga).
/// - Write `products` TIDAK menyertakan `harga_beli`/`harga_jual`.
/// - Penyesuaian stok manual memanggil `apply_stock_mutation` (idempoten via
///   `p_log_id`) saat online atau mengantrekan ke `SyncQueueLocal` saat offline.
/// ============================================================================
class StokProdukController extends GetxController {
  final searchQuery = ''.obs;
  final trashSearchQuery = ''.obs;
  final activeFilter = 'Semua'.obs;
  final selectedCategoryFilter = 'Semua Kategori'.obs;

  final detailTab = 0.obs;
  final historyFilter = 'Semua'.obs;
  final selectedLabelSize = '40×30 mm'.obs;
  final printerName = 'Printer Thermal 58mm • Terhubung'.obs;

  final Rxn<ProdukItem> selectedProduct = Rxn<ProdukItem>();

  final _picker = ImagePicker();
  final isEditMode = false.obs;
  final formPhotoPath = ''.obs;
  final nameC = TextEditingController();
  final skuC = TextEditingController();
  final barcodeC = TextEditingController();
  final descC = TextEditingController();
  final taxPercentC = TextEditingController(text: '11');
  final minStockC = TextEditingController(text: '10');
  final posMinC = TextEditingController(text: '1');
  final posMaxC = TextEditingController(text: '50');
  final b2bMinC = TextEditingController(text: '10');
  final b2bMaxC = TextEditingController(text: '500');

  final formCategory = RxnString();
  final formBrand = RxnString();
  final formTaxType = 'Pajak Eksklusif'.obs;
  final formUnit = RxnString();

  // Pemetaan gudang/cabang menggunakan `default_rack` agar form ringan
  final formLocations = <Map<String, dynamic>>[
    {'name': 'Gudang Utama', 'type': 'Gudang', 'checked': true, 'init': '0', 'max': '500'},
    {'name': 'Cabang Selatan', 'type': 'Toko / Cabang', 'checked': false, 'init': '0', 'max': '200'},
    {'name': 'Gudang Cadangan Timur', 'type': 'Gudang', 'checked': false, 'init': '0', 'max': '300'},
  ].obs;

  static const categories = [
    'Semua Kategori',
    'Audio & Multimedia',
    'Periferal & Komputer',
    'Kabel & Konektor',
    'Kelistrikan & Lampu',
    'Aksesoris Gadget',
    'Jasa Perakitan & Packing',
  ];
  static const brands = [
    'SoundMax',
    'KeyPro',
    'VoltFast',
    'LinkCore',
    'LumenTech',
    'DayaMax',
  ];
  static const units = [
    'Unit',
    'Pcs',
    'Set',
    'Pack',
    'Box',
    'Dus',
    'Roll',
    'Meter',
  ];
  static const labelSizes = [
    '33×15 mm',
    '40×30 mm',
    '50×30 mm',
    '58 mm Roll',
    'A4 (40 Label)',
  ];

  // Fallback demo Elektronik (otomatis terganti data Isar setelah initial pull)
  final products = <ProdukItem>[
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000001',
      name: 'Speaker Bluetooth Mini',
      sku: 'ELK-SPK-01',
      barcode: '8991001000011',
      category: 'Audio & Multimedia',
      brand: 'SoundMax',
      unit: 'Unit',
      defaultRack: 'Rak A-02',
      supplier: 'PT Sinar Elektronik Nusantara',
      minStock: 10,
      description: 'Speaker bluetooth portabel 10W dengan baterai tahan 8 jam.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak A-02',
            stock: 45,
            maxCapacity: 500),
        LokasiStokItem(
            name: 'Cabang Selatan',
            type: 'Toko / Cabang',
            rack: 'Rak D-01',
            stock: 15,
            maxCapacity: 200),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000002',
      name: 'Keyboard Mekanikal',
      sku: 'ELK-KBD-02',
      barcode: '8991001000028',
      category: 'Periferal & Komputer',
      brand: 'KeyPro',
      unit: 'Unit',
      defaultRack: 'Rak A-01',
      supplier: 'CV Tech Mandiri',
      minStock: 10,
      description: 'Keyboard mekanikal 87 tombol switch tactile RGB.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak A-01',
            stock: 30,
            maxCapacity: 300),
        LokasiStokItem(
            name: 'Cabang Selatan',
            type: 'Toko / Cabang',
            rack: 'Rak D-01',
            stock: 6,
            maxCapacity: 100),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000003',
      name: 'Mouse Wireless',
      sku: 'ELK-MSE-03',
      barcode: '8991001000035',
      category: 'Periferal & Komputer',
      brand: 'KeyPro',
      unit: 'Pcs',
      defaultRack: 'Rak A-01',
      supplier: 'CV Tech Mandiri',
      minStock: 15,
      description: 'Mouse wireless ergonomis 2.4GHz dengan receiver nano USB.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak A-01',
            stock: 4,
            maxCapacity: 400),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000004',
      name: 'Adaptor Charger 65W',
      sku: 'ELK-CHG-04',
      barcode: '8991001000042',
      category: 'Aksesoris Gadget',
      brand: 'VoltFast',
      unit: 'Pcs',
      defaultRack: 'Rak A-02',
      supplier: 'PT Sinar Elektronik Nusantara',
      minStock: 10,
      description: 'Adaptor charger GaN 65W USB-C Power Delivery.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak A-02',
            stock: 0,
            maxCapacity: 300),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000005',
      name: 'Kabel HDMI 2m',
      sku: 'ELK-HDM-05',
      barcode: '8991001000059',
      category: 'Kabel & Konektor',
      brand: 'LinkCore',
      unit: 'Pcs',
      defaultRack: 'Rak C-01',
      supplier: 'UD Prima Komponen',
      minStock: 15,
      description: 'Kabel HDMI 2.0 braided panjang 2 meter dukung 4K 60Hz.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak C-01',
            stock: 32,
            maxCapacity: 600),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000006',
      name: 'Lampu LED 12W',
      sku: 'ELK-LMP-06',
      barcode: '8991001000066',
      category: 'Kelistrikan & Lampu',
      brand: 'LumenTech',
      unit: 'Box',
      defaultRack: 'Rak B-01',
      supplier: 'PT Daya Listrik Utama',
      minStock: 20,
      description: 'Lampu LED hemat energi 12W putih dingin isi 1 box.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak B-01',
            stock: 60,
            maxCapacity: 800),
        LokasiStokItem(
            name: 'Cabang Selatan',
            type: 'Toko / Cabang',
            rack: 'Rak D-02',
            stock: 20,
            maxCapacity: 200),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000007',
      name: 'Powerbank 10000mAh',
      sku: 'ELK-PWB-07',
      barcode: '8991001000073',
      category: 'Aksesoris Gadget',
      brand: 'VoltFast',
      unit: 'Unit',
      defaultRack: 'Rak A-02',
      supplier: 'PT Sinar Elektronik Nusantara',
      minStock: 12,
      description: 'Powerbank tipis 10000mAh dual output fast charging.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak A-02',
            stock: 8,
            maxCapacity: 250),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000008',
      name: 'Kabel LAN Cat6',
      sku: 'ELK-LAN-08',
      barcode: '8991001000080',
      category: 'Kabel & Konektor',
      brand: 'LinkCore',
      unit: 'Roll',
      defaultRack: 'Rak C-01',
      supplier: 'UD Prima Komponen',
      minStock: 5,
      description: 'Kabel jaringan LAN UTP Cat6 100 meter per roll.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak C-01',
            stock: 0,
            maxCapacity: 150),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000009',
      name: 'Baterai Alkaline AA',
      sku: 'ELK-BAT-09',
      barcode: '8991001000097',
      category: 'Kelistrikan & Lampu',
      brand: 'DayaMax',
      unit: 'Pack',
      defaultRack: 'Rak B-01',
      supplier: 'PT Daya Listrik Utama',
      minStock: 25,
      description: 'Baterai alkaline ukuran AA tahan lama isi 4 pcs per pack.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak B-01',
            stock: 140,
            maxCapacity: 1000),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000010',
      name: 'Stop Kontak 4 Lubang',
      sku: 'ELK-STK-10',
      barcode: '8991001000103',
      category: 'Kelistrikan & Lampu',
      brand: 'DayaMax',
      unit: 'Set',
      defaultRack: 'Rak B-01',
      supplier: 'PT Daya Listrik Utama',
      minStock: 10,
      description: 'Stop kontak 4 lubang dengan saklar indikator dan kabel 3m.',
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak B-01',
            stock: 28,
            maxCapacity: 300),
      ],
    ),
  ].obs;

  final deletedProducts = <ProdukItem>[
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000091',
      name: 'Kabel Audio AUX 1m',
      sku: 'ELK-AUX-91',
      barcode: '8991001000912',
      category: 'Kabel & Konektor',
      brand: 'LinkCore',
      unit: 'Pcs',
      isActive: false,
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak C-01',
            stock: 0,
            maxCapacity: 300),
      ],
    ),
    ProdukItem(
      id: '66666666-6666-4666-8666-000000000092',
      name: 'Headset Kabel Studio',
      sku: 'ELK-HDS-92',
      barcode: '8991001000929',
      category: 'Audio & Multimedia',
      brand: 'SoundMax',
      unit: 'Unit',
      isActive: false,
      locations: [
        LokasiStokItem(
            name: 'Gudang Utama',
            type: 'Gudang',
            rack: 'Rak A-02',
            stock: 0,
            maxCapacity: 200),
      ],
    ),
  ].obs;

  final historyList = <StokRiwayatItem>[
    const StokRiwayatItem(
      title: 'Penerimaan Barang (GRN)',
      category: 'Masuk',
      deltaLabel: '+20 Unit',
      routeInfo: 'Gudang Utama • 19 Okt 2026, 09:30',
      note: 'Restok dari PT Sinar Elektronik Nusantara (RCV2610-0002)',
      stockFlow: 'Stok: 25 → 45 Unit',
      officer: 'Oleh: Rhiki S.',
    ),
    const StokRiwayatItem(
      title: 'Pengepakan & Pengiriman',
      category: 'Keluar',
      deltaLabel: '-10 Unit',
      routeInfo: 'Cabang Selatan • 17 Okt 2026, 15:12',
      note: 'Pengepakan Faktur INV2610-0005',
      stockFlow: 'Stok: 35 → 25 Unit',
      officer: 'Oleh: Rhiki S.',
    ),
    const StokRiwayatItem(
      title: 'Penyesuaian Stok',
      category: 'Penyesuaian',
      deltaLabel: '+2 Unit',
      routeInfo: 'Gudang Utama • 14 Okt 2026, 11:05',
      note: 'Koreksi hasil opname mingguan Rak A-02',
      stockFlow: 'Stok: 33 → 35 Unit',
      officer: 'Oleh: Rhiki S.',
    ),
    const StokRiwayatItem(
      title: 'Transfer Antar Lokasi',
      category: 'Keluar',
      deltaLabel: '-5 Unit',
      routeInfo: 'Gudang Utama → Cabang Selatan • 11 Okt 2026, 14:20',
      note: 'Mutasi stok antar gudang/cabang',
      stockFlow: 'Stok: 38 → 33 Unit',
      officer: 'Oleh: Rhiki S.',
    ),
  ].obs;

  final printQueue = <PrintQueueItem>[
    PrintQueueItem(name: 'Speaker Bluetooth Mini', sku: 'ELK-SPK-01', qty: 10),
    PrintQueueItem(name: 'Kabel HDMI 2m', sku: 'ELK-HDM-05', qty: 15),
  ].obs;

  int get totalPrintLabels => printQueue.fold(0, (s, e) => s + e.qty);

  /// Inisialisasi controller: muat data produk dari Isar dan dengarkan perubahan sync.
  @override
  void onInit() {
    super.onInit();
    loadFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadFromIsar());
    }
  }

  /// Memuat produk aktif dan produk di Tong Sampah dari Isar lokal.
  Future<void> loadFromIsar() async {
    final active = await ProductRepository.getProducts(deleted: false);
    final trashed = await ProductRepository.getProducts(deleted: true);
    debugPrint(
      '[StokProdukController] loadFromIsar -> aktif=${active.length}, tongSampah=${trashed.length}',
    );
    if (active.isNotEmpty || trashed.isNotEmpty) {
      products.assignAll(active);
      deletedProducts.assignAll(trashed);
      if (selectedProduct.value != null) {
        selectedProduct.value =
            active.firstWhereOrNull((p) => p.id == selectedProduct.value!.id);
      }
      _refreshPersediaanSummary();
    }
  }

  /// Menyegarkan angka ringkasan KPI pada tab induk Persediaan.
  void _refreshPersediaanSummary() {
    if (Get.isRegistered<PersediaanController>()) {
      Get.find<PersediaanController>().loadSummaryFromIsar();
    }
  }

  /// Membersihkan seluruh TextEditingController saat halaman ditutup.
  @override
  void onClose() {
    nameC.dispose();
    skuC.dispose();
    barcodeC.dispose();
    descC.dispose();
    taxPercentC.dispose();
    minStockC.dispose();
    posMinC.dispose();
    posMaxC.dispose();
    b2bMinC.dispose();
    b2bMaxC.dispose();
    super.onClose();
  }

  List<ProdukItem> get filteredProducts {
    final q = searchQuery.value.toLowerCase();
    final filter = activeFilter.value;
    final cat = selectedCategoryFilter.value;

    return products.where((p) {
      final matchQ = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.sku.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      final matchCat = cat == 'Semua Kategori' || p.category == cat;
      final matchFilter = switch (filter) {
        'Stok Rendah' => p.totalStock > 0 && p.totalStock <= p.minStock,
        'Habis' => p.totalStock == 0,
        _ => true,
      };
      return matchQ && matchCat && matchFilter;
    }).toList();
  }

  List<ProdukItem> get filteredDeletedProducts {
    final q = trashSearchQuery.value.toLowerCase();
    return deletedProducts
        .where((p) =>
            q.isEmpty ||
            p.name.toLowerCase().contains(q) ||
            p.sku.toLowerCase().contains(q))
        .toList();
  }

  /// Mengubah status aktif/nonaktif produk dari switch pada kartu daftar.
  Future<void> toggleProductActive(ProdukItem item, bool value) async {
    debugPrint(
      '[StokProdukController][BUTTON] Switch aktif ${item.sku} (${item.name}) -> $value',
    );
    item.isActive = value;
    products.refresh();
    await ProductRepository.toggleActive(item.id, value);
  }

  /// Memindahkan produk ke Tong Sampah (soft-delete: `deleted_at` diisi, `is_active = false`).
  /// Delete Guard: produk dengan `totalStock > 0` ditahan agar barang fisik di
  /// gudang tetap tercatat di katalog aktif sampai stok dikosongkan ke 0.
  Future<bool> moveToTrash(ProdukItem item) async {
    if (item.totalStock > 0) {
      debugPrint(
        '[StokProdukController][GUARD] Tolak hapus ${item.sku} (${item.name}): '
        'stok masih ${item.totalStock} ${item.unit}',
      );
      _showDeleteGuardDialog(item);
      return false;
    }

    debugPrint(
      '[StokProdukController][BUTTON] Hapus ke Tong Sampah: ${item.sku} (${item.name}) id=${item.id}',
    );
    item.isActive = false;
    products.remove(item);
    deletedProducts.insert(0, item);
    await ProductRepository.softDeleteProduct(item.id);
    _refreshPersediaanSummary();
    debugPrint('[StokProdukController][POPUP] Dipindahkan ke Tong Sampah: ${item.name}');
    Get.snackbar('Dipindahkan ke Tong Sampah', '${item.name} masuk tong sampah.',
        snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(16));
    return true;
  }

  /// UI Modal Blur Delete Guard Produk (boleh dihapus hanya jika totalStock == 0)
  void _showDeleteGuardDialog(ProdukItem item) {
    final theme = ThemeService.to;
    Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Builder(
          builder: (dialogCtx) => Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(horizontal: 22),
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundColor: Color(0xFFFEF3C7),
                    child: Icon(Icons.gpp_maybe_outlined,
                        size: 28, color: Color(0xFFD97706)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Produk Tidak Dapat Dihapus',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      color: theme.textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${item.name} masih memiliki stok ${item.totalStock} ${item.unit}. Kosongkan atau sesuaikan stok menjadi 0 terlebih dahulu sebelum menghapus.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: theme.secondaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(dialogCtx).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E5C49),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Mengerti',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.25),
    );
  }

  /// Memulihkan produk dari Tong Sampah kembali aktif (`deleted_at = null`, `is_active = true`).
  Future<void> restoreProduct(ProdukItem item) async {
    debugPrint(
      '[StokProdukController][BUTTON] Pulihkan produk: ${item.sku} (${item.name}) id=${item.id}',
    );
    item.isActive = true;
    deletedProducts.remove(item);
    products.insert(0, item);
    await ProductRepository.restoreProduct(item.id);
    _refreshPersediaanSummary();
    debugPrint('[StokProdukController][POPUP] Produk Dipulihkan: ${item.name}');
    Get.snackbar('Produk Dipulihkan', '${item.name} kembali aktif.',
        snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(16));
  }

  /// Helper reusable untuk membuka [DetailProdukView] dari modul lain (Beranda,
  /// Notifikasi) secara aman walau tab Persediaan belum pernah dibuka.
  static Future<bool> openDetailSafely({
    String? productId,
    String? sku,
  }) async {
    final ctrl = Get.isRegistered<StokProdukController>()
        ? Get.find<StokProdukController>()
        : Get.put(StokProdukController(), permanent: false);
    if (ProductRepository.hasLocalData) {
      await ctrl.loadFromIsar();
    }
    final cleanId = productId?.trim() ?? '';
    final cleanSku = sku?.trim().toLowerCase() ?? '';
    final found = ctrl.products.firstWhereOrNull(
      (p) =>
          (cleanId.isNotEmpty && p.id == cleanId) ||
          (cleanSku.isNotEmpty && p.sku.toLowerCase() == cleanSku),
    );
    if (found == null) return false;
    await ctrl.openDetail(found);
    return true;
  }

  /// Membuka halaman Detail Produk beserta riwayat Kartu Stok dari Isar.
  Future<void> openDetail(ProdukItem item, {int initialTab = 0}) async {
    debugPrint(
      '[StokProdukController][BUTTON] Buka Detail: ${item.sku} (${item.name}), tab=$initialTab',
    );
    selectedProduct.value = item;
    detailTab.value = initialTab;
    final dbHistory = await ProductRepository.getProductHistory(item.id);
    if (dbHistory.isNotEmpty) {
      historyList.assignAll(dbHistory);
    }
    Get.toNamed(Routes.DETAIL_PRODUK);
  }

  /// Membuka form Tambah Produk Baru dalam mode create (kosongkan seluruh input).
  void openCreateForm() {
    debugPrint('[StokProdukController][BUTTON] Buka Form Tambah Produk Baru');
    isEditMode.value = false;
    formPhotoPath.value = '';
    nameC.clear();
    skuC.clear();
    barcodeC.clear();
    descC.clear();
    taxPercentC.text = '11';
    minStockC.text = '10';
    formCategory.value = null;
    formBrand.value = null;
    formUnit.value = null;
    Get.toNamed(Routes.FORM_PRODUK);
  }

  /// Membuka form Edit Produk dengan data produk yang dipilih.
  void openEditForm(ProdukItem item) {
    debugPrint(
      '[StokProdukController][BUTTON] Buka Form Edit Produk: ${item.sku} (${item.name})',
    );
    isEditMode.value = true;
    selectedProduct.value = item;
    formPhotoPath.value = item.photoPath;
    nameC.text = item.name;
    skuC.text = item.sku;
    barcodeC.text = item.barcode;
    descC.text = item.description;
    minStockC.text = '${item.minStock}';
    formCategory.value =
        categories.contains(item.category) ? item.category : 'Audio & Multimedia';
    formBrand.value = brands.contains(item.brand) ? item.brand : brands.first;
    formUnit.value = units.contains(item.unit) ? item.unit : 'Unit';
    Get.toNamed(Routes.FORM_PRODUK);
  }

  /// Mengambil foto produk dari kamera atau galeri perangkat.
  Future<void> pickProductPhoto(ImageSource source) async {
    debugPrint('[StokProdukController][BUTTON] Pilih foto produk dari: ${source.name}');
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1280,
      );
      if (file == null) {
        debugPrint('[StokProdukController] Pemilihan foto dibatalkan oleh user');
        return;
      }
      formPhotoPath.value = file.path;
      // DEBUG TERMINAL: Mencatat file gambar yang baru dipilih dari kamera/galeri
      // sebelum disimpan ke Isar & di-upload ke Supabase Storage.
      debugPrint(
        '[StokProdukController][GAMBAR][${isEditMode.value ? "UPDATE" : "UPLOAD BARU"}] '
        'Foto dipilih dari ${source.name}: ${file.path}',
      );
    } catch (e) {
      debugPrint('[StokProdukController][ERROR] Gagal memilih foto: $e');
      Get.snackbar(
        'Gagal Memilih Foto',
        'Pastikan izin kamera/galeri aktif di perangkat.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    }
  }

  /// Menghapus foto produk yang sedang dipilih pada form.
  void removeProductPhoto() {
    debugPrint('[StokProdukController][BUTTON] Hapus preview foto produk di form');
    formPhotoPath.value = '';
  }

  /// Membuka scanner kamera untuk mengisi kolom barcode di form produk.
  Future<void> scanBarcodeIntoForm() async {
    debugPrint('[StokProdukController][BUTTON] Buka Scanner Barcode untuk Form Produk');
    final res = await Get.toNamed(
      Routes.SCAN_BARCODE,
      arguments: {'mode': 'result', 'title': 'Scan Barcode Produk'},
    );
    if (res is String && res.trim().isNotEmpty) {
      barcodeC.text = res.trim();
      debugPrint('[StokProdukController] Barcode hasil scan: ${barcodeC.text}');
    } else {
      debugPrint('[StokProdukController] Scan barcode selesai tanpa nilai');
    }
  }

  /// Menyimpan form Create / Edit produk ke Isar dan Supabase.
  Future<void> saveForm() async {
    debugPrint(
      '[StokProdukController][BUTTON] Simpan Form Produk '
      '(${isEditMode.value ? "EDIT" : "CREATE"}): nama="${nameC.text.trim()}", sku="${skuC.text.trim()}"',
    );
    if (nameC.text.trim().isEmpty || skuC.text.trim().isEmpty) {
      debugPrint('[StokProdukController][POPUP] Form Belum Lengkap: Nama/SKU kosong');
      Get.snackbar('Form Belum Lengkap', 'Nama Produk dan SKU wajib diisi.',
          snackPosition: SnackPosition.TOP, margin: const EdgeInsets.all(16));
      return;
    }

    final taxPct = int.tryParse(taxPercentC.text) ?? 11;

    if (isEditMode.value && selectedProduct.value != null) {
      final item = selectedProduct.value!;
      item.name = nameC.text.trim();
      item.sku = skuC.text.trim();
      item.barcode =
          barcodeC.text.trim().isEmpty ? item.barcode : barcodeC.text.trim();
      item.category = formCategory.value ?? item.category;
      item.brand = formBrand.value ?? item.brand;
      item.unit = formUnit.value ?? item.unit;
      item.description = descC.text.trim();
      item.photoPath = formPhotoPath.value;
      item.minStock = int.tryParse(minStockC.text) ?? item.minStock;
      await ProductRepository.saveProduct(
        item: item,
        isEdit: true,
        taxType: formTaxType.value,
        taxPercent: taxPct,
        mappedLocations: formLocations,
      );
      if (ProductRepository.hasLocalData) {
        await loadFromIsar();
      } else {
        products.refresh();
        selectedProduct.refresh();
      }
      _refreshPersediaanSummary();
      Get.back();
      Get.snackbar('Perubahan Disimpan', '${item.name} berhasil diperbarui.',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16));
      return;
    }

    final newId = Get.isRegistered<SyncEngine>()
        ? SyncEngine.to.generateUuid()
        : 'p_${DateTime.now().millisecondsSinceEpoch}';
    final newItem = ProdukItem(
      id: newId,
      name: nameC.text.trim(),
      sku: skuC.text.trim(),
      barcode: barcodeC.text.trim(),
      category: formCategory.value ?? 'Audio & Multimedia',
      brand: formBrand.value ?? 'SoundMax',
      unit: formUnit.value ?? 'Unit',
      minStock: int.tryParse(minStockC.text) ?? 10,
      description: descC.text.trim().isEmpty
          ? 'Produk baru StockMaster WMS.'
          : descC.text.trim(),
      photoPath: formPhotoPath.value,
      locations: formLocations
          .where((l) => l['checked'] == true)
          .map((l) => LokasiStokItem(
                name: l['name'] as String,
                type: l['type'] as String,
                rack: 'Rak Default',
                stock: int.tryParse('${l['init']}') ?? 0,
                maxCapacity: int.tryParse('${l['max']}') ?? 1000,
              ))
          .toList(),
    );
    await ProductRepository.saveProduct(
      item: newItem,
      isEdit: false,
      taxType: formTaxType.value,
      taxPercent: taxPct,
      mappedLocations: formLocations,
    );
    if (ProductRepository.hasLocalData) {
      await loadFromIsar();
    } else {
      products.insert(0, newItem);
    }
    _refreshPersediaanSummary();
    Get.back();
    Get.snackbar('Produk Ditambahkan', '${newItem.name} berhasil disimpan.',
        snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(16));
  }

  /// Menerapkan penyesuaian stok manual per lokasi dan mencatat log mutasi.
  /// Hanya mendukung mode `'add'` (+ Tambah) dan `'sub'` (− Kurangi);
  /// mode `'set'` (Setel) dinonaktifkan tanpa memengaruhi RPC Supabase
  /// karena database hanya menerima selisih perubahan (`p_delta`).
  Future<void> applyStockAdjustment({
    required int locationIndex,
    required String mode, // 'add' | 'sub'
    required int amount,
    required String note,
  }) async {
    final prod = selectedProduct.value;
    if (prod == null || locationIndex >= prod.locations.length) {
      debugPrint('[StokProdukController][WARN] applyStockAdjustment dibatalkan (lokasi tidak valid)');
      return;
    }
    debugPrint(
      '[StokProdukController][BUTTON] Penyesuaian Stok ${prod.sku}: '
      'mode=$mode, amount=$amount, note="$note"',
    );

    final loc = prod.locations[locationIndex];
    final before = loc.stock;
    final after = mode == 'add'
        ? before + amount
        : (before - amount).clamp(0, 999999);
    loc.stock = after;

    final diff = after - before;
    final deltaStr = '${diff >= 0 ? '+' : ''}$diff ${prod.unit}';

    historyList.insert(
      0,
      StokRiwayatItem(
        title: 'Penyesuaian Stok',
        category: 'Penyesuaian',
        deltaLabel: deltaStr,
        routeInfo: '${loc.name} • Baru saja',
        note: note.trim().isEmpty ? 'Penyesuaian stok manual' : note.trim(),
        stockFlow: 'Stok: $before → $after ${prod.unit}',
        officer: 'Oleh: Rhiki S.',
      ),
    );
    selectedProduct.refresh();
    products.refresh();

    await ProductRepository.adjustStock(
      product: prod,
      location: loc,
      before: before,
      after: after,
      note: note.trim(),
    );
    _refreshPersediaanSummary();
  }

  /// Mengubah jumlah label barcode pada antrean cetak.
  void updatePrintQty(int index, int delta) {
    final next = printQueue[index].qty + delta;
    if (next >= 1) {
      printQueue[index].qty = next;
      printQueue.refresh();
      debugPrint(
        '[StokProdukController][BUTTON] Qty cetak ${printQueue[index].sku} -> $next',
      );
    }
  }

  /// Menyinkronkan data produk dengan Supabase lalu memuat ulang dari Isar.
  Future<void> refreshProducts() async {
    debugPrint('[StokProdukController][BUTTON] Refresh daftar produk (sync + pull)');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    } else {
      await Future.delayed(const Duration(milliseconds: 400));
    }
    await loadFromIsar();
    products.refresh();
  }

  /// Menghapus satu item dari antrean cetak label barcode.
  void removePrintItem(int index) {
    debugPrint('[StokProdukController][BUTTON] Hapus antrean cetak: ${printQueue[index].sku}');
    printQueue.removeAt(index);
  }
}
