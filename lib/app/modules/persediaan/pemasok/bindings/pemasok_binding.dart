import 'package:get/get.dart';

import '../controllers/pemasok_controller.dart';

class PemasokBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PemasokController>(() => PemasokController());
  }
}
