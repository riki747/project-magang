import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import '../tugas_wms/controllers/tugas_wms_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
    if (!Get.isRegistered<TugasWmsController>()) {
      Get.lazyPut<TugasWmsController>(
        () => TugasWmsController(),
        fenix: true,
      );
    }
  }
}
