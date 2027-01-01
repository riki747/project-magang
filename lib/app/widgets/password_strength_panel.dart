import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/theme/theme_service.dart';

/// ============================================================================
/// PASSWORD STRENGTH STATE & UI PANEL - Shared Helper (StockMaster WMS)
/// ============================================================================
/// Dipakai bersama oleh [ProfilController] (Ubah Kata Sandi) dan
/// [ForgotPasswordController] (Reset Kata Sandi) agar aturan validasi kata
/// sandi seragam tanpa duplikasi logika:
/// - Skor 0..5 -> Sangat Lemah / Lemah / Cukup / Kuat
/// - Checklist 4 syarat: Minimal 8 karakter, Huruf besar & kecil, Angka, Simbol
/// - Deteksi kecocokan konfirmasi kata sandi ([isPasswordMatch])
/// ============================================================================
class PasswordStrengthState {
  final passwordStrength = 0.obs;
  final confirmPassword = ''.obs;
  final isPasswordMatch = false.obs;
  final hasMinLength = false.obs;
  final hasUppercase = false.obs;
  final hasLowercase = false.obs;
  final hasNumber = false.obs;
  final hasSpecialChar = false.obs;

  late final TextEditingController newPassController;
  late final TextEditingController confirmPassController;

  void bindControllers(
    TextEditingController newPassC,
    TextEditingController confirmPassC,
  ) {
    newPassController = newPassC;
    confirmPassController = confirmPassC;
    newPassController.addListener(_validatePassword);
    confirmPassController.addListener(_validateConfirmPassword);
  }

  void unbindControllers() {
    newPassController.removeListener(_validatePassword);
    confirmPassController.removeListener(_validateConfirmPassword);
  }

  void _validatePassword() {
    final pass = newPassController.text;
    hasMinLength.value = pass.length >= 8;
    hasUppercase.value = pass.contains(RegExp(r'[A-Z]'));
    hasLowercase.value = pass.contains(RegExp(r'[a-z]'));
    hasNumber.value = pass.contains(RegExp(r'[0-9]'));
    hasSpecialChar.value = pass.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    int score = 0;
    if (hasMinLength.value) score++;
    if (hasUppercase.value && hasLowercase.value) score++;
    if (hasNumber.value) score++;
    if (hasSpecialChar.value) score++;
    if (pass.length >= 12) score++;
    passwordStrength.value = score;

    _validateConfirmPassword();
  }

  void _validateConfirmPassword() {
    confirmPassword.value = confirmPassController.text;
    isPasswordMatch.value = newPassController.text.isNotEmpty &&
        newPassController.text == confirmPassController.text;
  }

  bool get meetsAllRequiredRules =>
      hasMinLength.value &&
      hasUppercase.value &&
      hasLowercase.value &&
      hasNumber.value &&
      hasSpecialChar.value;

  String get passwordStrengthLabel {
    switch (passwordStrength.value) {
      case 1:
      case 2:
        return 'Lemah';
      case 3:
      case 4:
        return 'Cukup';
      case 5:
        return 'Kuat';
      default:
        return 'Sangat Lemah';
    }
  }
}

/// UI Progress Bar Kekuatan Kata Sandi (Sangat Lemah / Lemah / Cukup / Kuat)
class WmsPasswordStrengthBar extends StatelessWidget {
  final PasswordStrengthState state;
  const WmsPasswordStrengthBar({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Obx(() {
      final strength = state.passwordStrength.value;
      final Color barColor;
      if (strength <= 2) {
        barColor = const Color(0xFFEF4444);
      } else if (strength <= 4) {
        barColor = const Color(0xFFF59E0B);
      } else {
        barColor = const Color(0xFF10B981);
      }

      return Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: strength / 5.0,
                minHeight: 4.5,
                backgroundColor: theme.borderColor,
                valueColor: AlwaysStoppedAnimation<Color>(barColor),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            state.passwordStrengthLabel,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: barColor,
            ),
          ),
        ],
      );
    });
  }
}

/// UI Checklist 4 Syarat Kata Sandi + Status Kecocokan Konfirmasi
class WmsPasswordRequirements extends StatelessWidget {
  final PasswordStrengthState state;
  const WmsPasswordRequirements({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ReqRow('Minimal 8 karakter', state.hasMinLength.value),
          const SizedBox(height: 4),
          _ReqRow(
            'Huruf besar & kecil',
            state.hasUppercase.value && state.hasLowercase.value,
          ),
          const SizedBox(height: 4),
          _ReqRow('Mengandung angka', state.hasNumber.value),
          const SizedBox(height: 4),
          _ReqRow(
            'Karakter khusus (!@#\$%^&*)',
            state.hasSpecialChar.value,
          ),
          if (state.confirmPassword.value.isNotEmpty) ...[
            const SizedBox(height: 4),
            _ReqRow(
              state.isPasswordMatch.value
                  ? 'Konfirmasi kata sandi cocok'
                  : 'Konfirmasi kata sandi belum cocok',
              state.isPasswordMatch.value,
            ),
          ],
        ],
      ),
    );
  }
}

class _ReqRow extends StatelessWidget {
  final String text;
  final bool isValid;
  const _ReqRow(this.text, this.isValid);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Row(
      children: [
        Icon(
          isValid
              ? Icons.check_circle_rounded
              : Icons.radio_button_unchecked_rounded,
          size: 14,
          color: isValid ? const Color(0xFF0E8A68) : theme.secondaryTextColor,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 11.5,
              color: isValid ? theme.textColor : theme.secondaryTextColor,
              fontWeight: isValid ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}
