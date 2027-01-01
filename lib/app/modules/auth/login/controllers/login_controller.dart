import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/auth_repository.dart';
import '../../../../routes/app_pages.dart';

/// ============================================================================
/// LOGIN CONTROLLER - StockMaster WMS (Khusus Petugas Gudang)
/// ============================================================================
/// Tahap 1 Integrasi DB:
/// - Saat Supabase aktif (`--dart-define-from-file=supabase/env.json`):
///   1. `supabase.auth.signInWithPassword(email, password)`
///   2. Ambil profil petugas dari `warehouse_officers` berdasarkan `auth_user_id`
///   3. Simpan sesi ke Isar (`AuthSessionLocal` & `OfficerProfileLocal`)
///   4. Jalankan initial pull sync Master Data & Persediaan (via `v_products_gudang`)
/// - Saat Supabase env belum diset (mis. demo UI / `flutter test`):
///   otomatis berjalan dalam mode demo lokal agar UI tetap bisa diuji.
/// ============================================================================
class LoginController extends GetxController {
  final emailC = TextEditingController();
  final passC = TextEditingController();

  final isLoading = false.obs;
  final isPasswordHidden = true.obs;
  final isPasswordValid = false.obs;

  @override
  void onClose() {
    emailC.dispose();
    passC.dispose();
    super.onClose();
  }

  void togglePasswordVisibility() =>
      isPasswordHidden.value = !isPasswordHidden.value;

  void checkPassword(String value) =>
      isPasswordValid.value = value.trim().length >= 6;

  void goToForgotPassword() => Get.toNamed(Routes.FORGOT_PASSWORD);

  Future<void> login() async {
    final email = emailC.text.trim();
    final pass = passC.text.trim();

    if (email.isEmpty || pass.isEmpty) {
      _showAlert(
        'Form Belum Lengkap',
        'Email dan kata sandi wajib diisi.',
        Colors.orange,
      );
      return;
    }
    if (pass.length < 6) {
      _showAlert(
        'Kata Sandi Terlalu Pendek',
        'Kata sandi minimal 6 karakter.',
        Colors.red,
      );
      return;
    }

    try {
      isLoading.value = true;

      if (AuthRepository.isSupabaseConfigured) {
        // DEBUG TERMINAL: Mencatat proses login ke Supabase untuk memudahkan
        // pelacakan saat terjadi gagal autentikasi atau masalah koneksi.
        debugPrint('[LoginController] Memulai login Supabase untuk: $email');
        final result = await AuthRepository.signIn(
          email: email,
          password: pass,
        );
        if (!result.ok) {
          // Pop-up gagal login juga otomatis mencetak detail error ke terminal
          // melalui _showAlert().
          _showAlert(
            'Gagal Masuk',
            result.error ?? 'Email atau kata sandi tidak sesuai.',
            Colors.red,
          );
          return;
        }
        debugPrint('[LoginController] Login Supabase berhasil: $email');
      } else if (!Get.testMode) {
        // Cegah login palsu (password salah tetap masuk) saat env.json belum dimuat.
        debugPrint(
          '[LoginController][BLOCKED] Supabase belum aktif! Jalankan dengan '
          '--dart-define-from-file=supabase/env.json',
        );
        _showAlert(
          'Supabase Belum Aktif',
          'Jalankan aplikasi dengan:\nflutter run --dart-define-from-file=supabase/env.json',
          Colors.red,
        );
        return;
      } else {
        // Khusus `flutter test` (tanpa env.json) tetap gunakan simulasi UI
        await Future.delayed(const Duration(milliseconds: 500));
      }

      FocusManager.instance.primaryFocus?.unfocus();
      if (!Get.testMode) Get.closeAllSnackbars();
      Get.offAllNamed(Routes.HOME);
    } catch (e, stackTrace) {
      // DEBUG TERMINAL: Menangkap error tak terduga saat proses login agar
      // detail exception + stackTrace tampil di terminal dan user tetap
      // mendapat pop-up pemberitahuan.
      debugPrint('[LoginController][ERROR] Exception saat login: $e');
      debugPrint('[LoginController][STACKTRACE] $stackTrace');
      _showAlert(
        'Terjadi Kesalahan',
        'Tidak dapat memproses login: $e',
        Colors.red,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Menampilkan pop-up snackbar ke user sekaligus mencetak log ke terminal.
  /// Fungsi debug di sini memastikan setiap pop-up error/validasi yang muncul
  /// di layar juga langsung terlihat di terminal/Run console.
  void _showAlert(String title, String message, MaterialColor color) {
    debugPrint('[LoginController][POPUP] $title: $message');
    Get.snackbar(
      title,
      message,
      backgroundColor: color.withValues(alpha: 0.12),
      colorText: color.shade800,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }
}
