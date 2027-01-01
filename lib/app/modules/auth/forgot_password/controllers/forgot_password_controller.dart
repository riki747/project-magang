import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../../../../widgets/password_strength_panel.dart';

/// ============================================================================
/// FORGOT PASSWORD CONTROLLER - StockMaster WMS
/// ============================================================================
/// Field Form:
/// - [emailC]              : Email akun petugas gudang terdaftar
/// - [tokenC]              : Kode OTP pemulihan dari email
/// - [newPasswordC]        : Kata sandi baru (pakai [PasswordStrengthState])
/// - [confirmNewPasswordC] : Konfirmasi kata sandi baru
///
/// Selaras dengan [ProfilController] -> memakai [PasswordStrengthState] bersama
/// (Sangat Lemah / Lemah / Cukup / Kuat + 4 checklist syarat keamanan).
///
/// Rencana Integrasi Backend & DB:
/// - Online  : Supabase Auth (`resetPasswordForEmail`, `verifyOTP`, `updateUser`)
/// - Offline : Hapus/perbarui sesi lokal Isar (`UserSession`) setelah reset.
/// ============================================================================
class ForgotPasswordController extends GetxController {
  final emailC = TextEditingController();
  final tokenC = TextEditingController();
  final newPasswordC = TextEditingController();
  final confirmNewPasswordC = TextEditingController();

  final isLoading = false.obs;
  final isCodeSent = false.obs;
  final hideNewPass = true.obs;
  final hideConfirmPass = true.obs;
  final passwordState = PasswordStrengthState();

  @override
  void onInit() {
    super.onInit();
    passwordState.bindControllers(newPasswordC, confirmNewPasswordC);
  }

  @override
  void onClose() {
    passwordState.unbindControllers();
    emailC.dispose();
    tokenC.dispose();
    newPasswordC.dispose();
    confirmNewPasswordC.dispose();
    super.onClose();
  }

  Future<void> sendResetEmail() async {
    if (emailC.text.trim().isEmpty) {
      _toast('Form Kosong', 'Email tidak boleh kosong.', Colors.red);
      return;
    }

    // Lepas fokus keyboard sebelum transisi form agar IME/TextField tidak
    // memicu assertion '_dependents.isEmpty: is not true' saat widget berganti.
    FocusManager.instance.primaryFocus?.unfocus();

    try {
      isLoading.value = true;
      // TODO (Supabase): await supabase.auth.resetPasswordForEmail(emailC.text.trim());
      await Future.delayed(const Duration(milliseconds: 500));
      isCodeSent.value = true;
      _toast('Email Dikirim (Demo)',
          'Kode verifikasi reset dikirim ke email Anda.', Colors.green);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> resetPassword() async {
    final token = tokenC.text.trim();
    final pass = newPasswordC.text.trim();
    final confirm = confirmNewPasswordC.text.trim();

    if (token.isEmpty || pass.isEmpty || confirm.isEmpty) {
      _toast('Form Kosong', 'Semua kolom wajib diisi.', Colors.red);
      return;
    }
    if (!passwordState.meetsAllRequiredRules) {
      _toast(
        'Kata Sandi Lemah',
        'Min. 8 karakter dengan huruf besar/kecil, angka & karakter khusus.',
        Colors.red,
      );
      return;
    }
    if (!passwordState.isPasswordMatch.value) {
      _toast('Tidak Cocok', 'Konfirmasi kata sandi tidak sesuai.', Colors.red);
      return;
    }

    try {
      isLoading.value = true;
      // TODO (Supabase + Isar):
      // 1. Verifikasi OTP -> update password di Supabase Auth.
      // 2. Bersihkan cache session lokal di Isar agar login ulang dengan password baru.
      await Future.delayed(const Duration(milliseconds: 500));

      // FIX ERROR: 'package:flutter/src/widgets/framework.dart':
      // Failed assertion: line 6271 pos 12: '_dependents.isEmpty': is not true.
      // Penyebab: navigasi (Get.offAllNamed) dipanggil saat TextField masih fokus
      // dan overlay Get.snackbar masih aktif, sehingga InheritedWidget /
      // TextEditingController ikut ter-dispose di tengah frame.
      // Solusi: unfocus keyboard & tutup semua snackbar sebelum navigasi,
      // gunakan Get.back() jika kembali ke LoginView, lalu tampilkan toast setelahnya.
      FocusManager.instance.primaryFocus?.unfocus();
      if (!Get.testMode) Get.closeAllSnackbars();

      if (Get.previousRoute == Routes.LOGIN) {
        Get.back();
      } else {
        Get.offAllNamed(Routes.LOGIN);
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        _toast('Berhasil (Demo)',
            'Kata sandi diperbarui. Silakan masuk kembali.', Colors.green);
      });
    } finally {
      isLoading.value = false;
    }
  }

  void _toast(String title, String msg, MaterialColor color) {
    if (!Get.testMode) Get.closeAllSnackbars();
    Get.snackbar(
      title,
      msg,
      backgroundColor: color.withValues(alpha: 0.12),
      colorText: color.shade800,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }
}
