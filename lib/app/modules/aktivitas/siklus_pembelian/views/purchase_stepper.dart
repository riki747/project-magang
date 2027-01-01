import 'package:flutter/material.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';

/// ============================================================================
/// PURCHASE TRACKING STEPPER - Widget Garis Alur Siklus Pembelian (4 Tahap)
/// ============================================================================
/// Menampilkan progress tracking alur pembelian khusus Role Gudang:
///   1. PR Diajukan  ->  2. Persetujuan / PO  ->  3. Penerimaan (GRN)  ->  4. Selesai
///
/// Menjaga konsistensi visual dengan `SalesTrackingStepper` pada Siklus Penjualan.
/// ============================================================================
class PurchaseTrackingStepper extends StatelessWidget {
  final int activeStep; // 1, 2, 3, atau 4
  final bool step2Done;
  final bool useBoxOnStep3;
  final bool allCompleted;
  final String? step2Label;
  final String? step4Label;
  final String? poBadge; // Opsional, mis. 'PO: PUR2610-0001' di bawah Step 2

  const PurchaseTrackingStepper({
    super.key,
    required this.activeStep,
    this.step2Done = false,
    this.useBoxOnStep3 = false,
    this.allCompleted = false,
    this.step2Label,
    this.step4Label,
    this.poBadge,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    const emerald = Color(0xFF0E7C61);

    final labels = [
      'PR Diajukan',
      step2Label ?? 'Persetujuan / PO',
      'Penerimaan\n(GRN)',
      step4Label ?? 'Selesai',
    ];

    return WmsCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(labels.length * 2 - 1, (idx) {
              // Garis penghubung antar tahap
              if (idx.isOdd) {
                final leftStep = (idx ~/ 2) + 1;
                final lineDone = allCompleted ||
                    leftStep < activeStep ||
                    (leftStep == 1 && step2Done);
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 7),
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
              final isDone = allCompleted ||
                  step < activeStep ||
                  (step == 2 && step2Done);
              final isCurrent = !allCompleted && !isDone && step == activeStep;

              return SizedBox(
                width: 66,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // UI Lingkaran Indikator Step Pembelian
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isDone
                            ? emerald
                            : (isCurrent ? Colors.white : theme.backgroundColor),
                        border: Border.all(
                          color: (isDone || isCurrent)
                              ? emerald
                              : theme.borderColor,
                          width: isCurrent ? 2 : 1,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: isDone
                          ? const Icon(Icons.check_rounded,
                              size: 16, color: Colors.white)
                          : (isCurrent && useBoxOnStep3 && step == 3)
                              ? const Icon(Icons.inventory_2_outlined,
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
                      labels[step - 1],
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        height: 1.2,
                        fontWeight: (isDone || isCurrent)
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isCurrent
                            ? emerald
                            : (isDone
                                ? theme.textColor
                                : theme.secondaryTextColor),
                      ),
                    ),
                    if (step == 2 && poBadge != null && poBadge!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDFF5EC),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          poBadge!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 8.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0D7A5F),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
