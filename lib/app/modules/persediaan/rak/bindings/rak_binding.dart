import 'package:get/get.dart';

import '../controllers/rak_controller.dart';

/// ============================================================================
/// RAK BINDING - Sub-Modul Rak & Lokasi (StockMaster WMS)
/// ============================================================================
/// Menggunakan `fenix: true` agar [RakController] dipakai bersama oleh
/// [RakView] (Kelola Rak) dan [RecoveryRakView] (Tong Sampah Rak).
/// ============================================================================
class RakBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<RakController>()) {
      Get.lazyPut<RakController>(() => RakController(), fenix: true);
    }
  }
}
