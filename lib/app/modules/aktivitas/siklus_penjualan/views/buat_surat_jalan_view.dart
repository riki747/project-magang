import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/siklus_penjualan_controller.dart';
import 'sales_stepper.dart';

/// ============================================================================
/// BUAT SURAT JALAN VIEW (STEP 3 FORM) - Siklus Penjualan (StockMaster WMS)
/// ============================================================================
/// Dibuka dari tombol "Buat Surat Jalan (DO)" di [DetailPengepakanView].
/// Berisi form informasi pengiriman (Tanggal, Jenis, Ekspedisi, Resi, Supir,
/// Plat, Penerima, Alamat) dan tombol "Kirim & Potong Stok" -> [DetailSuratJalanView].
/// ============================================================================
class BuatSuratJalanView extends GetView<SiklusPenjualanController> {
  const BuatSuratJalanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;

      final type = controller.shipType.value;

      return SalesLoadingOverlay(
        isLoading: controller.isActionLoading.value,
        child: Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Buat Surat Jalan
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Buat Surat Jalan',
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
            // UI Garis Alur Tracking (Step 3: Surat Jalan dengan ikon truk)
            const SalesTrackingStepper(activeStep: 3, useTruckOnStep3: true),
            const SizedBox(height: 12),

            // UI Kartu Referensi Pengepakan
            WmsCard(
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F4EE),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.description_outlined,
                        color: Color(0xFF0E7C61), size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('REFERENSI PENGEPAKAN',
                            style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: theme.secondaryTextColor)),
                        const SizedBox(height: 2),
                        Text(
                          '${controller.packingCode.value} – ${controller.invoiceCode.value}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        Text(
                          'Faktur: ${controller.invoiceCode.value} – ${controller.customerName.value}',
                          style: TextStyle(
                              fontSize: 11.5, color: theme.secondaryTextColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // UI Banner Peringatan Pemotongan Stok Fisik
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.isDarkMode
                    ? const Color(0xFF2B2216)
                    : const Color(0xFFFFF8E6),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFF3DFAF)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.warning_amber_rounded,
                      size: 18, color: Color(0xFFB45309)),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Penerbitan Surat Jalan akan langsung MEMOTONG STOK FISIK gudang dan mengubah status faktur menjadi Sedang Dikirim.',
                      style: TextStyle(
                        fontSize: 11.5,
                        height: 1.35,
                        color: Color(0xFF78350F),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // UI Section Form Informasi Pengiriman
            Row(
              children: [
                const Icon(Icons.local_shipping_outlined,
                    size: 18, color: Color(0xFF0E7C61)),
                const SizedBox(width: 6),
                Text(
                  'Informasi Pengiriman',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: theme.textColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // UI Tanggal Pengiriman via DatePicker Kalender (minimal hari ini)
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('TANGGAL PENGIRIMAN',
                                style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: theme.secondaryTextColor)),
                            const SizedBox(height: 5),
                            InkWell(
                              onTap: () => controller.pickShipDate(context),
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
                                    const SizedBox(width: 7),
                                    Expanded(
                                      child: Text(
                                        controller.shipDateC.text,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: theme.textColor,
                                        ),
                                      ),
                                    ),
                                    Icon(Icons.keyboard_arrow_down_rounded,
                                        size: 18,
                                        color: theme.secondaryTextColor),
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
                            Text('JENIS PENGIRIMAN',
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
                                  value: type,
                                  isExpanded: true,
                                  style: TextStyle(
                                      fontSize: 12, color: theme.textColor),
                                  items: SiklusPenjualanController.shipTypes
                                      .map((t) => DropdownMenuItem(
                                          value: t,
                                          child: Text(t,
                                              overflow: TextOverflow.ellipsis)))
                                      .toList(),
                                  onChanged: (v) {
                                    if (v != null) controller.shipType.value = v;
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

                  // Field kondisional menyesuaikan Jenis Pengiriman
                  if (type == 'Ekspedisi / Kurir') ...[
                    Row(
                      children: [
                        Expanded(
                          child: _SjInput(
                            label: 'EKSPEDISI *',
                            controller: controller.courierC,
                            hint: 'cth: GoSend / JNE',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _SjInput(
                            label: 'NO. RESI (OPSIONAL)',
                            controller: controller.trackingNoC,
                            hint: 'Bisa diisi menyusul',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ] else if (type == 'Kurir Internal') ...[
                    Row(
                      children: [
                        Expanded(
                          child: _SjInput(
                            label: 'NAMA SUPIR *',
                            controller: controller.driverNameC,
                            hint: 'Nama kurir gudang',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _SjInput(
                            label: 'NO. POLISI (PLAT)',
                            controller: controller.plateNoC,
                            hint: 'cth: B 5153 QI',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ] else ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F4EE),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.store_mall_directory_outlined,
                              size: 16, color: Color(0xFF0E7C61)),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Barang diambil langsung oleh pelanggan di area gudang.',
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF0E5C49),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],

                  _SjInput(
                    label: 'NAMA PENERIMA *',
                    controller: controller.receiverNameC,
                  ),
                  const SizedBox(height: 10),
                  _SjInput(
                    label: type == 'Ambil Sendiri'
                        ? 'CATATAN LOKASI / AMBIL (OPSIONAL)'
                        : 'ALAMAT PENGIRIMAN *',
                    controller: controller.shipAddressC,
                  ),
                  const SizedBox(height: 10),
                  _SjInput(
                    label: 'CATATAN (OPSIONAL)',
                    controller: controller.shipNoteC,
                    hint: 'Tulis catatan khusus pengiriman...',
                  ),
                ],
              ),
            ),
          ],
        ),

        // UI Tombol Bawah: Batal & Kirim & Potong Stok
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
                    onPressed: (controller.isActionLoading.value ||
                            controller.isSubmitting.value)
                        ? null
                        : () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0E5C49),
                      side: const BorderSide(color: Color(0xFF0E5C49)),
                      padding: const EdgeInsets.symmetric(vertical: 13),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Batal',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: (controller.isActionLoading.value ||
                            controller.isSubmitting.value)
                        ? null
                        : controller.submitSuratJalan,
                    icon: const Icon(Icons.send_rounded, size: 17),
                    label: const Text('Kirim & Potong Stok',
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

class _SjInput extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hint;

  const _SjInput({
    required this.label,
    required this.controller,
    this.hint,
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
