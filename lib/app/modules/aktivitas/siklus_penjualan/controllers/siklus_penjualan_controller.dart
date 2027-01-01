import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../data/repositories/sales_cycle_repository.dart';
import '../../../../routes/app_pages.dart';
import '../../../persediaan/controllers/persediaan_controller.dart';
import '../../../persediaan/laporan_stok/controllers/laporan_stok_controller.dart';
import '../../../persediaan/stok_produk/controllers/stok_produk_controller.dart';
import '../../controllers/aktivitas_controller.dart';

/// ============================================================================
/// MODEL ITEM KOLI PENGEPAKAN (Terhubung dengan `PackingItemEmbed` & `packing_items`)
/// ============================================================================
class KoliItem {
  String? productId;
  String koliLabel;
  String productName;
  String sku;
  String category;
  int qty;
  String unit;
  String dimension;
  String note;
  int? availableStock;

  KoliItem({
    this.productId,
    required this.koliLabel,
    required this.productName,
    required this.sku,
    this.category = 'Audio & Multimedia',
    required this.qty,
    required this.unit,
    required this.dimension,
    this.note = '',
    this.availableStock,
  });
}

/// ============================================================================
/// SIKLUS PENJUALAN CONTROLLER - Sub-Modul Aktivitas (StockMaster WMS)
/// ============================================================================
/// Mengelola alur berurutan 4 langkah tracking penjualan gudang:
///   Step 1: Faktur dipilih di [AktivitasView] (`invoices`)
///   Step 2: [ProsesPengepakanView]  -> Simpan & Finalisasi (`packings` + `packing_items`)
///   Step 3: [DetailPengepakanView]  -> Buat Surat Jalan (DO)
///           [BuatSuratJalanView]    -> Kirim & Potong Stok (`delivery_orders` + RPC stok)
///   Step 4: [DetailSuratJalanView]  -> Status POD & Foto Kamera (`proof_of_deliveries`)
/// ============================================================================
class SiklusPenjualanController extends GetxController {
  // Referensi ID DB aktif (nullable saat mode demo/widget test)
  String? activeInvoiceId;
  String? activePackingId;
  String? activeDeliveryOrderId;

  // Referensi dokumen aktif sepanjang alur
  final invoiceCode = 'INV2610-0005'.obs;
  final customerName = 'Pelanggan Toko'.obs;
  final packingCode = 'PK2610-0007'.obs;
  final deliveryCode = 'SJ2610-0005'.obs;
  final packerName = 'Rhiki Sulistiyo'.obs;
  final packedAt = '18 Okt 2026 10:07'.obs;

  // Input Proses Pengepakan (tanggal otomatis hari ini & terkunci)
  final packDateC = TextEditingController(
    text: SalesCycleRepository.formatShortDate(DateTime.now()),
  );
  final packNoteC = TextEditingController();

  // Daftar item target langsung dari faktur (`invoice_items`, read-only) agar
  // petugas tahu barang apa saja & jumlah yang wajib dipacking.
  final invoiceTargetItems = <KoliItem>[
    KoliItem(
      koliLabel: 'Target-1',
      productName: 'Speaker Bluetooth Mini',
      sku: 'ELK-SPK-01',
      qty: 4,
      unit: 'Unit',
      dimension: '20x15x10 cm',
    ),
  ].obs;

  // Daftar Koli pada Pengepakan Barang (diinisialisasi dari item faktur)
  final koliItems = <KoliItem>[
    KoliItem(
      koliLabel: 'Koli-1',
      productName: 'Speaker Bluetooth Mini',
      sku: 'ELK-SPK-01',
      qty: 4,
      unit: 'Unit',
      dimension: '20x15x10 cm',
    ),
  ].obs;

  // State loading transisi antar step & guard anti double-submit.
  final isActionLoading = false.obs;
  final isSubmitting = false.obs;
  // Guard agar 1 packing hanya punya 1 Surat Jalan & memisahkan UI status POD.
  final hasDeliveryOrderForActivePacking = false.obs;
  final isPodConfirmed = false.obs;

