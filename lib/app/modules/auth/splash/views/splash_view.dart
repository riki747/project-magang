import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/splash_controller.dart';

/// ============================================================================
/// SPLASH VIEW - StockMaster WMS
/// ============================================================================
/// Menampilkan halaman pembuka bertema Emerald Gudang dengan logo `logo_new.png`.
/// Navigasi otomatis ditangani oleh [SplashController] menuju halaman Login
/// (atau Beranda jika sesi sudah tersimpan di Isar/Supabase).
/// ============================================================================
class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF10644E),
              Color(0xFF0A4A3A),
              Color(0xFF07382B),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Dekorasi latar lembut bertema gudang
            Positioned(
              top: -70,
              right: -70,
              child: _glowBlob(240, 0.05),
            ),
            Positioned(
              top: 75,
              right: -10,
              child: Icon(
                Icons.shelves,
                size: 160,
                color: Colors.white.withValues(alpha: 0.06),
              ),
            ),
            Positioned(
              top: 230,
              left: 24,
              child: Icon(
                Icons.inventory_2_outlined,
                size: 46,
                color: Colors.white.withValues(alpha: 0.09),
              ),
            ),
            Positioned(
              bottom: -110,
              left: -90,
              child: _glowBlob(280, 0.05),
            ),
            Positioned(
              bottom: 120,
              right: 28,
              child: Icon(
                Icons.inventory_2_outlined,
                size: 52,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),

            // Konten utama splash
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
                child: Column(
                  children: [
                    const Spacer(flex: 3),

                    // Logo tanpa teks dengan bingkai glow bersih
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0.8, end: 1.0),
                      duration: const Duration(milliseconds: 800),
                      curve: Curves.easeOutBack,
                      builder: (_, scale, child) =>
                          Transform.scale(scale: scale, child: child),
                      child: Container(
                        width: 118,
                        height: 118,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF34D399)
                                  .withValues(alpha: 0.35),
                              blurRadius: 34,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Transform.scale(
                            scale: 1.52,
                            child: Image.asset(
                              'assets/images/logo_new.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Nama Aplikasi dengan garis aksen kiri-kanan
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _accentLine(toRight: true),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            'StockMaster WMS',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 27,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.4,
                            ),
                          ),
                        ),
                        _accentLine(toRight: false),
                      ],
                    ),

                    const SizedBox(height: 10),
                    const Text(
                      'Sistem Manajemen Gudang & Logistik Pintar',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Akses Inventori & Tugas Operasional Real-Time',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.72),
                        fontSize: 12.5,
                      ),
                    ),

                    const Spacer(flex: 3),

                    // Indikator memuat & versi aplikasi
                    const SizedBox(
                      width: 30,
                      height: 30,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.8,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF6EE7B7),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Memuat sistem... v1.0.0',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.78),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      '© 2026 StockMaster WMS',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.55),
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _glowBlob(double size, double opacity) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: opacity),
        ),
      );

  static Widget _accentLine({required bool toRight}) => Expanded(
        child: Container(
          height: 2.5,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            gradient: LinearGradient(
              colors: toRight
                  ? [Colors.transparent, const Color(0xFF6EE7B7)]
                  : [const Color(0xFF6EE7B7), Colors.transparent],
            ),
          ),
        ),
      );
}
