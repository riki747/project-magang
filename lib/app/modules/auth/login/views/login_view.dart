import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../theme/theme_service.dart';
import '../controllers/login_controller.dart';

/// ============================================================================
/// LOGIN VIEW - StockMaster WMS
/// ============================================================================
/// Berisi form login khusus Petugas Gudang:
/// - Logo tanpa teks (`assets/images/logo_new.png`)
/// - Field Email / Nama Pengguna (`controller.emailC`)
/// - Field Kata Sandi dengan toggle tampil/sembunyi (`controller.passC`)
/// - Indikator validasi minimal 6 karakter & tautan Lupa Kata Sandi
/// - Tombol "Masuk ke Sistem" -> menuju halaman Beranda Gudang ([Routes.HOME])
/// ============================================================================
class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    const emerald = ThemeService.defaultPrimary;
    const darkEmerald = ThemeService.darkEmerald;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Dekorasi lengkung mint lembut di sudut atas kiri & kanan
          Positioned(top: -90, left: -75, child: _cornerCircle(220)),
          Positioned(top: -115, right: -80, child: _cornerCircle(260)),

          SafeArea(
            child: LayoutBuilder(
              builder: (_, constraints) => SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                    maxWidth: 440,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      children: [
                        const Spacer(flex: 2),

                        // Logo Gudang tanpa teks
                        SizedBox(
                          height: 112,
                          width: 112,
                          child: ClipRect(
                            child: Transform.scale(
                              scale: 1.5,
                              child: Image.asset(
                                'assets/images/logo_new.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),

                        const Text(
                          'Masuk Akun Gudang',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            color: ThemeService.darkText,
                            letterSpacing: -0.4,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Masuk untuk mengelola operasional gudang & stok',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.5,
                            color: ThemeService.mutedText,
                          ),
                        ),
                        const SizedBox(height: 28),

                        // Input Email / Username
                        _LoginInputCard(
                          controller: controller.emailC,
                          label: 'Email atau Nama Pengguna',
                          hint: 'Contoh: rhiki@stockmaster.com',
                          icon: Icons.mail_outline_rounded,
                          keyboardType: TextInputType.emailAddress,
                        ),
                        const SizedBox(height: 14),

                        // Input Kata Sandi
                        Obx(
                          () => _LoginInputCard(
                            controller: controller.passC,
                            label: 'Kata Sandi',
                            hint: '........',
                            icon: Icons.lock_outline_rounded,
                            obscureText: controller.isPasswordHidden.value,
                            onToggleObscure: controller.togglePasswordVisibility,
                            onChanged: controller.checkPassword,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Indikator minimal 6 karakter
                        Obx(() {
                          final valid = controller.isPasswordValid.value;
                          return Row(
                            children: [
                              const SizedBox(width: 4),
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: valid
                                      ? emerald
                                      : const Color(0xFF9FB0AA),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Minimal 6 karakter*',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: valid
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                                  color: valid
                                      ? emerald
                                      : ThemeService.mutedText,
                                ),
                              ),
                            ],
                          );
                        }),

                        // Tautan Lupa Kata Sandi -> Routes.FORGOT_PASSWORD
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: controller.goToForgotPassword,
                            child: const Text(
                              'Lupa Kata Sandi?',
                              style: TextStyle(
                                color: darkEmerald,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Tombol Utama Masuk ke Sistem
                        Obx(
                          () => SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                gradient: const LinearGradient(
                                  colors: [darkEmerald, Color(0xFF138E6E)],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: emerald.withValues(alpha: 0.28),
                                    blurRadius: 14,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: controller.isLoading.value
                                    ? null
                                    : controller.login,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                ),
                                child: controller.isLoading.value
                                    ? const SizedBox(
                                        width: 22,
                                        height: 22,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.2,
                                        ),
                                      )
                                    : const Text(
                                        'Masuk ke Sistem',
                                        style: TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w700,
                                          color: Colors.white,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ),

                        const Spacer(flex: 3),

                        const Padding(
                          padding: EdgeInsets.only(bottom: 18, top: 20),
                          child: Text(
                            'Akses khusus Petugas Gudang (Warehouse Officer) | v1.0.0',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF8A9994),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _cornerCircle(double size) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF10B981).withValues(alpha: 0.05),
          border: Border.all(
            color: const Color(0xFF10B981).withValues(alpha: 0.14),
          ),
        ),
      );
}

/// Kartu input bertumpuk (label di atas hint) agar kode ringkas & konsisten
class _LoginInputCard extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final bool obscureText;
  final VoidCallback? onToggleObscure;
  final ValueChanged<String>? onChanged;

  const _LoginInputCard({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.onToggleObscure,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5EEEA)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0E7C61).withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: ThemeService.defaultPrimary, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: ThemeService.darkText,
                  ),
                ),
                TextField(
                  controller: controller,
                  keyboardType: keyboardType,
                  obscureText: obscureText,
                  onChanged: onChanged,
                  style: const TextStyle(
                    fontSize: 14,
                    color: ThemeService.darkText,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.only(top: 3, bottom: 2),
                    border: InputBorder.none,
                    hintText: hint,
                    hintStyle: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF94A39E),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (onToggleObscure != null)
            IconButton(
              visualDensity: VisualDensity.compact,
              onPressed: onToggleObscure,
              icon: Icon(
                obscureText
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: ThemeService.mutedText,
                size: 20,
              ),
            ),
        ],
      ),
    );
  }
}
