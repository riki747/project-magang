import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../../siklus_penjualan/views/sales_stepper.dart';
import '../controllers/siklus_pembelian_controller.dart';
import 'purchase_stepper.dart';

/// ============================================================================
/// BUAT PR VIEW (STEP 1) - Siklus Pembelian (StockMaster WMS)
/// ============================================================================
/// Dibuka dari tombol "+ Buat PR" pada [AktivitasView] (tab Siklus Pembelian)
/// atau dari halaman Daftar Pemasok -> "Ajukan Restock (PR)".
/// Berisi:
/// - Stepper 4 tahap (Step 1: PR Diajukan aktif)
/// - Informasi Dokumen (No. PR read-only, Tanggal, Tgl. Pengiriman, Lokasi)
/// - Daftar Barang yang diminta (+ Tambah Barang, QTY, Satuan)
/// - Catatan Permintaan & Lampiran File Pendukung
/// - Tombol "Simpan Draf" & "Kirim Permintaan" -> [DetailPrView]
/// ============================================================================
class BuatPrView extends GetView<SiklusPembelianController> {
  const BuatPrView({super.key});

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
        // UI Header AppBar Permintaan Pembelian Baru
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Permintaan Pembelian Baru',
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
            // UI Garis Alur Tracking (Step 1: PR Diajukan)
            const PurchaseTrackingStepper(activeStep: 1),
            const SizedBox(height: 12),

