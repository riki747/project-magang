import 'package:get/get.dart';

import '../controllers/stok_produk_controller.dart';

/// ============================================================================
/// STOK PRODUK BINDING - Sub-Modul Persediaan (StockMaster WMS)
/// ============================================================================
/// Menggunakan `Get.lazyPut(..., fenix: true)` agar controller tetap hidup
/// dipakai bersama oleh StokProduk, RecoveryProduk, FormProduk, dan DetailProduk.
/// ============================================================================
class StokProdukBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<StokProdukController>()) {
      Get.lazyPut<StokProdukController>(() => StokProdukController(),
          fenix: true);
    }
  }
}
