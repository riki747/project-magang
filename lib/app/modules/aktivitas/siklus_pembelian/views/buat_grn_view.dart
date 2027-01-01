import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../../siklus_penjualan/views/sales_stepper.dart';
import '../controllers/siklus_pembelian_controller.dart';
import 'purchase_stepper.dart';

/// ============================================================================
/// BUAT GRN VIEW (STEP 3) - Siklus Pembelian (StockMaster WMS)
/// ============================================================================
/// Dibuka dari tombol "+ Terima Barang" pada [AktivitasView] atau dari
/// "Proses Penerimaan Barang (GRN)" pada [DetailPrView].
/// Mencatat penerimaan fisik barang dari PO (tanpa harga modal/faktur Finance).
/// Tombol "Simpan & Tambah Stok" -> lanjut ke [DetailGrnView] (Step 4).
/// ============================================================================
class BuatGrnView extends GetView<SiklusPembelianController> {
  const BuatGrnView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final busy =
          controller.isSubmitting.value || controller.isActionLoading.value;

      return SalesLoadingOverlay(
        isLoading: controller.isActionLoading.value,
        child: Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Penerimaan Barang Baru (GRN)
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Penerimaan Barang Baru (GRN)',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            // UI Garis Alur Tracking (Step 3: Penerimaan GRN aktif dengan ikon box)
            const PurchaseTrackingStepper(activeStep: 3, useBoxOnStep3: true),
            const SizedBox(height: 12),

            // UI Banner Referensi PO
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: theme.isDarkMode
                    ? const Color(0xFF172D26)
                    : const Color(0xFFE6F4EE),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: theme.isDarkMode
                      ? const Color(0xFF28483E)
                      : const Color(0xFFBCE3D4),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.local_shipping_outlined,
                      size: 18, color: Color(0xFF0E7C61)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Transaksi Baru: Pencatatan Penerimaan Barang (GRN) dari PO #${controller.grnPoRef.value}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: theme.isDarkMode
                            ? const Color(0xFFA7F3D0)
                            : const Color(0xFF0B4A3B),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Form Informasi Penerimaan Barang
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.info_outline_rounded,
                          size: 17, color: Color(0xFF0E7C61)),
                      const SizedBox(width: 6),
                      Text('Informasi Penerimaan',
                          style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: theme.textColor)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      // UI Input Tanggal Terima via Kalender (showDatePicker, tanpa ketik manual)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('TANGGAL TERIMA *',
                                style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: theme.secondaryTextColor)),
                            const SizedBox(height: 5),
                            InkWell(
                              onTap: () => controller.pickGrnDate(context),
                              borderRadius: BorderRadius.circular(10),
                              child: Container(
                                height: 40,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: theme.borderColor),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.calendar_today_outlined,
                                        size: 15,
                                        color: theme.secondaryTextColor),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        controller.grnDateLabel,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w600,
                                          color: theme.textColor,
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
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('LOKASI PENERIMAAN *',
                                style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: theme.secondaryTextColor)),
                            const SizedBox(height: 5),
                            Container(
                              height: 40,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: theme.borderColor),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<String>(
                                  value: controller.warehouseOptions.contains(
                                          controller.grnLocation.value)
                                      ? controller.grnLocation.value
                                      : controller.warehouseOptions.first,
                                  isExpanded: true,
                                  style: TextStyle(
                                      fontSize: 12.5, color: theme.textColor),
                                  items: controller.warehouseOptions
                                      .map((w) => DropdownMenuItem(
                                          value: w,
                                          child: Text(w,
                                              overflow: TextOverflow.ellipsis)))
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) {
                                      controller.grnLocation.value = v;
                                    }
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // UI Dropdown Pemasok (terhubung ke UUID `public.suppliers`)
                  Text('PEMASOK *',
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
                        value: controller.supplierOptions
                                .contains(controller.grnSupplier.value)
                            ? controller.grnSupplier.value
                            : controller.supplierOptions.first,
                        isExpanded: true,
                        style: TextStyle(fontSize: 12.5, color: theme.textColor),
                        items: controller.supplierOptions
                            .map((s) => DropdownMenuItem(
                                value: s,
                                child: Text(s,
                                    overflow: TextOverflow.ellipsis)))
                            .toList(),
                        onChanged: (v) {
                          if (v != null) controller.grnSupplier.value = v;
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: _GrnField(
                          label: 'NO. SURAT JALAN *',
                          controller: controller.grnDeliveryNoC,
                          prefixIcon: Icons.receipt_long_outlined,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _GrnField(
                          label: 'NAMA PENERIMA *',
                          controller: controller.grnReceiverC,
                          prefixIcon: Icons.person_outline_rounded,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _GrnField(
                    label: 'CATATAN',
                    controller: controller.grnNoteC,
                    prefixIcon: Icons.notes_rounded,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // UI Header Section Daftar Barang yang Diterima
            Row(
              children: [
                Icon(Icons.playlist_add_check_rounded,
                    size: 20, color: theme.textColor),
                const SizedBox(width: 6),
                Text('Daftar Barang yang Diterima',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: theme.textColor)),
              ],
            ),
            const SizedBox(height: 10),

            // UI Card Cek Fisik Barang yang Diterima (QTY PO vs QTY Diterima)
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(controller.grnProductName.value,
                      style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 2),
                  Text('${controller.grnProductSku.value} • Elektronik',
                      style: TextStyle(
                          fontSize: 11.5, color: theme.secondaryTextColor)),
                  const SizedBox(height: 6),
                  Text(
                    'Catat qty & kondisi aktual saat barang tiba. Setelah disimpan, stok otomatis bertambah dan proses selesai.',
                    style: TextStyle(
                      fontSize: 11,
                      color: theme.secondaryTextColor,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      // UI Read-Only Qty dari PO
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('QTY PO',
                                style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: theme.secondaryTextColor)),
                            const SizedBox(height: 5),
                            Container(
                              height: 40,
                              alignment: Alignment.centerLeft,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                color: theme.backgroundColor,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: theme.borderColor),
                              ),
                              child: Text(
                                '${controller.grnPoQty.value} ${controller.grnProductUnit.value}',
                                style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: theme.secondaryTextColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      // UI Input Qty Diterima Fisik
                      Expanded(
                        child: _GrnField(
                          label: 'QTY DITERIMA *',
                          controller: controller.grnQtyC,
                          keyboardType: TextInputType.number,
                          suffixText: controller.grnProductUnit.value,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // UI Pill Kondisi Fisik (tap untuk ganti Baik / Kurang / Rusak Sebagian)
                  Wrap(
                    spacing: 8,
                    children:
                        SiklusPembelianController.conditionOptions.map((c) {
                      final selected = controller.grnCondition.value == c;
                      return InkWell(
                        onTap: () => controller.grnCondition.value = c,
                        borderRadius: BorderRadius.circular(20),
                        child: WmsStatusPill(
                          label: 'Kondisi: $c',
                          bg: selected
                              ? const Color(0xFFDFF5EC)
                              : theme.backgroundColor,
                          fg: selected
                              ? const Color(0xFF0D7A5F)
                              : theme.secondaryTextColor,
                          icon: selected ? Icons.check_rounded : null,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),

        // UI Tombol Bawah: Batal & Simpan & Tambah Stok
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: BoxDecoration(
              color: theme.cardColor,
              border: Border(top: BorderSide(color: theme.borderColor)),
            ),
            child: Row(
              children: [
                OutlinedButton(
                  onPressed: busy ? null : () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0E5C49),
                    side: const BorderSide(color: Color(0xFF0E5C49)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 13),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Batal',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: busy ? null : controller.submitGrn,
                    icon: const Icon(Icons.check_rounded, size: 18),
                    label: const Text('Simpan & Tambah Stok',
                        style: TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w700)),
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

class _GrnField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData? prefixIcon;
  final String? suffixText;
  final TextInputType keyboardType;

  const _GrnField({
    required this.label,
    required this.controller,
    this.prefixIcon,
    this.suffixText,
    this.keyboardType = TextInputType.text,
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
        SizedBox(
          height: 40,
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            style: TextStyle(fontSize: 12.5, color: theme.textColor),
            decoration: InputDecoration(
              isDense: true,
              suffixText: suffixText,
              prefixIcon: prefixIcon == null
                  ? null
                  : Icon(prefixIcon,
                      size: 16, color: theme.secondaryTextColor),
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
        ),
      ],
    );
  }
}
