import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../../siklus_penjualan/views/sales_stepper.dart';
import '../controllers/siklus_pembelian_controller.dart';
import 'purchase_stepper.dart';

/// ============================================================================
/// DETAIL GRN VIEW (STEP 4 + KOREKSI QTY) - Siklus Pembelian (StockMaster WMS)
/// ============================================================================
/// Revisi Khusus Role Gudang:
/// - TIDAK menampilkan tombol "Lihat Faktur Pembelian" (karena tagihan/harga
///   modal merupakan ranah Role Finance).
/// - Posisi tombol utama langsung diganti menjadi **"Koreksi Qty"** agar fitur
///   Koreksi Penerimaan Barang langsung terlihat jelas (tidak tersembunyi di
///   menu titik tiga).
/// ============================================================================
class DetailGrnView extends GetView<SiklusPembelianController> {
  const DetailGrnView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final grn = controller.selectedGrn.value ?? controller.grnList.first;
      final isCorrected = grn.isCorrected;

      return SalesLoadingOverlay(
        isLoading: controller.isActionLoading.value,
        child: Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Detail Penerimaan Barang + Tombol Cetak
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Detail Penerimaan Barang',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: OutlinedButton.icon(
                onPressed: () => Get.snackbar(
                  'Cetak Bukti GRN',
                  'Demo UI: Mencetak bukti penerimaan ${grn.code}.',
                  snackPosition: SnackPosition.BOTTOM,
                  margin: const EdgeInsets.all(16),
                ),
                icon: Icon(Icons.print_outlined,
                    size: 16, color: theme.textColor),
                label: Text('Cetak',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: theme.textColor)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: theme.borderColor),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  minimumSize: Size.zero,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            // UI Garis Alur Tracking (Semua 4 tahap selesai ✓)
            const PurchaseTrackingStepper(
              activeStep: 4,
              allCompleted: true,
              step4Label: 'Selesai\n(Stok Bertambah)',
            ),
            const SizedBox(height: 12),

            // UI Card Identitas Dokumen GRN + Badge Status (Diterima / Dikoreksi)
            WmsCard(
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: isCorrected
                          ? const Color(0xFFFEF3C7)
                          : const Color(0xFFE6F4EE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.inventory_2_outlined,
                      color: isCorrected
                          ? const Color(0xFFD97706)
                          : const Color(0xFF0E7C61),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(grn.code,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor)),
                        const SizedBox(height: 2),
                        Text(
                          'PO: ${grn.poCode} • Surat Jalan: ${grn.deliveryNoteNo}',
                          style: TextStyle(
                              fontSize: 11.5, color: theme.secondaryTextColor),
                        ),
                      ],
                    ),
                  ),
                  WmsStatusPill(
                    label: isCorrected ? 'Dikoreksi' : 'Selesai (Diterima)',
                    bg: isCorrected
                        ? const Color(0xFFFEF3C7)
                        : const Color(0xFFDFF5EC),
                    fg: isCorrected
                        ? const Color(0xFFB45309)
                        : const Color(0xFF0D7A5F),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Banner Status Penerimaan / Riwayat Koreksi Qty
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isCorrected
                    ? (theme.isDarkMode
                        ? const Color(0xFF2B2216)
                        : const Color(0xFFFFF8E6))
                    : (theme.isDarkMode
                        ? const Color(0xFF172D26)
                        : const Color(0xFFE6F4EE)),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isCorrected
                      ? const Color(0xFFF3DFAF)
                      : const Color(0xFFBCE3D4),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isCorrected
                        ? Icons.edit_note_rounded
                        : Icons.check_circle_outline_rounded,
                    size: 18,
                    color: isCorrected
                        ? const Color(0xFFB45309)
                        : const Color(0xFF0E7C61),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      isCorrected
                          ? 'Status: Dikoreksi (${grn.originalQty} → ${grn.receivedQty} ${grn.unit}). Alasan: ${grn.correctionReason}'
                          : 'Status: Barang Diterima & Stok Bertambah (+${grn.receivedQty} ${grn.unit}). Diterima oleh ${grn.receiver} pada ${grn.receivedAt}.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.35,
                        color: isCorrected
                            ? const Color(0xFF78350F)
                            : (theme.isDarkMode
                                ? const Color(0xFFA7F3D0)
                                : const Color(0xFF0B4A3B)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Informasi Penerimaan Gudang
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.local_shipping_outlined,
                          size: 17, color: Color(0xFF0E7C61)),
                      const SizedBox(width: 6),
                      Text('Informasi Penerimaan',
                          style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: theme.textColor)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _InfoPair('Pemasok:', grn.supplier)),
                      Expanded(child: _InfoPair('Lokasi:', grn.warehouse)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Expanded(child: _InfoPair('Pengirim:', grn.courier)),
                      Expanded(child: _InfoPair('Penerima:', grn.receiver)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _InfoPair('Kondisi Fisik:', grn.condition),
                  if (isCorrected && grn.correctedAt.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    _InfoPair('Dikoreksi Pada:', grn.correctedAt),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Barang Diterima (tanpa harga modal / tagihan Finance)
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.assignment_turned_in_outlined,
                          size: 17, color: Color(0xFF0E7C61)),
                      const SizedBox(width: 6),
                      Text('Barang Diterima',
                          style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: theme.textColor)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(grn.productName,
                                style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: theme.textColor)),
                            const SizedBox(height: 2),
                            Text('${grn.sku} • ${grn.category}',
                                style: TextStyle(
                                    fontSize: 11.5,
                                    color: theme.secondaryTextColor)),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Jumlah Diterima: ${grn.receivedQty} ${grn.unit}',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: theme.textColor),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            isCorrected
                                ? 'Dikoreksi (awal: ${grn.originalQty} ${grn.unit})'
                                : 'Status: Diterima Lengkap',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isCorrected
                                  ? const Color(0xFFB45309)
                                  : const Color(0xFF0D7A5F),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Divider(height: 16, color: theme.borderColor),
                  // Tautan sekunder khusus pengecualian jika ditemukan selisih susulan
                  InkWell(
                    onTap: () => _showKoreksiSheet(context, grn),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          const Icon(Icons.edit_note_rounded,
                              size: 17, color: Color(0xFFB45309)),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: theme.secondaryTextColor,
                                ),
                                children: const [
                                  TextSpan(
                                      text: 'Ada salah hitung susulan? '),
                                  TextSpan(
                                    text: 'Ajukan Koreksi Qty',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFFB45309),
                                      decoration: TextDecoration.underline,
                                      decorationColor: Color(0xFFB45309),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        // Bar bawah hanya 1 tombol utama penuh agar tidak terkesan kerja 2 kali
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: BoxDecoration(
              color: theme.cardColor,
              border: Border(top: BorderSide(color: theme.borderColor)),
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: controller.finishAndReturn,
                icon: const Icon(Icons.check_rounded, size: 18),
                label: const Text('Selesai',
                    style:
                        TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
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
          ),
        ),
        ),
      );
    });
  }

  /// UI Modal Bottom Sheet Koreksi Penerimaan Barang (dengan latar blur halus)
  void _showKoreksiSheet(BuildContext context, GrnRecord grn) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetCtx).viewInsets.bottom,
          ),
          child: _KoreksiGrnSheet(grn: grn),
        ),
      ),
    );
  }
}

