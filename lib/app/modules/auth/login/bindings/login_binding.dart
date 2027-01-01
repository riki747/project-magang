import 'package:get/get.dart';
import '../controllers/login_controller.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    // Gunakan lazyPut tanpa force-delete controller lama agar TextEditingController
    // tidak ter-dispose saat LoginView masih aktif di widget tree (mencegah
    // error "TextEditingController was used after being disposed",
    // "LoginController not found", dan "_dependents.isEmpty: is not true").
    Get.lazyPut<LoginController>(() => LoginController());
  }
}