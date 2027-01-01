import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../../siklus_penjualan/views/sales_stepper.dart';
import '../controllers/siklus_pembelian_controller.dart';
import 'purchase_stepper.dart';

/// ============================================================================
/// DETAIL PR VIEW (STEP 2) - Siklus Pembelian (StockMaster WMS)
/// ============================================================================
/// Dibuka dari hasil "Kirim Permintaan" pada [BuatPrView] atau tombol
/// "Detail >" di daftar PR [AktivitasView].
/// Memuat status persetujuan PO dan tombol "Proses Penerimaan Barang (GRN)"
/// -> lanjut ke [BuatGrnView] (Step 3).
/// ============================================================================
class DetailPrView extends GetView<SiklusPembelianController> {
  const DetailPrView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final pr =
          controller.selectedPr.value ?? controller.purchaseRequests.first;
      final approved = pr.isApproved;
      final hasGrn = controller.hasGrnForActivePr.value ||
          (pr.items.isNotEmpty && pr.items.every((e) => e.remainingQty <= 0));

      return SalesLoadingOverlay(
        isLoading: controller.isActionLoading.value,
        child: Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Detail Permintaan Pembelian + Cetak PDF
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Detail Permintaan Pembelian',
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
                  'Cetak PDF PR',
                  'Demo UI: Mengunduh PDF dokumen ${pr.code}.',
                  snackPosition: SnackPosition.BOTTOM,
                  margin: const EdgeInsets.all(16),
                ),
                icon: Icon(Icons.print_outlined,
                    size: 16, color: theme.textColor),
                label: Text('Cetak PDF',
                    style: TextStyle(
                        fontSize: 11.5,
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
            // UI Garis Alur Tracking (Step 2: Disetujui / Menunggu Persetujuan PO)
            PurchaseTrackingStepper(
              activeStep: approved ? 3 : 2,
              step2Done: approved,
              step2Label: approved ? 'Disetujui (PO)' : 'Persetujuan / PO',
              poBadge: pr.poCode.isNotEmpty ? 'PO: ${pr.poCode}' : null,
            ),
            const SizedBox(height: 12),

            // UI Card Identitas Dokumen PR + Badge Status
            WmsCard(
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F4EE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.description_outlined,
                        color: Color(0xFF0E7C61), size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(pr.code,
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor)),
                        const SizedBox(height: 2),
                        Text(
                          pr.poCode.isNotEmpty
                              ? 'PO: ${pr.poCode} • ${pr.supplier}'
                              : 'Menunggu penerbitan PO • ${pr.supplier}',
                          style: TextStyle(
                              fontSize: 11.5, color: theme.secondaryTextColor),
                        ),
                      ],
                    ),
                  ),
                  WmsStatusPill(
                    label: pr.status,
                    bg: approved
                        ? const Color(0xFFDFF5EC)
                        : const Color(0xFFFEF3C7),
                    fg: approved
                        ? const Color(0xFF0D7A5F)
                        : const Color(0xFFB45309),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Banner Status Persetujuan PO
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: approved
                    ? (theme.isDarkMode
                        ? const Color(0xFF172D26)
                        : const Color(0xFFE6F4EE))
                    : (theme.isDarkMode
                        ? const Color(0xFF2B2216)
                        : const Color(0xFFFFF8E6)),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: approved
                      ? const Color(0xFFBCE3D4)
                      : const Color(0xFFF3DFAF),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    approved
                        ? Icons.check_circle_outline_rounded
                        : Icons.access_time_rounded,
                    size: 18,
                    color: approved
                        ? const Color(0xFF0E7C61)
                        : const Color(0xFFB45309),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      approved
                          ? 'PR telah disetujui & diterbitkan menjadi PO oleh Procurement pada ${pr.date}. Siap diproses saat barang tiba di gudang.'
                          : 'PR sedang menunggu persetujuan & penerbitan PO oleh Manager/Procurement.',
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.35,
                        color: approved
                            ? (theme.isDarkMode
                                ? const Color(0xFFA7F3D0)
                                : const Color(0xFF0B4A3B))
                            : const Color(0xFF78350F),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Metadata 2x2 (Tanggal, Diminta Oleh, Gudang Tujuan, Pemasok)
            WmsCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                          child: _MetaItem('Tanggal Pengajuan', pr.date)),
                      Expanded(
                          child: _MetaItem('Diminta Oleh', pr.requester)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                          child: _MetaItem('Gudang Tujuan', pr.warehouse)),
                      Expanded(child: _MetaItem('Pemasok', pr.supplier)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // UI Header Daftar Barang PR
            Row(
              children: [
                Icon(Icons.list_alt_rounded, size: 18, color: theme.textColor),
                const SizedBox(width: 6),
                Text('Daftar Barang',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: theme.textColor)),
              ],
            ),
            const SizedBox(height: 10),

            ...pr.items.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: WmsCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.productName,
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor)),
                        const SizedBox(height: 2),
                        Text('${item.sku} • ${item.category}',
                            style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor)),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: _MetaItem(
                                  'Jumlah Diminta', '${item.qty} ${item.unit}'),
                            ),
                            Expanded(
                              child: _MetaItem('Sisa Belum Diterima',
                                  '${item.remainingQty} ${item.unit}'),
                            ),
                            SizedBox(
                              width: 54,
                              child: _MetaItem('Satuan', item.unit),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Status',
                                    style: TextStyle(
                                        fontSize: 10.5,
                                        color: theme.secondaryTextColor)),
                                const SizedBox(height: 3),
                                WmsStatusPill(
                                  label: approved
                                      ? 'Menunggu GRN'
                                      : 'Menunggu PO',
                                  bg: approved
                                      ? const Color(0xFFDFF5EC)
                                      : const Color(0xFFFEF3C7),
                                  fg: approved
                                      ? const Color(0xFF0D7A5F)
                                      : const Color(0xFFB45309),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )),
          ],
        ),

        // UI Tombol Bawah: Kembali & Proses Penerimaan Barang (GRN)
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
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0E5C49),
                    side: const BorderSide(color: Color(0xFF0E5C49)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 13),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Kembali',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 10),
                if (!hasGrn)
                  Expanded(
                    child: ElevatedButton.icon(
                      // Jika PR belum `Disetujui (PO)`, tampil terkunci dan klik tetap
                      // memunculkan peringatan menunggu persetujuan.
                      onPressed: (controller.isActionLoading.value ||
                              controller.isSubmitting.value)
                          ? null
                          : () => controller.startNewGrn(fromPr: pr),
                      icon: Icon(
                        approved
                            ? Icons.inventory_2_outlined
                            : Icons.lock_outline_rounded,
                        size: 18,
                      ),
                      label: const Text('Proses Penerimaan Barang (GRN)',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 12.5, fontWeight: FontWeight.w700)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: approved
                            ? const Color(0xFF0E5C49)
                            : (theme.isDarkMode
                                ? const Color(0xFF2B3532)
                                : const Color(0xFFE5E7EB)),
                        foregroundColor:
                            approved ? Colors.white : theme.secondaryTextColor,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  )
                else
                  Expanded(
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
                              'GRN Sudah Diterbitkan',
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

class _MetaItem extends StatelessWidget {
  final String label;
  final String value;
  const _MetaItem(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontSize: 10.5, color: theme.secondaryTextColor)),
        const SizedBox(height: 3),
        Text(value,
            style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: theme.textColor)),
      ],
    );
  }
}
