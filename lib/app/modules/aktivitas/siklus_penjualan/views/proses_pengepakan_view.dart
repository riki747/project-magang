import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/siklus_penjualan_controller.dart';
import 'sales_stepper.dart';

/// ============================================================================
/// PROSES PENGEPAKAN VIEW (STEP 2) - Siklus Penjualan (StockMaster WMS)
/// ============================================================================
/// Dibuka saat petugas klik "Mulai Packing" pada faktur di [AktivitasView].
/// Berisi:
/// - Stepper 4 tahap (Step 2: Pengepakan aktif)
/// - Info Faktur & Tanggal/Catatan Pengepakan
/// - Daftar Koli (`Koli-1`, tambah/edit/hapus item koli, QTY, Satuan, Dimensi)
/// - Tombol "Simpan Draf" & "Simpan & Finalisasi" -> [DetailPengepakanView]
/// ============================================================================
class ProsesPengepakanView extends GetView<SiklusPenjualanController> {
  const ProsesPengepakanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;

      return SalesLoadingOverlay(
        isLoading: controller.isActionLoading.value,
        child: Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Proses Pengepakan
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Proses Pengepakan',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            // UI Garis Alur Tracking (Step 2: Pengepakan Aktif)
            const SalesTrackingStepper(activeStep: 2),
            const SizedBox(height: 12),

            // UI Kartu Info Faktur yang Sedang Dipacking
            WmsCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F4EE),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.description_outlined,
                        color: Color(0xFF0E7C61), size: 21),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Faktur: ${controller.invoiceCode.value} – ${controller.customerName.value}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Pastikan jumlah dan fisik barang telah sesuai sebelum menyimpan packing list.',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: theme.secondaryTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Tanggal Pengepakan (terkunci hari ini) & Catatan Opsional
            WmsCard(
              child: Row(
                children: [
                  Expanded(
                    child: _PackField(
                      label: 'TANGGAL PENGEPAKAN',
                      controller: controller.packDateC,
                      prefixIcon: Icons.calendar_today_outlined,
                      readOnly: true,
                      suffixIcon: Icons.lock_outline_rounded,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _PackField(
                      label: 'CATATAN (OPSIONAL)',
                      controller: controller.packNoteC,
                      hint: 'Tulis catatan...',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Read-Only Daftar Item Pesanan Faktur (Target Packing)
            // Pekerja gudang hanya boleh mengepak item sesuai daftar ini.
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.fact_check_outlined,
                          size: 17, color: Color(0xFF0E7C61)),
                      const SizedBox(width: 6),
                      Text(
                        'Daftar Pesanan Faktur (Target)',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...controller.invoiceTargetItems.map((target) {
                    final packed = controller.packedQtyForSku(target.sku);
                    final isMatch = packed == target.qty;
                    final isOver = packed > target.qty;
                    final badgeColor = isMatch
                        ? const Color(0xFFDFF5EC)
                        : (isOver
                            ? const Color(0xFFFBE0E0)
                            : const Color(0xFFFEF3C7));
                    final badgeFg = isMatch
                        ? const Color(0xFF0D7A5F)
                        : (isOver
                            ? const Color(0xFFC5221F)
                            : const Color(0xFFB45309));
                    final badgeText = isMatch
                        ? 'Sesuai ($packed/${target.qty})'
                        : '$packed/${target.qty} ${target.unit}';

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  target.productName,
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: theme.textColor,
                                  ),
                                ),
                                Text(
                                  '${target.sku} • Pesanan: ${target.qty} ${target.unit}'
                                  '${target.availableStock != null ? ' • Stok Gudang: ${target.availableStock} ${target.unit}' : ''}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: (target.availableStock != null &&
                                            target.availableStock! < target.qty)
                                        ? const Color(0xFFC5221F)
                                        : theme.secondaryTextColor,
                                    fontWeight: (target.availableStock != null &&
                                            target.availableStock! < target.qty)
                                        ? FontWeight.w700
                                        : FontWeight.w400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          WmsStatusPill(
                            label: badgeText,
                            bg: badgeColor,
                            fg: badgeFg,
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // UI Header Section Pengepakan Barang (tanpa tambah barang bebas di luar faktur)
            const WmsSectionTitle(
              title: 'Pengepakan Barang per Koli',
              subtitle: 'Gunakan Pecah Koli jika 1 item dibagi ke beberapa kardus.',
              accentColor: Color(0xFF0E5C49),
            ),
            const SizedBox(height: 10),

            // UI Daftar Kartu Koli Pengepakan Barang
            ...List.generate(controller.koliItems.length, (i) {
              final koli = controller.koliItems[i];
              final sameSkuCount = controller.koliItems
                  .where((k) => k.sku == koli.sku)
                  .length;
              final presetLabel =
                  controller.presetLabelForDimension(koli.dimension);

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: WmsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          WmsStatusPill(
                            label: koli.koliLabel,
                            bg: const Color(0xFFDFF5EC),
                            fg: const Color(0xFF0D7A5F),
                          ),
                          const Spacer(),
                          if (koli.qty > 1)
                            InkWell(
                              onTap: () => controller.splitKoliItem(i),
                              borderRadius: BorderRadius.circular(8),
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 3),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.call_split_rounded,
                                        size: 15, color: Color(0xFF0E7C61)),
                                    SizedBox(width: 4),
                                    Text(
                                      'Pecah Koli',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0E7C61),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          if (sameSkuCount > 1) ...[
                            const SizedBox(width: 6),
                            Tooltip(
                              message: 'Hapus Koli Pecahan',
                              child: InkWell(
                                onTap: () => controller.removeKoliItem(i),
                                borderRadius: BorderRadius.circular(8),
                                child: Padding(
                                  padding: const EdgeInsets.all(4),
                                  child: Icon(Icons.delete_outline_rounded,
                                      size: 19,
                                      color: theme.secondaryTextColor),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        koli.productName,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${controller.invoiceCode.value} • ${koli.sku}',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: theme.secondaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // UI Input QTY & Satuan Terkunci (sesuai faktur kasir/sales)
                      Row(
                        children: [
                          Expanded(
                            child: _InlineKoliInput(
                              key: ValueKey('qty_${koli.koliLabel}_${koli.qty}'),
                              label: 'QTY',
                              initial: '${koli.qty}',
                              keyboardType: TextInputType.number,
                              onChanged: (v) {
                                final parsed = int.tryParse(v);
                                if (parsed != null && parsed >= 1) {
                                  koli.qty = parsed;
                                  controller.koliItems.refresh();
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('SATUAN (TERKUNCI)',
                                    style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        color: theme.secondaryTextColor)),
                                const SizedBox(height: 5),
                                Container(
                                  height: 40,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: theme.backgroundColor,
                                    borderRadius: BorderRadius.circular(10),
                                    border:
                                        Border.all(color: theme.borderColor),
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          koli.unit,
                                          style: TextStyle(
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w700,
                                            color: theme.textColor,
                                          ),
                                        ),
                                      ),
                                      Icon(Icons.lock_outline_rounded,
                                          size: 15,
                                          color: theme.secondaryTextColor),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // UI Pilihan Wadah / Dimensi (Preset Kardus + opsi Custom)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('WADAH / DIMENSI PACKING',
                              style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                  color: theme.secondaryTextColor)),
                          const SizedBox(height: 5),
                          Container(
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: theme.borderColor),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: presetLabel,
                                isExpanded: true,
                                style: TextStyle(
                                    fontSize: 12.5, color: theme.textColor),
                                items: SiklusPenjualanController
                                    .dimensionPresets
                                    .map((p) => DropdownMenuItem(
                                          value: p.label,
                                          child: Text(p.label),
                                        ))
                                    .toList(),
                                onChanged: (selectedLabel) {
                                  if (selectedLabel == null) return;
                                  final preset = SiklusPenjualanController
                                      .dimensionPresets
                                      .firstWhere((e) => e.label == selectedLabel);
                                  if (preset.dimension.isNotEmpty) {
                                    koli.dimension = preset.dimension;
                                  } else {
                                    // Reset ke string kosong saat pindah ke Custom agar wajib diisi
                                    if (SiklusPenjualanController
                                        .dimensionPresets
                                        .any((e) => e.dimension == koli.dimension)) {
                                      koli.dimension = '';
                                    }
                                  }
                                  controller.koliItems.refresh();
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (presetLabel == 'Custom') ...[
                        const SizedBox(height: 10),
                        _InlineKoliInput(
                          key: ValueKey('dim_custom_${i}_${koli.koliLabel}_${koli.sku}'),
                          label: 'DIMENSI CUSTOM (PxLxT) *',
                          initial:
                              koli.dimension == 'Custom' ? '' : koli.dimension,
                          hint: 'Wajib diisi, contoh: 45x30x25 cm',
                          onChanged: (v) => koli.dimension = v.trim(),
                        ),
                      ],
                      const SizedBox(height: 10),

                      // UI Input Catatan Koli (full width agar lega)
                      _InlineKoliInput(
                        key: ValueKey('note_${i}_${koli.koliLabel}_${koli.sku}'),
                        label: 'CATATAN KOLI',
                        initial: koli.note,
                        hint: 'Opsional (mis. Fragile / jangan ditumpuk)',
                        onChanged: (v) => koli.note = v,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),

        // UI Tombol Bawah: Simpan Draf & Simpan & Finalisasi
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: BoxDecoration(
              color: theme.cardColor,
              border: Border(top: BorderSide(color: theme.borderColor)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: (controller.isSubmitting.value ||
                            controller.isActionLoading.value)
                        ? null
                        : controller.savePackingDraft,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0E5C49),
                      side: const BorderSide(color: Color(0xFF0E5C49)),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Simpan Draf',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: (controller.isSubmitting.value ||
                            controller.isActionLoading.value)
                        ? null
                        : controller.finalizePacking,
                    icon: const Icon(Icons.save_outlined, size: 17),
                    label: const Text('Simpan & Finalisasi',
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w700)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0E5C49),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        ),
      );
    });
  }
}

class _PackField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final String? hint;
  final bool readOnly;

  const _PackField({
    required this.label,
    required this.controller,
    this.prefixIcon,
    this.suffixIcon,
    this.hint,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: theme.secondaryTextColor)),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          readOnly: readOnly,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: readOnly ? FontWeight.w700 : FontWeight.w400,
            color: theme.textColor,
          ),
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            filled: readOnly,
            fillColor: readOnly ? theme.backgroundColor : null,
            prefixIcon: prefixIcon == null
                ? null
                : Icon(prefixIcon, size: 16, color: theme.secondaryTextColor),
            suffixIcon: suffixIcon == null
                ? null
                : Icon(suffixIcon, size: 15, color: theme.secondaryTextColor),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: theme.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: theme.borderColor),
            ),
          ),
        ),
      ],
    );
  }
}

class _InlineKoliInput extends StatelessWidget {
  final String label;
  final String initial;
  final String? hint;
  final TextInputType keyboardType;
  final ValueChanged<String> onChanged;

  const _InlineKoliInput({
    super.key,
    required this.label,
    required this.initial,
    this.hint,
    this.keyboardType = TextInputType.text,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: theme.secondaryTextColor)),
        const SizedBox(height: 5),
        TextFormField(
          initialValue: initial,
          keyboardType: keyboardType,
          onChanged: onChanged,
          style: TextStyle(fontSize: 12.5, color: theme.textColor),
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: theme.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: theme.borderColor),
            ),
          ),
        ),
      ],
    );
  }
}
