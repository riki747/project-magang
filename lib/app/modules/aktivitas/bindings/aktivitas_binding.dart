import 'package:get/get.dart';

import '../controllers/aktivitas_controller.dart';
import '../siklus_pembelian/controllers/siklus_pembelian_controller.dart';
import '../siklus_penjualan/controllers/siklus_penjualan_controller.dart';

class AktivitasBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AktivitasController>(() => AktivitasController());
    if (!Get.isRegistered<SiklusPenjualanController>()) {
      Get.lazyPut<SiklusPenjualanController>(() => SiklusPenjualanController(),
          fenix: true);
    }
    if (!Get.isRegistered<SiklusPembelianController>()) {
      Get.lazyPut<SiklusPembelianController>(() => SiklusPembelianController(),
          fenix: true);
    }
  }
}
