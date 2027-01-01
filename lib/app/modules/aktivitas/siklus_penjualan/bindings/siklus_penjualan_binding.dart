import 'package:get/get.dart';

import '../controllers/siklus_penjualan_controller.dart';

/// ============================================================================
/// SIKLUS PENJUALAN BINDING - Sub-Modul Aktivitas (StockMaster WMS)
/// ============================================================================
/// Menggunakan `fenix: true` agar [SiklusPenjualanController] menjaga state
/// alur berurutan 4 langkah: Proses Pengepakan -> Detail Pengepakan ->
/// Buat Surat Jalan -> Detail Surat Jalan & POD.
/// ============================================================================
class SiklusPenjualanBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<SiklusPenjualanController>()) {
      Get.lazyPut<SiklusPenjualanController>(() => SiklusPenjualanController(),
          fenix: true);
    }
  }
}
