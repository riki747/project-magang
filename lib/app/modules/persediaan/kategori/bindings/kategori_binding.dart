import 'package:get/get.dart';

import '../controllers/kategori_controller.dart';

/// ============================================================================
/// KATEGORI BINDING - Sub-Modul Kategori Produk (StockMaster WMS)
/// ============================================================================
/// Menggunakan `fenix: true` agar [KategoriController] dipakai bersama oleh
/// [KategoriView] (Kategori Produk) dan [RecoveryKategoriView] (Tong Sampah).
/// ============================================================================
class KategoriBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<KategoriController>()) {
      Get.lazyPut<KategoriController>(() => KategoriController(), fenix: true);
    }
  }
}
