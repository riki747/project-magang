import 'package:get/get.dart';

import '../controllers/laporan_stok_controller.dart';

class LaporanStokBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LaporanStokController>(() => LaporanStokController());
  }
}
