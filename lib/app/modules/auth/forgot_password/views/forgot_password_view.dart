import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/password_strength_panel.dart';
import '../../../theme/theme_service.dart';
import '../controllers/forgot_password_controller.dart';

/// ============================================================================
/// FORGOT PASSWORD VIEW - StockMaster WMS
/// ============================================================================
/// Halaman pemulihan kata sandi petugas gudang (2 tahap):
/// - Tahap 1: Input email terdaftar -> tombol "Kirim Kode"
/// - Tahap 2: Input kode OTP + kata sandi baru -> kembali ke [Routes.LOGIN]
/// ============================================================================
class ForgotPasswordView extends GetView<ForgotPasswordController> {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final primary = theme.primaryColor;

    // Scaffold tidak dibungkus Obx agar tidak me-rebuild seluruh tree &
    // memicu assertion '_dependents.isEmpty: is not true' saat transisi stage.
    return Scaffold(
      backgroundColor: theme.backgroundColor,
      appBar: AppBar(
        backgroundColor: theme.headerColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded,
              color: primary, size: 20),
          onPressed: () {
            FocusManager.instance.primaryFocus?.unfocus();
            Get.back();
          },
        ),
        title: Text(
          'Lupa Kata Sandi',
          style: TextStyle(
            color: theme.textColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Obx(() {
                final sent = controller.isCodeSent.value;
                return Column(
                  children: [
                    Container(
                      height: 86,
                      width: 86,
                      decoration: BoxDecoration(
                        color: primary.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        sent
                            ? Icons.mark_email_read_rounded
                            : Icons.lock_reset_rounded,
                        size: 46,
                        color: primary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      sent ? 'Masukkan Kode Verifikasi' : 'Reset Kata Sandi',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: theme.textColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      sent
                          ? 'Masukkan kode OTP dari email beserta kata sandi baru Anda.'
                          : 'Masukkan email akun gudang terdaftar untuk menerima kode pemulihan.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.5,
                        color: theme.secondaryTextColor,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 28),

                    if (!sent) ...[
                      _FieldBox(
                        key: const ValueKey('forgot_email_input'),
                        controller: controller.emailC,
                        hint: 'Email akun gudang',
                        icon: Icons.email_outlined,
                        type: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 24),
                      _SubmitBtn(
                        label: 'Kirim Kode',
                        loading: controller.isLoading.value,
                        onPressed: controller.sendResetEmail,
                      ),
                    ] else ...[
                      _FieldBox(
                        key: const ValueKey('forgot_email_readonly'),
                        controller: controller.emailC,
                        hint: 'Email terdaftar',
                        icon: Icons.email_outlined,
                        enabled: false,
                      ),
                      const SizedBox(height: 12),
                      _FieldBox(
                        key: const ValueKey('forgot_token_input'),
                        controller: controller.tokenC,
                        hint: 'Kode OTP / Token',
                        icon: Icons.vpn_key_outlined,
                      ),
                      const SizedBox(height: 12),
                      _FieldBox(
                        key: const ValueKey('forgot_new_pass_input'),
                        controller: controller.newPasswordC,
                        hint: 'Kata sandi baru',
                        icon: Icons.lock_outline,
                        isPassword: controller.hideNewPass.value,
                        onToggleObscure: () => controller.hideNewPass.value =
                            !controller.hideNewPass.value,
                      ),
                      const SizedBox(height: 8),
                      // UI Progress Bar Kekuatan Password (sama dengan Profil)
                      WmsPasswordStrengthBar(state: controller.passwordState),
                      const SizedBox(height: 12),
                      _FieldBox(
                        key: const ValueKey('forgot_confirm_pass_input'),
                        controller: controller.confirmNewPasswordC,
                        hint: 'Konfirmasi kata sandi baru',
                        icon: Icons.lock_clock_outlined,
                        isPassword: controller.hideConfirmPass.value,
                        onToggleObscure: () => controller
                            .hideConfirmPass.value = !controller.hideConfirmPass.value,
                      ),
                      const SizedBox(height: 10),
                      // UI Checklist 4 Syarat Kata Sandi (sama dengan Profil)
                      WmsPasswordRequirements(state: controller.passwordState),
                      const SizedBox(height: 24),
                      _SubmitBtn(
                        label: 'Perbarui Kata Sandi',
                        loading: controller.isLoading.value,
                        onPressed: controller.resetPassword,
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: controller.isLoading.value
                            ? null
                            : () {
                                FocusManager.instance.primaryFocus?.unfocus();
                                controller.isCodeSent.value = false;
                              },
                        child: Text(
                          'Kirim Ulang Kode',
                          style: TextStyle(
                              color: primary, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ],
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldBox extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType type;
  final bool isPassword;
  final bool enabled;
  final VoidCallback? onToggleObscure;

  const _FieldBox({
    super.key,
    required this.controller,
    required this.hint,
    required this.icon,
    this.type = TextInputType.text,
    this.isPassword = false,
    this.enabled = true,
    this.onToggleObscure,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      decoration: BoxDecoration(
        color: enabled
            ? theme.cardColor
            : theme.cardColor.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.borderColor),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: type,
        enabled: enabled,
        style: TextStyle(color: theme.textColor, fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
              color: theme.secondaryTextColor.withValues(alpha: 0.75)),
          prefixIcon: Icon(icon, color: theme.primaryColor, size: 20),
          suffixIcon: onToggleObscure == null
              ? null
              : IconButton(
                  onPressed: onToggleObscure,
                  icon: Icon(
                    isPassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    size: 18,
                    color: theme.secondaryTextColor,
                  ),
                ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        ),
      ),
    );
  }
}

class _SubmitBtn extends StatelessWidget {
  final String label;
  final bool loading;
  final VoidCallback onPressed;

  const _SubmitBtn({
    required this.label,
    required this.loading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: ThemeService.to.primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: loading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2),
              )
            : Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
