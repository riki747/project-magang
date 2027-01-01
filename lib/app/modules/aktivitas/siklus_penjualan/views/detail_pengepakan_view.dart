import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/siklus_penjualan_controller.dart';
import 'sales_stepper.dart';

/// ============================================================================
/// DETAIL PENGEPAKAN VIEW (STEP 3 PREVIEW) - Siklus Penjualan (StockMaster WMS)
/// ============================================================================
/// Dibuka dari hasil "Simpan & Finalisasi" di [ProsesPengepakanView] atau
/// saat klik tombol "Lihat" di Daftar Pengepakan pada [AktivitasView].
/// Memuat tombol "Buat Surat Jalan (DO)" -> lanjut ke [BuatSuratJalanView].
/// ============================================================================
class DetailPengepakanView extends GetView<SiklusPenjualanController> {
  const DetailPengepakanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;

      return SalesLoadingOverlay(
        isLoading: controller.isActionLoading.value,
        child: Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Detail Pengepakan + Tombol Cetak Label
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Detail Pengepakan',
            style: TextStyle(
              fontSize: 17.5,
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
                  'Cetak Label Packing',
                  'Demo UI: Mencetak label ${controller.packingCode.value}.',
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
            // UI Garis Alur Tracking (Step 3: Siap Buat Surat Jalan)
            const SalesTrackingStepper(activeStep: 3),
            const SizedBox(height: 14),

            // UI Identitas Dokumen Packing List + Badge Status
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F4EE),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.inventory_2_outlined,
                      color: Color(0xFF0E7C61), size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.packingCode.value,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor,
                        ),
                      ),
                      Text(
                        'Faktur: ${controller.invoiceCode.value} – ${controller.customerName.value}',
                        style: TextStyle(
                            fontSize: 12, color: theme.secondaryTextColor),
                      ),
                    ],
                  ),
                ),
                const WmsStatusPill(
                  label: 'Sudah Dipacking',
                  bg: Color(0xFFDFF5EC),
                  fg: Color(0xFF0D7A5F),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // UI Banner Status Petugas & Waktu Pengepakan
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.isDarkMode
                    ? const Color(0xFF172D26)
                    : const Color(0xFFE6F4EE),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFBCE3D4)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_outline_rounded,
                      size: 18, color: Color(0xFF0E7C61)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Status: Sudah Dipacking. Dipacking oleh ${controller.packerName.value} pada ${controller.packedAt.value}.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.35,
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

            // UI 2 Kartu Ringkasan: Total Packages (Koli) & Total Item
            Row(
              children: [
                Expanded(
                  child: WmsCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('TOTAL PACKAGES',
                            style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: theme.secondaryTextColor)),
                        const SizedBox(height: 6),
                        Text('${controller.totalKoli}',
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor)),
                        Text('Koli',
                            style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: WmsCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('TOTAL ITEM',
                            style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: theme.secondaryTextColor)),
                        const SizedBox(height: 6),
                        Text('${controller.totalQty}',
                            style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor)),
                        Text('Pcs',
                            style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // UI Section Detail Barang per Packing
            Row(
              children: [
                Icon(Icons.list_alt_rounded,
                    size: 18, color: theme.textColor),
                const SizedBox(width: 6),
                Text(
                  'Detail Barang per Packing',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: theme.textColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            ...controller.koliItems.map((koli) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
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
                            const SizedBox(width: 8),
                            Text(controller.invoiceCode.value,
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: theme.secondaryTextColor)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(koli.productName,
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor)),
                        const SizedBox(height: 2),
                        Text('${koli.sku} • ${koli.category}',
                            style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor)),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                                child: _MetaCol('QTY', '${koli.qty} ${koli.unit}')),
                            Expanded(
                                child: _MetaCol('Dimensi', koli.dimension)),
                            Expanded(child: _MetaCol('Satuan', koli.unit)),
                          ],
                        ),
                      ],
                    ),
                  ),
                )),
          ],
        ),

        // UI Tombol Bawah: Kembali & Buat Surat Jalan (DO)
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
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0E5C49),
                      side: const BorderSide(color: Color(0xFF0E5C49)),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Kembali',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                if (!controller.hasDeliveryOrderForActivePacking.value)
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      // Lanjut ke halaman Buat Surat Jalan dengan transisi loading
                      onPressed: (controller.isActionLoading.value ||
                              controller.isSubmitting.value)
                          ? null
                          : controller.openBuatSuratJalan,
                      icon: const Icon(Icons.local_shipping_outlined, size: 18),
                      label: const Text('Buat Surat Jalan (DO)',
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
                  )
                else
                  Expanded(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 13),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F4EE),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFBCE3D4)),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle_outline_rounded,
                              size: 16, color: Color(0xFF0D7A5F)),
                          SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Surat Jalan Sudah Terbit',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0D7A5F),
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
        ),
        ),
      );
    });
  }
}

class _MetaCol extends StatelessWidget {
  final String label;
  final String value;
  const _MetaCol(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontSize: 10.5, color: theme.secondaryTextColor)),
        const SizedBox(height: 2),
        Text(value,
            style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: theme.textColor)),
      ],
    );
  }
}
