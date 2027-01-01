import 'package:get/get.dart';

import '../controllers/tugas_wms_controller.dart';

class TugasWmsBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<TugasWmsController>()) {
      Get.lazyPut<TugasWmsController>(
        () => TugasWmsController(),
        fenix: true,
      );
    }
  }
}