/// ============================================================================
/// WIDGET MODAL BOTTOM SHEET: KOREKSI PENERIMAAN BARANG (QTY)
/// ============================================================================
class _KoreksiGrnSheet extends StatefulWidget {
  final GrnRecord grn;
  const _KoreksiGrnSheet({required this.grn});

  @override
  State<_KoreksiGrnSheet> createState() => _KoreksiGrnSheetState();
}

class _KoreksiGrnSheetState extends State<_KoreksiGrnSheet> {
  late int _qty;
  late String _condition;
  bool _saving = false;
  late final TextEditingController _qtyC;
  late final TextEditingController _reasonC;

  @override
  void initState() {
    super.initState();
    _qty = widget.grn.receivedQty;
    _condition = widget.grn.condition;
    _qtyC = TextEditingController(text: '$_qty');
    _reasonC = TextEditingController(text: widget.grn.correctionReason);
  }

  @override
  void dispose() {
    _qtyC.dispose();
    _reasonC.dispose();
    super.dispose();
  }

  void _setQty(int next) {
    final safe = next.clamp(0, 999999);
    setState(() {
      _qty = safe;
      _qtyC.text = '$safe';
      _qtyC.selection = TextSelection.fromPosition(
        TextPosition(offset: _qtyC.text.length),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final ctrl = Get.find<SiklusPembelianController>();
    final diff = _qty - widget.grn.receivedQty;

    final (diffBg, diffFg, diffText) = diff == 0
        ? (
            theme.backgroundColor,
            theme.secondaryTextColor,
            '— Jumlah stok sama dengan catatan awal (Tidak ada perubahan)'
          )
        : diff > 0
            ? (
                const Color(0xFFDFF5EC),
                const Color(0xFF0D7A5F),
                '+$diff ${widget.grn.unit} akan ditambahkan ke stok inventori'
              )
            : (
                const Color(0xFFFBE0E0),
                const Color(0xFFC5221F),
                '$diff ${widget.grn.unit} akan dikurangi dari stok inventori'
              );

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // UI Header Modal Koreksi Penerimaan Barang
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Koreksi Penerimaan Barang',
                            style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor)),
                        Text('No. Penerimaan: ${widget.grn.code}',
                            style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor)),
                      ],
                    ),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close_rounded, color: theme.textColor),
                  ),
                ],
              ),
              Divider(height: 16, color: theme.borderColor),

              // UI Ringkasan Item & Qty Terdaftar
              Text(
                '${widget.grn.productName} • ${widget.grn.supplier} • Qty Terdaftar: ${widget.grn.receivedQty} ${widget.grn.unit}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: theme.textColor,
                ),
              ),
              const SizedBox(height: 14),

              Text('Jumlah Koreksi (Sebenarnya) *',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: theme.textColor)),
              const SizedBox(height: 8),

              // UI Stepper - [Qty] +
              Row(
                children: [
                  _StepIconBtn(
                    icon: Icons.remove,
                    onTap: () => _setQty(_qty - 1),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SizedBox(
                      height: 42,
                      child: TextField(
                        controller: _qtyC,
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        onChanged: (v) =>
                            setState(() => _qty = int.tryParse(v) ?? 0),
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor),
                        decoration: InputDecoration(
                          isDense: true,
                          suffixText: widget.grn.unit,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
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
                    ),
                  ),
                  const SizedBox(width: 8),
                  _StepIconBtn(
                    icon: Icons.add,
                    onTap: () => _setQty(_qty + 1),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // UI Indikator Selisih Stok Otomatis
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  color: diffBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: diff == 0
                        ? theme.borderColor
                        : diffFg.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  diffText,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: diffFg,
                  ),
                ),
              ),
              const SizedBox(height: 12),

              Text('Kondisi Fisik Barang',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: theme.textColor)),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: SiklusPembelianController.conditionOptions.map((c) {
                  final selected = _condition == c;
                  return InkWell(
                    onTap: () => setState(() => _condition = c),
                    borderRadius: BorderRadius.circular(20),
                    child: WmsStatusPill(
                      label: c,
                      bg: selected
                          ? (c == 'Rusak Sebagian'
                              ? const Color(0xFFFBE0E0)
                              : c == 'Kurang'
                                  ? const Color(0xFFFEF3C7)
                                  : const Color(0xFFDFF5EC))
                          : theme.backgroundColor,
                      fg: selected
                          ? (c == 'Rusak Sebagian'
                              ? const Color(0xFFC5221F)
                              : c == 'Kurang'
                                  ? const Color(0xFFB45309)
                                  : const Color(0xFF0D7A5F))
                          : theme.secondaryTextColor,
                      icon: selected ? Icons.check_rounded : null,
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),

              Text('Alasan Koreksi *',
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: theme.textColor)),
              const SizedBox(height: 6),
              TextField(
                controller: _reasonC,
                style: TextStyle(fontSize: 12.5, color: theme.textColor),
                decoration: InputDecoration(
                  hintText:
                      'Contoh: Salah hitung fisik saat barang tiba, kemasan rusak, dsb.',
                  hintStyle: TextStyle(
                      fontSize: 11.5, color: theme.secondaryTextColor),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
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
              const SizedBox(height: 10),

              // UI Banner Peringatan Audit Penyesuaian Stok
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  color: theme.isDarkMode
                      ? const Color(0xFF2B2216)
                      : const Color(0xFFFFF8E6),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFF3DFAF)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber_rounded,
                        size: 16, color: Color(0xFFB45309)),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Koreksi ini akan otomatis membuat catatan penyesuaian stok di sistem inventori.',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: Color(0xFF78350F),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // UI Tombol Batal & Terapkan Koreksi
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.textColor,
                      side: BorderSide(color: theme.borderColor),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 11),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Batal',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _saving
                        ? null
                        : () async {
                            final reason = _reasonC.text.trim();
                            if (reason.isEmpty) {
                              Get.snackbar(
                                'Alasan Wajib Diisi',
                                'Mohon isi alasan koreksi penerimaan barang.',
                                snackPosition: SnackPosition.TOP,
                                margin: const EdgeInsets.all(16),
                              );
                              return;
                            }
                            setState(() => _saving = true);
                            final ok = await ctrl.applyGrnCorrection(
                              grn: widget.grn,
                              correctedQty: _qty,
                              conditionLabel: _condition,
                              reason: reason,
                            );
                            if (!context.mounted) return;
                            setState(() => _saving = false);
                            if (!ok) return;
                            Navigator.of(context).pop();
                            Get.snackbar(
                              'Koreksi Diterapkan',
                              '${widget.grn.code} diperbarui menjadi $_qty ${widget.grn.unit} (Status: Dikoreksi).',
                              snackPosition: SnackPosition.BOTTOM,
                              margin: const EdgeInsets.all(16),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0E5C49),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 11),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Terapkan Koreksi',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepIconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _StepIconBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: theme.borderColor),
        ),
        child: Icon(icon, size: 19, color: theme.textColor),
      ),
    );
  }
}

class _InfoPair extends StatelessWidget {
  final String label;
  final String value;
  const _InfoPair(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: 12, color: theme.secondaryTextColor),
        children: [
          TextSpan(text: '$label '),
          TextSpan(
            text: value,
            style: TextStyle(
                fontWeight: FontWeight.w700, color: theme.textColor),
          ),
        ],
      ),
    );
  }
}
