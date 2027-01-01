import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';

/// ============================================================================
/// SALES TRACKING STEPPER - Widget Garis Alur Siklus Penjualan (4 Tahap)
/// ============================================================================
/// Menampilkan progress tracking bergaya e-commerce:
///   1. Faktur  ->  2. Pengepakan  ->  3. Surat Jalan  ->  4. POD (Diterima)
///
/// [activeStep]:
///   2 -> Faktur ✓, Pengepakan aktif (Proses Pengepakan)
///   3 -> Faktur ✓, Pengepakan ✓, Surat Jalan aktif (Detail Pengepakan / Buat SJ)
///   4 -> Semua tahap ✓ selesai (Detail Surat Jalan & POD)
/// ============================================================================
class SalesTrackingStepper extends StatelessWidget {
  final int activeStep; // 2, 3, atau 4
  final bool useTruckOnStep3;
  final bool allCompleted;

  const SalesTrackingStepper({
    super.key,
    required this.activeStep,
    this.useTruckOnStep3 = false,
    this.allCompleted = false,
  });

  static const _labels = [
    'Faktur',
    'Pengepakan',
    'Surat Jalan',
    'POD (Diterima)',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    const emerald = Color(0xFF0E7C61);

    return WmsCard(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Row(
        children: List.generate(_labels.length * 2 - 1, (idx) {
          // Elemen ganjil adalah garis/panah penghubung antar tahap
          if (idx.isOdd) {
            final leftStep = (idx ~/ 2) + 1;
            final lineDone = allCompleted || leftStep < activeStep;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 18),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 2,
                        color: lineDone ? emerald : theme.borderColor,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_rounded,
                      size: 12,
                      color: lineDone ? emerald : theme.secondaryTextColor,
                    ),
                  ],
                ),
              ),
            );
          }

          final step = (idx ~/ 2) + 1;
          final isDone = allCompleted || step < activeStep;
          final isCurrent = !allCompleted && step == activeStep;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // UI Lingkaran Indikator Step
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDone
                      ? emerald
                      : (isCurrent ? Colors.white : theme.backgroundColor),
                  border: Border.all(
                    color: (isDone || isCurrent) ? emerald : theme.borderColor,
                    width: isCurrent ? 2 : 1,
                  ),
                ),
                alignment: Alignment.center,
                child: isDone
                    ? const Icon(Icons.check_rounded,
                        size: 16, color: Colors.white)
                    : (isCurrent && useTruckOnStep3 && step == 3)
                        ? const Icon(Icons.local_shipping_outlined,
                            size: 15, color: emerald)
                        : Text(
                            '$step',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: isCurrent
                                  ? emerald
                                  : theme.secondaryTextColor,
                            ),
                          ),
              ),
              const SizedBox(height: 5),
              Text(
                _labels[step - 1],
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight:
                      (isDone || isCurrent) ? FontWeight.w700 : FontWeight.w500,
                  color: isCurrent
                      ? emerald
                      : (isDone ? theme.textColor : theme.secondaryTextColor),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

/// Overlay loading transisi antar langkah Siklus Penjualan.
/// Menggunakan efek blur + spinner melingkar di tengah layar (tanpa teks dan
/// tanpa membuka route dialog baru) agar selaras dengan animasi reload & splash.
class SalesLoadingOverlay extends StatelessWidget {
  final bool isLoading;
  final Widget child;

  const SalesLoadingOverlay({
    super.key,
    required this.isLoading,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Positioned.fill(
            child: AbsorbPointer(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                child: ColoredBox(
                  color: Colors.black.withValues(alpha: 0.22),
                  child: const Center(
                    child: SizedBox(
                      width: 34,
                      height: 34,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF10B981),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
