import 'package:get/get.dart';

import '../controllers/gudang_controller.dart';

/// ============================================================================
/// GUDANG BINDING - Sub-Modul Kelola Gudang (StockMaster WMS)
/// ============================================================================
/// Menggunakan `fenix: true` agar [GudangController] dipakai bersama oleh
/// [GudangView] (Kelola Gudang) dan [RecoveryGudangView] (Tong Sampah Gudang).
/// ============================================================================
class GudangBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<GudangController>()) {
      Get.lazyPut<GudangController>(() => GudangController(), fenix: true);
    }
  }
}