            // UI Banner Info Transaksi Baru PR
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
                  const Icon(Icons.add_shopping_cart_rounded,
                      size: 18, color: Color(0xFF0E7C61)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Transaksi Baru: Pengajuan Permintaan Pembelian (PR)',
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

            // UI Card Informasi Dokumen (No. PR, Tanggal, Tgl. Pengiriman, Lokasi)
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Informasi Dokumen',
                      style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      // UI Field Read-Only Nomor PR otomatis
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('NO. PR',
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
                                color: theme.backgroundColor,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: theme.borderColor),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      controller.prNoDisplay.value,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontSize: 12.5,
                                          color: theme.secondaryTextColor),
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
                      const SizedBox(width: 10),
                      // UI Input Tanggal PR via Kalender (showDatePicker, tanpa ketik manual)
                      Expanded(
                        child: _PrDatePickerField(
                          label: 'TANGGAL',
                          value: controller.prDateLabel,
                          onTap: () => controller.pickPrDate(
                            context,
                            isDelivery: false,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      // UI Input Tanggal Pengiriman via Kalender (showDatePicker, tanpa ketik manual)
                      Expanded(
                        child: _PrDatePickerField(
                          label: 'TGL. PENGIRIMAN',
                          value: controller.prDeliveryDateLabel,
                          onTap: () => controller.pickPrDate(
                            context,
                            isDelivery: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('LOKASI',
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
                                  value: controller.warehouseOptions
                                          .contains(controller.prLocation.value)
                                      ? controller.prLocation.value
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
                                      controller.prLocation.value = v;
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
                  // UI Dropdown Pemasok tujuan restok (terhubung ke tabel `suppliers`)
                  Text('PEMASOK / PT TUJUAN RESTOK',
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
                                .contains(controller.prSupplier.value)
                            ? controller.prSupplier.value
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
                          if (v != null) controller.prSupplier.value = v;
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Daftar Barang yang Diminta
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Daftar Barang',
                      style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 10),
                  // UI Pencarian Produk berdasarkan Nama / SKU (terhubung ke katalog StokProduk)
                  TextField(
                    controller: controller.prSearchProductC,
                    onChanged: (v) {
                      controller.prProductQuery.value = v;
                      if (v.trim().isNotEmpty &&
                          !controller.showPrCatalogPicker.value) {
                        controller.showPrCatalogPicker.value = true;
                      }
                    },
                    style: TextStyle(fontSize: 12.5, color: theme.textColor),
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: 'Cari nama produk atau SKU...',
                      hintStyle: TextStyle(
                          fontSize: 12, color: theme.secondaryTextColor),
                      prefixIcon: Icon(Icons.search_rounded,
                          size: 19, color: theme.secondaryTextColor),
                      suffixIcon: controller.prProductQuery.value.isNotEmpty
                          ? IconButton(
                              visualDensity: VisualDensity.compact,
                              icon: Icon(Icons.close_rounded,
                                  size: 17, color: theme.secondaryTextColor),
                              onPressed: () {
                                controller.prSearchProductC.clear();
                                controller.prProductQuery.value = '';
                              },
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                        borderSide: BorderSide(color: theme.borderColor),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                        borderSide: BorderSide(color: theme.borderColor),
                      ),
                    ),
                  ),

                  // UI Hasil Pencarian / Pemilih Katalog Produk (muncul saat mencari atau klik Tambah Barang)
                  if (controller.showPrCatalogPicker.value ||
                      controller.prProductQuery.value.trim().isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Container(
                      constraints: const BoxConstraints(maxHeight: 200),
                      decoration: BoxDecoration(
                        color: theme.backgroundColor,
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(color: theme.borderColor),
                      ),
                      child: controller.filteredPrCatalog.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.all(14),
                              child: Text(
                                'Produk tidak ditemukan di katalog.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: theme.secondaryTextColor,
                                ),
                              ),
                            )
                          : ListView.separated(
                              shrinkWrap: true,
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              itemCount: controller.filteredPrCatalog.length,
                              separatorBuilder: (_, _) =>
                                  Divider(height: 1, color: theme.borderColor),
                              itemBuilder: (_, idx) {
                                final prod =
                                    controller.filteredPrCatalog[idx];
                                final alreadyAdded = controller.prDraftItems
                                    .any((e) =>
                                        e.sku.toLowerCase() ==
                                        prod.sku.toLowerCase());
                                return ListTile(
                                  dense: true,
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 2),
                                  title: Text(
                                    prod.name,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: theme.textColor,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${prod.sku} • Stok: ${prod.totalStock} ${prod.unit}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: theme.secondaryTextColor,
                                    ),
                                  ),
                                  trailing: ElevatedButton(
                                    onPressed: () =>
                                        controller.addProductToPrDraft(prod),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: alreadyAdded
                                          ? const Color(0xFFDFF5EC)
                                          : const Color(0xFF0E5C49),
                                      foregroundColor: alreadyAdded
                                          ? const Color(0xFF0D7A5F)
                                          : Colors.white,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 6),
                                      minimumSize: Size.zero,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                    ),
                                    child: Text(
                                      alreadyAdded ? '+1 Qty' : 'Tambahkan',
                                      style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700),
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                  const SizedBox(height: 12),

                  // UI Baris Item Barang PR (QTY & Satuan)
                  ...List.generate(controller.prDraftItems.length, (i) {
                    final item = controller.prDraftItems[i];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (i > 0) ...[
                            Divider(height: 14, color: theme.borderColor),
                          ],
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE6F4EE),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(Icons.inventory_2_outlined,
                                    color: Color(0xFF0E7C61), size: 20),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.productName,
                                        style: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w800,
                                            color: theme.textColor)),
                                    Text(item.sku,
                                        style: TextStyle(
                                            fontSize: 11,
                                            color: theme.secondaryTextColor)),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: 64,
                                height: 38,
                                child: TextFormField(
                                  key: ValueKey(item.sku),
                                  initialValue: '${item.qty}',
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  onChanged: (v) =>
                                      item.qty = int.tryParse(v) ?? item.qty,
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: theme.textColor),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 9),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide:
                                          BorderSide(color: theme.borderColor),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide:
                                          BorderSide(color: theme.borderColor),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                height: 38,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: theme.borderColor),
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    value: item.unit,
                                    style: TextStyle(
                                        fontSize: 12, color: theme.textColor),
                                    items: SiklusPembelianController.unitOptions
                                        .map((u) => DropdownMenuItem(
                                            value: u, child: Text(u)))
                                        .toList(),
                                    onChanged: (v) {
                                      if (v != null) {
                                        item.unit = v;
                                        controller.prDraftItems.refresh();
                                      }
                                    },
                                  ),
                                ),
                              ),
                              if (controller.prDraftItems.length > 1)
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  onPressed: () =>
                                      controller.removePrDraftItem(i),
                                  icon: Icon(Icons.close_rounded,
                                      size: 18,
                                      color: theme.secondaryTextColor),
                                ),
                            ],
                          ),
                          if (item.note.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                'Catatan: ${item.note}',
                                style: TextStyle(
                                    fontSize: 11,
                                    color: theme.secondaryTextColor),
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }),

                  // UI Tombol "+ Tambah Barang" -> tampil/sembunyikan daftar katalog produk
                  OutlinedButton.icon(
                    onPressed: controller.togglePrCatalogPicker,
                    icon: Icon(
                      controller.showPrCatalogPicker.value
                          ? Icons.expand_less_rounded
                          : Icons.add_rounded,
                      size: 17,
                    ),
                    label: Text(
                      controller.showPrCatalogPicker.value
                          ? 'Tutup Daftar Produk'
                          : 'Tambah Barang',
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.textColor,
                      side: BorderSide(color: theme.borderColor),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 7),
                      minimumSize: Size.zero,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Card Catatan Permintaan & Lampiran File Pendukung
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Catatan Permintaan',
                      style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: controller.prNoteC,
                    maxLines: 3,
                    style: TextStyle(fontSize: 12.5, color: theme.textColor),
                    decoration: InputDecoration(
                      hintText: 'Tulis catatan permintaan pembelian...',
                      hintStyle: TextStyle(
                          fontSize: 12, color: theme.secondaryTextColor),
                      contentPadding: const EdgeInsets.all(12),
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
                  Text('Lampiran File Pendukung',
                      style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () {
                      controller.prAttachmentName.value =
                          'rekap_kebutuhan_gudang.pdf';
                      Get.snackbar('Lampiran Dipilih (Demo)',
                          'rekap_kebutuhan_gudang.pdf ditambahkan.',
                          snackPosition: SnackPosition.BOTTOM,
                          margin: const EdgeInsets.all(16));
                    },
                    icon: const Icon(Icons.attach_file_rounded, size: 17),
                    label: Text(
                      controller.prAttachmentName.value.isEmpty
                          ? 'Unggah dokumen pendukung (PDF/Foto)'
                          : controller.prAttachmentName.value,
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: theme.textColor,
                      side: BorderSide(color: theme.borderColor),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        // UI Tombol Bawah: Simpan Draf & Kirim Permintaan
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
                    onPressed: busy
                        ? null
                        : () => controller.submitPr(isDraft: true),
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
                    onPressed: busy
                        ? null
                        : () => controller.submitPr(isDraft: false),
                    icon: const Icon(Icons.send_outlined, size: 17),
                    label: const Text('Kirim Permintaan',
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

/// UI Field Tanggal PR Read-Only yang membuka DatePicker Kalender
class _PrDatePickerField extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;

  const _PrDatePickerField({
    required this.label,
    required this.value,
    required this.onTap,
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
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: theme.borderColor),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: theme.textColor),
                  ),
                ),
                Icon(Icons.calendar_today_outlined,
                    size: 15, color: theme.secondaryTextColor),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
