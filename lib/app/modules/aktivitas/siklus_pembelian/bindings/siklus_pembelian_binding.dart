import 'package:get/get.dart';

import '../controllers/siklus_pembelian_controller.dart';

/// ============================================================================
/// SIKLUS PEMBELIAN BINDING - Sub-Modul Aktivitas (StockMaster WMS)
/// ============================================================================
/// Menggunakan `fenix: true` agar [SiklusPembelianController] menjaga state
/// alur 4 langkah pembelian & penerimaan gudang:
/// Buat PR -> Detail PR -> Buat GRN -> Detail GRN & Koreksi Qty.
/// ============================================================================
class SiklusPembelianBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<SiklusPembelianController>()) {
      Get.lazyPut<SiklusPembelianController>(
        () => SiklusPembelianController(),
        fenix: true,
      );
    }
  }
}
