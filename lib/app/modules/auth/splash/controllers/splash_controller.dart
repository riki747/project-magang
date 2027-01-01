import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';

/// ============================================================================
/// SPLASH CONTROLLER - StockMaster WMS
/// ============================================================================
/// Alur Inisialisasi:
/// 1. (Rencana Isar DB) Cek apakah ada session Petugas Gudang tersimpan offline.
/// 2. (Rencana Supabase) Validasi token/sesi online bila perangkat terhubung.
/// 3. Navigasi otomatis menuju:
///    - [Routes.HOME]  -> jika user sudah login.
///    - [Routes.LOGIN] -> jika belum login (mode demo UI saat ini).
/// ============================================================================
class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _startSplash();
  }

  Future<void> _startSplash() async {
    // TODO (Isar & Supabase): Cek session lokal Isar -> validasi ke Supabase Auth
    // final hasSession = await IsarService.to.hasActiveUserSession();
    // await Future.delayed(const Duration(milliseconds: 2500));
    // Get.offAllNamed(hasSession ? Routes.HOME : Routes.LOGIN);

    await Future.delayed(const Duration(milliseconds: 2500));
    Get.offAllNamed(Routes.LOGIN);
  }
}
