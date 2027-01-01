import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../widgets/fullscreen_image_viewer.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/siklus_penjualan_controller.dart';
import 'sales_stepper.dart';

/// ============================================================================
/// DETAIL SURAT JALAN & POD VIEW (STEP 4 SELESAI) - Siklus Penjualan
/// ============================================================================
/// Tahap akhir siklus penjualan (seluruh 4 step ✓ selesai):
/// - Informasi Surat Jalan (`SJ2610-0005`), Status `Selesai (POD)`
/// - Informasi Pengiriman (Ekspedisi, Resi, Supir, Penerima, Alamat)
/// - Daftar Barang Pengiriman (`Diterima Lengkap`)
/// - Bukti Penerimaan (POD): Nama Penerima, Kondisi Barang, dan **Foto Bukti**
///   WAJIB tangkap langsung dari **Kamera** (`image_picker`, tanpa Galeri) serta
///   bisa diketuk untuk preview layar utuh ([showFullscreenImageViewer]).
/// - Tombol "Cetak Resi" & "Selesai & Tutup" -> kembali ke [AktivitasView]
/// ============================================================================
class DetailSuratJalanView extends GetView<SiklusPenjualanController> {
  const DetailSuratJalanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final confirmed = controller.isPodConfirmed.value;
      final busy =
          controller.isActionLoading.value || controller.isSubmitting.value;