  // Input Form Buat Surat Jalan (DO): tanggal pengiriman bisa dijadwalkan
  // mulai hari ini ke depan lewat DatePicker kalender (bukan mundur ke belakang).
  final shipDate = DateTime.now().obs;
  final shipDateC = TextEditingController(
    text: SalesCycleRepository.formatShortDate(DateTime.now()),
  );
  final shipType = 'Ekspedisi / Kurir'.obs;
  final courierC = TextEditingController(text: 'GoSend');
  final trackingNoC = TextEditingController(text: 'GSN-88201944');
  final driverNameC = TextEditingController(text: 'Dimas Arya');
  final plateNoC = TextEditingController(text: 'B 5153 QI');
  final receiverNameC = TextEditingController(text: 'Pelanggan Toko');
  final shipAddressC = TextEditingController(text: 'Jl. Ahmad Yani No. 12');
  final shipNoteC = TextEditingController();

  // Informasi POD (Proof of Delivery) di halaman akhir
  // Revisi Final Audit: HANYA tangkap foto langsung dari Kamera (tanpa upload
  // Galeri) agar bukti serah-terima valid & tidak bisa ambil foto lama.
  final _picker = ImagePicker();
  final podReceiver = 'Penerima Toko'.obs;
  final podReceiverC = TextEditingController(text: 'Penerima Toko');
  final podCondition = 'Baik'.obs;
  final podTime = '18 Okt 2026 14:15'.obs;
  final podPhotoPath = ''.obs; // Path file lokal sebelum upload ke Supabase Storage

  static const podConditions = ['Baik', 'Kurang', 'Rusak'];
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
  static const shipTypes = [
    'Ekspedisi / Kurir',
    'Kurir Internal',
    'Ambil Sendiri',
  ];

  /// Preset wadah & dimensi standar pengepakan (disimpan ke kolom existing
  /// `packing_items.dimensi_p_l_t` di Supabase — tanpa perlu ubah skema DB).
  static const List<({String label, String dimension})> dimensionPresets = [
    (label: 'Kardus S (20×15×10 cm)', dimension: '20x15x10 cm'),
    (label: 'Kardus M (35×25×15 cm)', dimension: '35x25x15 cm'),
    (label: 'Kardus L (50×40×30 cm)', dimension: '50x40x30 cm'),
    (label: 'Bubble / Amplop', dimension: 'Bubble Wrap'),
    (label: 'Custom', dimension: ''),
  ];

  /// Mengembalikan label preset yang cocok dengan nilai dimensi saat ini.
  String presetLabelForDimension(String dim) {
    final normalized = dim.trim();
    for (final p in dimensionPresets) {
      if (p.dimension.isNotEmpty && p.dimension == normalized) {
        return p.label;
      }
    }
    return 'Custom';
  }

  /// Total qty yang sudah dialokasikan ke seluruh koli untuk suatu SKU.
  int packedQtyForSku(String sku) =>
      koliItems.where((k) => k.sku == sku).fold(0, (s, k) => s + k.qty);

  /// `total_koli` dihitung dari jumlah `koliLabel` unik (Set), bukan `items.length`.
  int get totalKoli {
    final unique = koliItems
        .map((k) => k.koliLabel.trim())
        .where((l) => l.isNotEmpty)
        .toSet()
        .length;
    return unique > 0 ? unique : koliItems.length;
  }

  int get totalQty => koliItems.fold(0, (s, e) => s + e.qty);

  @override
  void onClose() {
    packDateC.dispose();
    packNoteC.dispose();
    shipDateC.dispose();
    courierC.dispose();
    trackingNoC.dispose();
    driverNameC.dispose();
    plateNoC.dispose();
    receiverNameC.dispose();
    shipAddressC.dispose();
    shipNoteC.dispose();
    podReceiverC.dispose();
    super.onClose();
  }

