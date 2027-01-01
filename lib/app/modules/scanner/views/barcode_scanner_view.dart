import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../routes/app_pages.dart';
import '../../persediaan/stok_produk/controllers/stok_produk_controller.dart';
import '../../theme/theme_service.dart';

/// ============================================================================
/// BARCODE SCANNER VIEW - Live Camera Reusable (StockMaster WMS)
/// ============================================================================
/// Menggunakan package `mobile_scanner: 5.2.3` (tanpa upload gambar/galeri!).
/// Dilengkapi tombol **Senter / Torch** di pojok kanan atas untuk area gudang
/// minim cahaya, bingkai fokus emerald, dan fallback input manual darurat.
///
/// Parameter navigasi (`Get.arguments` Map):
/// - `mode`:
///   - `'adhoc'`  -> Dipanggil dari Beranda ("Scan Barcode Cepat"):
///                   jika barcode/SKU cocok -> langsung ke [Routes.DETAIL_PRODUK].
///                   jika tidak ditemukan  -> tampil pop-up "Barcode Tidak Dikenali".
///   - `'result'` -> Dipanggil dari Detail Tugas WMS ("Konfirmasi Scanan") atau
///                   Form Produk: mengembalikan kode barcode lewat `Get.back(result: code)`.
/// - `title`: Judul AppBar scanner.
///
/// Rencana Integrasi Database (Offline-First):
/// - Lookup barcode dijalankan offline-first ke Flutter Isar (`Product.barcode`
///   / `Product.sku`) agar tetap instan di gudang tanpa sinyal, dengan fallback
///   query Supabase `products` saat online.
/// ============================================================================
class BarcodeScannerView extends StatefulWidget {
  const BarcodeScannerView({super.key});

  @override
  State<BarcodeScannerView> createState() => _BarcodeScannerViewState();
}

class _BarcodeScannerViewState extends State<BarcodeScannerView> {
  late final MobileScannerController _scannerCtrl;
  late final TextEditingController _manualC;

  late final String _mode;
  late final String _title;
  bool _torchOn = false;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();
    final args = Get.arguments is Map ? Get.arguments as Map : const {};
    _mode = (args['mode'] as String?) ?? 'adhoc';
    _title = (args['title'] as String?) ?? 'Scan Barcode Cepat';
    _scannerCtrl = MobileScannerController(
      detectionSpeed: DetectionSpeed.noDuplicates,
      facing: CameraFacing.back,
      torchEnabled: false,
    );
    _manualC = TextEditingController();
  }

  @override
  void dispose() {
    _manualC.dispose();
    _scannerCtrl.dispose();
    super.dispose();
  }

  Future<void> _toggleTorch() async {
    try {
      await _scannerCtrl.toggleTorch();
      if (mounted) setState(() => _torchOn = !_torchOn);
    } catch (_) {
      Get.snackbar(
        'Senter Tidak Tersedia',
        'Perangkat atau kamera saat ini tidak mendukung lampu senter.',
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
      );
    }
  }

  /// Proses kode hasil scan live maupun fallback input manual
  Future<void> _handleCode(String rawCode) async {
    final code = rawCode.trim();
    if (code.isEmpty || _isProcessing) return;
    _isProcessing = true;

    // Mode 'result' -> kembalikan barcode ke Detail Tugas WMS / Form Produk
    if (_mode == 'result') {
      Get.back(result: code);
      return;
    }

    // Mode 'adhoc' (Beranda) -> cari produk berdasarkan barcode atau SKU
    // TODO (Isar DB): Ganti lookup list in-memory dengan query Isar `isar.products`
    if (!Get.isRegistered<StokProdukController>()) {
      Get.put(StokProdukController(), permanent: false);
    }
    final stokCtrl = Get.find<StokProdukController>();
    final lower = code.toLowerCase();
    final found = stokCtrl.products.firstWhereOrNull(
      (p) =>
          p.barcode.trim().toLowerCase() == lower ||
          p.sku.trim().toLowerCase() == lower,
    );

    if (found != null) {
      stokCtrl.selectedProduct.value = found;
      stokCtrl.detailTab.value = 0;
      Get.offNamed(Routes.DETAIL_PRODUK);
      return;
    }

    // Barcode tidak dikenali -> tampilkan pop-up blur yang jelas & ramah user
    await _showNotFoundDialog(code);
    _isProcessing = false;
  }

  Future<void> _showNotFoundDialog(String code) async {
    final theme = ThemeService.to;
    await Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Builder(
          builder: (dialogCtx) => Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(horizontal: 24),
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
                    radius: 28,
                    backgroundColor: Color(0xFFFDECEC),
                    child: Icon(Icons.qr_code_2_rounded,
                        size: 30, color: Color(0xFFC5221F)),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Barcode Tidak Dikenali',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      color: theme.textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kode "$code" tidak terdaftar di katalog produk gudang. Pastikan barcode sesuai atau tambahkan produk terlebih dahulu.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: theme.secondaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(dialogCtx).pop();
                            Get.back();
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: theme.textColor,
                            side: BorderSide(color: theme.borderColor),
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11)),
                          ),
                          child: const Text('Tutup',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.of(dialogCtx).pop(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0E5C49),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11)),
                          ),
                          child: const Text('Scan Lagi',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.45),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      // UI AppBar Scanner: Kembali, Judul & Tombol Senter (Torch) di pojok kanan
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left_rounded,
              size: 28, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: Text(
          _title,
          style: const TextStyle(
            fontSize: 16.5,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        actions: [
          // UI Tombol Senter / Torch untuk area gudang gelap
          IconButton(
            tooltip: _torchOn ? 'Matikan Senter' : 'Nyalakan Senter',
            onPressed: _toggleTorch,
            icon: Icon(
              _torchOn ? Icons.flash_on_rounded : Icons.flash_off_rounded,
              color: _torchOn ? const Color(0xFFFBBF24) : Colors.white,
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          // UI Kamera Live Scanner (TANPA tombol upload gambar/galeri)
          MobileScanner(
            controller: _scannerCtrl,
            onDetect: (BarcodeCapture capture) {
              if (_isProcessing) return;
              for (final barcode in capture.barcodes) {
                final val = barcode.rawValue;
                if (val != null && val.trim().isNotEmpty) {
                  _handleCode(val);
                  break;
                }
              }
            },
            errorBuilder: (_, error, _) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.no_photography_outlined,
                        size: 52, color: Colors.white70),
                    const SizedBox(height: 12),
                    const Text(
                      'Kamera belum dapat diakses',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Pastikan izin Kamera aktif di Pengaturan HP, atau gunakan input kode manual di bawah.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // UI Bingkai Area Scan Emerald di Tengah Layar
          IgnorePointer(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 240,
                    height: 170,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFF10B981),
                        width: 2.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Arahkan kamera ke barcode asli produk',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // UI Fallback Input Manual (khusus kondisi gelap / barcode rusak, BUKAN upload gambar)
          Positioned(
            left: 16,
            right: 16,
            bottom: 20,
            child: SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.78),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 40,
                        child: TextField(
                          controller: _manualC,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 13),
                          decoration: InputDecoration(
                            isDense: true,
                            hintText: 'Input kode barcode / SKU manual...',
                            hintStyle: const TextStyle(
                                color: Colors.white54, fontSize: 12),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Colors.white30),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Colors.white30),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide:
                                  const BorderSide(color: Color(0xFF10B981)),
                            ),
                          ),
                          onSubmitted: _handleCode,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => _handleCode(_manualC.text),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E8A68),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 11),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      child: const Text('Cek',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