      return SalesLoadingOverlay(
        isLoading: controller.isActionLoading.value,
        child: Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Detail Surat Jalan & POD
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Detail Surat Jalan & POD',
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
                  'Cetak Surat Jalan',
                  'Demo UI: Mencetak dokumen ${controller.deliveryCode.value}.',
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
            // UI Garis Alur Tracking (Step 4 aktif jika belum POD, ✓ semua jika sudah POD)
            SalesTrackingStepper(activeStep: 4, allCompleted: confirmed),
            const SizedBox(height: 14),

            // UI Header Identitas Surat Jalan + Badge Status
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F4EE),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.local_shipping_outlined,
                      color: Color(0xFF0E7C61), size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.deliveryCode.value,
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
                WmsStatusPill(
                  label: confirmed ? 'Selesai (POD)' : 'Dalam Pengiriman',
                  bg: confirmed
                      ? const Color(0xFFDFF5EC)
                      : const Color(0xFFFEF3C7),
                  fg: confirmed
                      ? const Color(0xFF0D7A5F)
                      : const Color(0xFFB45309),
                ),
              ],
            ),

            // Banner Status POD hanya muncul jika POD sudah dikonfirmasi
            if (confirmed) ...[
              const SizedBox(height: 12),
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
                        'Status: Diterima Semua (POD). Diterima oleh ${controller.podReceiver.value} pada ${controller.podTime.value}.',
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
            ],
            const SizedBox(height: 12),

            // UI Card Informasi Pengiriman
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.local_shipping_outlined,
                          size: 17, color: Color(0xFF0E7C61)),
                      const SizedBox(width: 6),
                      Text('Informasi Pengiriman',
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
                          child: _Pair('Eksp:', controller.courierC.text)),
                      Expanded(
                          child: _Pair('Supir:',
                              '${controller.driverNameC.text} (${controller.plateNoC.text})')),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Expanded(
                          child: _Pair('Resi:', controller.trackingNoC.text)),
                      Expanded(
                          child: _Pair(
                              'Penerima:', controller.receiverNameC.text)),
                    ],
                  ),
                  const SizedBox(height: 5),
                  _Pair('Alamat:', controller.shipAddressC.text),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Barang Pengiriman
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.inventory_2_outlined,
                          size: 17, color: Color(0xFF0E7C61)),
                      const SizedBox(width: 6),
                      Text('Barang Pengiriman',
                          style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: theme.textColor)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(controller.koliItems.length, (i) {
                    final k = controller.koliItems[i];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 3,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('${i + 1}. ${k.productName}',
                                    style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: theme.textColor)),
                                Text(k.sku,
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: theme.secondaryTextColor)),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('QTY',
                                    style: TextStyle(
                                        fontSize: 10,
                                        color: theme.secondaryTextColor)),
                                Text('${k.qty} ${k.unit}',
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: theme.textColor)),
                              ],
                            ),
                          ),
                          WmsStatusPill(
                            label: confirmed
                                ? 'Diterima Lengkap'
                                : 'Dalam Pengiriman',
                            bg: confirmed
                                ? const Color(0xFFDFF5EC)
                                : const Color(0xFFFEF3C7),
                            fg: confirmed
                                ? const Color(0xFF0D7A5F)
                                : const Color(0xFFB45309),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Bukti Penerimaan (POD): ringkasan read-only jika sudah POD,
            // atau form input + kamera aktif jika masih `dalam_pengiriman`
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.verified_user_outlined,
                          size: 17, color: Color(0xFF0E7C61)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text('Bukti Penerimaan (POD)',
                            style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor)),
                      ),
                      if (confirmed)
                        const WmsStatusPill(
                          label: 'Terkonfirmasi',
                          bg: Color(0xFFDFF5EC),
                          fg: Color(0xFF0D7A5F),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  if (confirmed) ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.backgroundColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: theme.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _Pair('Nama Penerima:', controller.podReceiver.value),
                          const SizedBox(height: 6),
                          _Pair(
                            'Kondisi Barang:',
                            controller.podCondition.value,
                          ),
                          const SizedBox(height: 6),
                          _Pair('Waktu POD:', controller.podTime.value),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('Foto Bukti Penerimaan',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: theme.textColor)),
                    const SizedBox(height: 6),
                    if (controller.podPhotoPath.value.isNotEmpty)
                      Stack(
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () => showFullscreenImageViewer(
                              imagePath: controller.podPhotoPath.value,
                              title: 'Foto Bukti POD',
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: WmsImageDisplay(
                                path: controller.podPhotoPath.value,
                                height: 170,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                fallbackIcon: Icons.photo_camera_outlined,
                                fallbackIconSize: 32,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.fullscreen_rounded,
                                      size: 14, color: Colors.white),
                                  SizedBox(width: 4),
                                  Text(
                                    'Preview Utuh',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.backgroundColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: theme.borderColor),
                        ),
                        child: Text(
                          'Foto bukti tidak tersedia.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 12, color: theme.secondaryTextColor),
                        ),
                      ),
                  ] else ...[
                    // UI Input Nama Penerima Barang
                    Text('Nama Penerima *',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: theme.textColor)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: controller.podReceiverC,
                      onChanged: (v) =>
                          controller.podReceiver.value = v.trim(),
                      style: TextStyle(fontSize: 13, color: theme.textColor),
                      decoration: InputDecoration(
                        isDense: true,
                        hintText: 'Masukkan nama penerima paket',
                        prefixIcon: Icon(Icons.person_outline_rounded,
                            size: 18, color: theme.secondaryTextColor),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 11),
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
                    const SizedBox(height: 12),

                    // UI Pilihan Kondisi Barang (Baik / Kurang / Rusak)
                    Text('Kondisi Barang',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: theme.textColor)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      children:
                          SiklusPenjualanController.podConditions.map((c) {
                        final selected = controller.podCondition.value == c;
                        return InkWell(
                          onTap: () => controller.podCondition.value = c,
                          borderRadius: BorderRadius.circular(20),
                          child: WmsStatusPill(
                            label: c,
                            bg: selected
                                ? (c == 'Rusak'
                                    ? const Color(0xFFFBE0E0)
                                    : c == 'Kurang'
                                        ? const Color(0xFFFEF3C7)
                                        : const Color(0xFFDFF5EC))
                                : theme.backgroundColor,
                            fg: selected
                                ? (c == 'Rusak'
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

                    // UI Area Foto Bukti Penerimaan (KHUSUS Kamera langsung, tanpa Galeri)
                    Text('Foto Bukti Penerimaan *',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: theme.textColor)),
                    const SizedBox(height: 6),
                    if (controller.podPhotoPath.value.isNotEmpty)
                      Stack(
                        children: [
                          // Ketuk gambar untuk membuka preview layar utuh (pinch-to-zoom)
                          InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () => showFullscreenImageViewer(
                              imagePath: controller.podPhotoPath.value,
                              title: 'Foto Bukti POD',
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: WmsImageDisplay(
                                path: controller.podPhotoPath.value,
                                height: 170,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                fallbackIcon: Icons.photo_camera_outlined,
                                fallbackIconSize: 32,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 8,
                            top: 8,
                            child: InkWell(
                              onTap: controller.removePodPhoto,
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: const BoxDecoration(
                                  color: Colors.black54,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.close_rounded,
                                    size: 16, color: Colors.white),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 8,
                            bottom: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.fullscreen_rounded,
                                      size: 14, color: Colors.white),
                                  SizedBox(width: 4),
                                  Text(
                                    'Preview Utuh',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 18),
                        decoration: BoxDecoration(
                          color: theme.backgroundColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: theme.borderColor),
                        ),
                        child: Column(
                          children: [
                            Icon(Icons.photo_camera_outlined,
                                size: 32, color: theme.secondaryTextColor),
                            const SizedBox(height: 6),
                            Text(
                              'Wajib ambil foto langsung dari Kamera sebagai bukti serah-terima paket',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  fontSize: 11.5,
                                  color: theme.secondaryTextColor),
                            ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 10),
                    // UI Tombol Tunggal Buka Kamera (tanpa tombol Galeri)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: busy
                            ? null
                            : () =>
                                controller.pickPodPhoto(ImageSource.camera),
                        icon: const Icon(Icons.camera_alt_outlined, size: 18),
                        label: Text(
                          controller.podPhotoPath.value.isNotEmpty
                              ? 'Foto Ulang via Kamera'
                              : 'Ambil Foto Bukti (Kamera)',
                          style: const TextStyle(
                              fontSize: 12.5, fontWeight: FontWeight.w700),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0E5C49),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),

        // UI Tombol Bawah: Cetak Resi & (`Konfirmasi POD` atau `Tutup`)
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
                  child: OutlinedButton.icon(
                    onPressed: () => Get.snackbar(
                      'Cetak Resi',
                      'Demo UI: Mencetak resi ${controller.trackingNoC.text}.',
                      snackPosition: SnackPosition.BOTTOM,
                      margin: const EdgeInsets.all(16),
                    ),
                    icon: const Icon(Icons.print_outlined, size: 17),
                    label: const Text('Cetak Resi',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0E5C49),
                      side: const BorderSide(color: Color(0xFF0E5C49)),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: busy
                        ? null
                        : (confirmed
                            ? controller.finishAndReturn
                            : controller.savePod),
                    icon: Icon(
                      confirmed
                          ? Icons.check_rounded
                          : Icons.verified_outlined,
                      size: 18,
                    ),
                    label: Text(
                      confirmed ? 'Tutup' : 'Konfirmasi POD',
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w700),
                    ),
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

class _Pair extends StatelessWidget {
  final String label;
  final String value;
  const _Pair(this.label, this.value);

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