  /// Ambil foto bukti penerimaan (POD) langsung dari Kamera atau Galeri
  /// TODO (Isar + Supabase Storage):
  /// - Simpan `podPhotoPath` lokal di collection Isar `DeliveryOrder` (offline-first).
  /// - Saat online, upload ke Supabase Storage bucket `pod-evidences` lalu simpan URL.
  Future<void> pickPodPhoto(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 75,
        maxWidth: 1280,
      );
      if (file == null) return;
      podPhotoPath.value = file.path;
      podTime.value = 'Baru saja';
      Get.snackbar(
        'Foto Bukti Dipilih',
        source == ImageSource.camera
            ? 'Foto dari kamera siap disimpan bersama POD.'
            : 'Foto dari galeri siap disimpan bersama POD.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      Get.snackbar(
        'Gagal Membuka ${source == ImageSource.camera ? "Kamera" : "Galeri"}',
        'Pastikan izin kamera/media aktif di pengaturan perangkat.',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
    }
  }

  void removePodPhoto() => podPhotoPath.value = '';

  /// Menjalankan aksi transisi/simpan dengan overlay loading blur singkat
  /// agar perpindahan antar halaman terasa halus dan bebas klik ganda.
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

  /// Membuka pemilih tanggal kalender untuk Tanggal Pengiriman (minimal hari ini).
  Future<void> pickShipDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final initial = shipDate.value.isBefore(today) ? today : shipDate.value;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
      helpText: 'Pilih Tanggal Pengiriman',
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
    if (picked != null) {
      shipDate.value = picked;
      shipDateC.text = SalesCycleRepository.formatShortDate(picked);
      debugPrint(
        '[SiklusPenjualanController][DATE] Tanggal pengiriman diset -> ${shipDateC.text}',
      );
    }
  }

  /// Membuka form Buat Surat Jalan dari [DetailPengepakanView] dengan transisi loading.
  Future<void> openBuatSuratJalan() async {
    if (isSubmitting.value || isActionLoading.value) return;
    if (SalesCycleRepository.hasLocalData &&
        await SalesCycleRepository.hasDeliveryOrderForPacking(activePackingId)) {
      hasDeliveryOrderForActivePacking.value = true;
      Get.snackbar(
        'Surat Jalan Sudah Ada',
        'Dokumen pengepakan ${packingCode.value} sudah memiliki Surat Jalan dan tidak dapat dibuat ulang.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    await _runWithLoading(() async {
      Get.toNamed(Routes.BUAT_SURAT_JALAN);
    });
  }

  /// Konfirmasi POD (Proof of Delivery): validasi penerima & foto kamera wajib.
  Future<void> savePod() async {
    if (isSubmitting.value || isActionLoading.value || isPodConfirmed.value) {
      return;
    }
    final name = podReceiverC.text.trim();
    if (name.isEmpty) {
      Get.snackbar(
        'Nama Penerima Kosong',
        'Mohon isi nama penerima barang.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    final photo = podPhotoPath.value.trim();
    if (photo.isEmpty) {
      Get.snackbar(
        'Foto Bukti Wajib Diambil',
        'Ambil foto langsung dari kamera sebagai bukti serah-terima paket.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isSubmitting.value = true;
    try {
      podReceiver.value = name;
      debugPrint(
        '[SiklusPenjualanController][BUTTON][PUSH] Konfirmasi POD DO=${deliveryCode.value}: '
        'penerima=$name, kondisi=${podCondition.value}',
      );

      await _runWithLoading(() async {
        if (SalesCycleRepository.hasLocalData) {
          await SalesCycleRepository.savePod(
            deliveryOrderId: activeDeliveryOrderId,
            invoiceId: activeInvoiceId,
            namaPenerima: name,
            kondisiLabel: podCondition.value,
            photoPath: photo,
          );
          await _reloadAllRelatedViews();
        }
        podTime.value = SalesCycleRepository.formatDateTime(DateTime.now());
        isPodConfirmed.value = true;
      });
      Get.snackbar(
        'POD Dikonfirmasi',
        'Bukti penerimaan untuk ${deliveryCode.value} berhasil disimpan.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Memulai Proses Pengepakan dari faktur di [AktivitasView] (Step 1 -> Step 2).
  Future<void> startPacking({
    required String invoice,
    required String customer,
  }) async {
    debugPrint(
      '[SiklusPenjualanController][BUTTON] Mulai Packing faktur=$invoice ($customer)',
    );
    await _runWithLoading(() async {
      activeInvoiceId = null;
      activePackingId = null;
      activeDeliveryOrderId = null;
      hasDeliveryOrderForActivePacking.value = false;
      isPodConfirmed.value = false;
      podTime.value = '-';
      invoiceCode.value = invoice;
      customerName.value = customer;
      receiverNameC.text = customer;
      podReceiverC.text = customer;
      podReceiver.value = customer;
      podPhotoPath.value = '';
      final today = DateTime.now();
      packDateC.text = SalesCycleRepository.formatShortDate(today);
      shipDate.value = DateTime(today.year, today.month, today.day);
      shipDateC.text = packDateC.text;
      packingCode.value = 'PK-BARU';

      if (SalesCycleRepository.hasLocalData) {
        final loaded = await SalesCycleRepository.loadInvoiceItems(invoice);
        activeInvoiceId = loaded.invoiceId;
        if (loaded.customerAddress.isNotEmpty) {
          shipAddressC.text = loaded.customerAddress;
        }
        if (loaded.items.isNotEmpty) {
          invoiceTargetItems.assignAll(
            loaded.items
                .map((e) => KoliItem(
                      productId: e.productId,
                      koliLabel: e.koliLabel,
                      productName: e.productName,
                      sku: e.sku,
                      category: e.category,
                      qty: e.qty,
                      unit: e.unit,
                      dimension: e.dimension,
                      note: e.note,
                    ))
                .toList(),
          );
          koliItems.assignAll(loaded.items);
        }
      } else {
        invoiceTargetItems.assignAll([
          KoliItem(
            koliLabel: 'Target-1',
            productName: 'Speaker Bluetooth Mini',
            sku: 'ELK-SPK-01',
            qty: 4,
            unit: 'Unit',
            dimension: '20x15x10 cm',
          ),
        ]);
        koliItems.assignAll([
          KoliItem(
            koliLabel: 'Koli-1',
            productName: 'Speaker Bluetooth Mini',
            sku: 'ELK-SPK-01',
            qty: 4,
            unit: 'Unit',
            dimension: '20x15x10 cm',
          ),
        ]);
      }

      Get.toNamed(Routes.PROSES_PENGEPAKAN);
    });
  }

  /// Membuka Detail Pengepakan dari Daftar Pengepakan di [AktivitasView].
  Future<void> openPackingDetail({
    required String code,
    required String invoice,
    required String officer,
  }) async {
    debugPrint(
      '[SiklusPenjualanController][BUTTON] Buka Detail Packing=$code (faktur=$invoice)',
    );
    await _runWithLoading(() async {
      packingCode.value = code;
      invoiceCode.value = invoice;
      packerName.value = officer;
      hasDeliveryOrderForActivePacking.value = false;
      isPodConfirmed.value = false;

      if (SalesCycleRepository.hasLocalData) {
        final detail = await SalesCycleRepository.loadPackingDetail(code);
        if (detail != null) {
          activePackingId = detail.packingId;
          activeInvoiceId = detail.invoiceId;
          hasDeliveryOrderForActivePacking.value =
              await SalesCycleRepository.hasDeliveryOrderForPacking(
            detail.packingId,
          );
          customerName.value = detail.customerName;
          receiverNameC.text = detail.customerName;
          if (detail.customerAddress.isNotEmpty) {
            shipAddressC.text = detail.customerAddress;
          }
          packedAt.value = detail.packedAt;
          packNoteC.text = detail.note;
          if (detail.items.isNotEmpty) {
            koliItems.assignAll(detail.items);
            final invLoaded = await SalesCycleRepository.loadInvoiceItems(invoice);
            if (invLoaded.items.isNotEmpty) {
              invoiceTargetItems.assignAll(invLoaded.items);
            } else {
              invoiceTargetItems.assignAll(detail.items);
            }
          }
        }
      }

      Get.toNamed(Routes.DETAIL_PENGEPAKAN);
    });
  }

  /// Membuka Detail Surat Jalan & POD dari Surat Jalan di [AktivitasView].
  Future<void> openDeliveryDetail({
    required String sjCode,
    required String invoice,
    required String courier,
    required String receiver,
  }) async {
    debugPrint(
      '[SiklusPenjualanController][BUTTON] Buka Detail Surat Jalan=$sjCode',
    );
    await _runWithLoading(() async {
      deliveryCode.value = sjCode;
      invoiceCode.value = invoice;
      courierC.text = courier;
      receiverNameC.text = receiver.replaceFirst('Penerima: ', '');
      isPodConfirmed.value = false;
      podTime.value = '-';
      podPhotoPath.value = '';

      if (SalesCycleRepository.hasLocalData) {
        final bundle = await SalesCycleRepository.loadDeliveryDetail(sjCode);
        if (bundle != null) {
          activeDeliveryOrderId = bundle.deliveryOrderId;
          activeInvoiceId = bundle.invoiceId;
          customerName.value = bundle.customerName;
          shipType.value = shipTypes.contains(bundle.shipType)
              ? bundle.shipType
              : shipTypes.first;
          courierC.text = bundle.courier;
          trackingNoC.text = bundle.trackingNo;
          driverNameC.text = bundle.driverName;
          plateNoC.text = bundle.plateNo;
          receiverNameC.text = bundle.receiverName;
          shipAddressC.text = bundle.address;
          shipNoteC.text = bundle.note;
          shipDateC.text = bundle.shipDate;
          podReceiver.value = bundle.podReceiver;
          podReceiverC.text = bundle.podReceiver;
          podCondition.value = bundle.podCondition;
          podTime.value = bundle.podTime;
          podPhotoPath.value = bundle.podPhotoPath;
          isPodConfirmed.value = bundle.isPodConfirmed;
          if (bundle.items.isNotEmpty) {
            koliItems.assignAll(bundle.items);
          }
        }
      }

      Get.toNamed(Routes.DETAIL_SURAT_JALAN);
    });
  }

  /// Memecah item koli menjadi 2 kardus/koli (hanya untuk item yang sudah ada
  /// di faktur; petugas gudang tidak bisa menambah barang di luar faktur).
  void splitKoliItem(int index) {
    if (index < 0 || index >= koliItems.length) return;
    final src = koliItems[index];
    if (src.qty <= 1) return;

    final splitQty = src.qty ~/ 2;
    src.qty = src.qty - splitQty;
    final nextNum = koliItems.length + 1;
    koliItems.insert(
      index + 1,
      KoliItem(
        productId: src.productId,
        koliLabel: 'Koli-$nextNum',
        productName: src.productName,
        sku: src.sku,
        category: src.category,
        qty: splitQty,
        unit: src.unit,
        dimension: src.dimension,
        note: src.note,
      ),
    );
    koliItems.refresh();
    debugPrint(
      '[SiklusPenjualanController][BUTTON] Pecah Koli ${src.sku} -> Koli-$nextNum (qty=$splitQty)',
    );
  }

  /// Menghapus koli pecahan (mengembalikan qty-nya ke koli pertama SKU yang sama
  /// agar total item faktur tidak hilang).
  void removeKoliItem(int index) {
    if (index < 0 || index >= koliItems.length) return;
    final target = koliItems[index];
    final sameSkuCount = koliItems.where((k) => k.sku == target.sku).length;
    if (sameSkuCount <= 1) return;

    final receiver =
        koliItems.firstWhere((k) => k.sku == target.sku && k != target);
    receiver.qty += target.qty;
    koliItems.removeAt(index);
    for (var i = 0; i < koliItems.length; i++) {
      koliItems[i].koliLabel = 'Koli-${i + 1}';
    }
    koliItems.refresh();
  }

  /// Validasi input packing: qty per produk harus cocok target faktur &
  /// dimensi custom tidak boleh dibiarkan kosong.
  String? _validatePackingBeforeSave({required bool checkTargetQty}) {
    for (final k in koliItems) {
      if (presetLabelForDimension(k.dimension) == 'Custom' &&
          (k.dimension.trim().isEmpty ||
              k.dimension.trim().toLowerCase() == 'custom')) {
        return 'Dimensi custom untuk ${k.koliLabel} (${k.productName}) wajib diisi.';
      }
    }
    if (checkTargetQty) {
      for (final target in invoiceTargetItems) {
        final packed = packedQtyForSku(target.sku);
        if (packed != target.qty) {
          return '${target.productName} (${target.sku}) harus berjumlah '
              '${target.qty} ${target.unit} (saat ini: $packed ${target.unit}).';
        }
      }
    }
    return null;
  }

  /// Langkah 2: Simpan draf pengepakan ke Isar & Supabase (`status = 'draf'`).
  Future<void> savePackingDraft() async {
    if (isSubmitting.value || isActionLoading.value) return;
    final err = _validatePackingBeforeSave(checkTargetQty: false);
    if (err != null) {
      Get.snackbar(
        'Data Pengepakan Belum Lengkap',
        err,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isSubmitting.value = true;
    debugPrint(
      '[SiklusPenjualanController][BUTTON][PUSH] Simpan Draf Packing '
      'faktur=${invoiceCode.value}',
    );
    try {
      await _runWithLoading(() async {
        if (SalesCycleRepository.hasLocalData) {
          final res = await SalesCycleRepository.savePacking(
            existingPackingId: activePackingId,
            invoiceId: activeInvoiceId,
            existingPackingCode: packingCode.value,
            catatan: packNoteC.text,
            status: 'draf',
            items: koliItems,
          );
          activePackingId = res.packingId;
          packingCode.value = res.packingCode;
          await _reloadAllRelatedViews();
        }
        Get.back();
        Get.snackbar(
          'Draf Disimpan',
          'Packing sementara disimpan di Isar.',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(16),
        );
      });
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Langkah 2 -> Langkah 3: Simpan & Finalisasi Packing List (`sudah_dipacking`).
  Future<void> finalizePacking() async {
    // Guard sinkron anti double-submit / double-packing sebelum proses async berjalan
    if (isSubmitting.value || isActionLoading.value) return;

    final err = _validatePackingBeforeSave(checkTargetQty: true);
    if (err != null) {
      Get.snackbar(
        'Data Pengepakan Belum Valid',
        err,
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    isSubmitting.value = true;
    try {
      // Validasi ke Isar: tolak jika faktur bukan `menunggu_packing` atau sudah punya packing aktif
      if (SalesCycleRepository.hasLocalData && activeInvoiceId != null) {
        final conflictMsg = await SalesCycleRepository.validateInvoiceForPacking(
          invoiceId: activeInvoiceId!,
          currentPackingId: activePackingId,
        );
        if (conflictMsg != null) {
          debugPrint('[SiklusPenjualanController][GUARD] $conflictMsg');
          await _reloadAllRelatedViews();
          Get.snackbar(
            'Faktur Sudah Dipacking',
            conflictMsg,
            snackPosition: SnackPosition.TOP,
            margin: const EdgeInsets.all(16),
          );
          return;
        }
      }

      debugPrint(
        '[SiklusPenjualanController][BUTTON][PUSH] Finalisasi Packing '
        'faktur=${invoiceCode.value}, koli=$totalKoli, qty=$totalQty',
      );
      await _runWithLoading(() async {
        if (SalesCycleRepository.hasLocalData) {
          final res = await SalesCycleRepository.savePacking(
            existingPackingId: activePackingId,
            invoiceId: activeInvoiceId,
            existingPackingCode: packingCode.value,
            catatan: packNoteC.text,
            status: 'sudah_dipacking',
            items: koliItems,
          );
          activePackingId = res.packingId;
          packingCode.value = res.packingCode;
          packedAt.value = SalesCycleRepository.formatDateTime(DateTime.now());
          hasDeliveryOrderForActivePacking.value =
              await SalesCycleRepository.hasDeliveryOrderForPacking(
            res.packingId,
          );
          await _reloadAllRelatedViews();
        } else {
          hasDeliveryOrderForActivePacking.value = false;
        }
        Get.offNamed(Routes.DETAIL_PENGEPAKAN);
      });
    } finally {
      isSubmitting.value = false;
    }
  }

  /// Langkah 3 Form -> Langkah 4: Validasi paranoid, terbitkan Surat Jalan,
  /// & potong stok fisik via RPC atomik `apply_stock_mutation`.
  Future<void> submitSuratJalan() async {
    if (isSubmitting.value || isActionLoading.value) return;

    final type = shipType.value;
    final receiver = receiverNameC.text.trim();
    final address = shipAddressC.text.trim();
    final courier = courierC.text.trim();
    final driver = driverNameC.text.trim();

    if (receiver.isEmpty) {
      Get.snackbar(
        'Nama Penerima Kosong',
        'Mohon isi nama penerima barang terlebih dahulu.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    if (type != 'Ambil Sendiri' && address.isEmpty) {
      Get.snackbar(
        'Alamat Pengiriman Kosong',
        'Mohon lengkapi alamat pengiriman.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    if (type == 'Ekspedisi / Kurir' && courier.isEmpty) {
      Get.snackbar(
        'Ekspedisi Belum Diisi',
        'Mohon isi nama ekspedisi atau jasa kurir.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    if (type == 'Kurir Internal' && driver.isEmpty) {
      Get.snackbar(
        'Nama Supir Belum Diisi',
        'Mohon isi nama supir / petugas kurir internal.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      return;
    }

    if (SalesCycleRepository.hasLocalData &&
        await SalesCycleRepository.hasDeliveryOrderForPacking(activePackingId)) {
      hasDeliveryOrderForActivePacking.value = true;
      Get.snackbar(
        'Surat Jalan Sudah Ada',
        'Dokumen pengepakan ${packingCode.value} sudah memiliki Surat Jalan. Stok tidak dipotong ulang.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
      );
      await _reloadAllRelatedViews();
      return;
    }

    final finalCourier = switch (type) {
      'Ambil Sendiri' => 'Ambil Sendiri',
      'Kurir Internal' => 'Kurir Internal',
      _ => courier,
    };
    final finalResi = type == 'Ekspedisi / Kurir' ? trackingNoC.text.trim() : '-';
    final finalDriver = type == 'Ambil Sendiri' ? '-' : driver;
    final finalPlate = type == 'Ambil Sendiri' ? '-' : plateNoC.text.trim();
    final finalAddress =
        address.isEmpty ? 'Gudang Utama (Ambil Sendiri)' : address;

    isSubmitting.value = true;
    try {
      debugPrint(
        '[SiklusPenjualanController][BUTTON][PUSH] Kirim & Potong Stok '
        '(packing=${packingCode.value}, jenis=$type, tgl=${shipDateC.text})',
      );
      await _runWithLoading(() async {
        if (SalesCycleRepository.hasLocalData) {
          final res = await SalesCycleRepository.submitDeliveryOrder(
            packingId: activePackingId,
            invoiceId: activeInvoiceId,
            tanggalKirim: shipDate.value,
            jenisPengiriman: type,
            ekspedisi: finalCourier,
            noResi: finalResi,
            namaSupir: finalDriver,
            noPolisi: finalPlate,
            penerimaNama: receiver,
            alamatKirim: finalAddress,
            catatan: shipNoteC.text,
            items: koliItems,
          );
          activeDeliveryOrderId = res.deliveryOrderId;
          deliveryCode.value = res.sjCode;
          await _reloadAllRelatedViews();
        }
        hasDeliveryOrderForActivePacking.value = true;
        isPodConfirmed.value = false;
        podTime.value = '-';
        podPhotoPath.value = '';
        courierC.text = finalCourier;
        trackingNoC.text = finalResi;
        driverNameC.text = finalDriver;
        plateNoC.text = finalPlate;
        shipAddressC.text = finalAddress;
        podReceiverC.text = receiver;
        podReceiver.value = receiver;
        Get.offNamed(Routes.DETAIL_SURAT_JALAN);
      });
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<void> _reloadAllRelatedViews() async {
    if (Get.isRegistered<AktivitasController>()) {
      await Get.find<AktivitasController>().loadSalesFromIsar();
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
  }

  void finishAndReturn() => Get.offAllNamed(Routes.AKTIVITAS);
}
