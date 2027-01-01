import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../widgets/fullscreen_image_viewer.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/stok_produk_controller.dart';

/// ============================================================================
/// FORM PRODUK VIEW (CREATE & EDIT PRODUK) - Sub-Modul Stok Produk
/// ============================================================================
/// Satu halaman dipakai bersama untuk Tambah Produk Baru & Edit Produk
/// (dikontrol oleh `controller.isEditMode`):
/// - Unggah Foto Produk
/// - Informasi Dasar (Nama, SKU, Barcode, Kategori, Merek, Deskripsi)
/// - Pengaturan Dasar (Tipe Pajak, Persentase, Stok Minimum, Satuan Dasar)
/// - Batas Penjualan Anti-Hoarding (Batas Kasir B2C & Batas Grosir B2B)
/// - Pemetaan Lokasi Gudang/Cabang (Checklist + Stok Awal & Kapasitas Max)
///
/// Rencana Integrasi DB: Simpan ke Isar `Product` & `LocationStock` -> sync Supabase.
/// ============================================================================
class FormProdukView extends GetView<StokProdukController> {
  const FormProdukView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final isEdit = controller.isEditMode.value;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Form Produk
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            isEdit ? 'Edit Produk' : 'Tambah Produk Baru',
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
            // UI Kartu Foto Produk (Boleh Kamera & Galeri + Preview Layar Utuh)
            WmsCard(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Foto Produk',
                      style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 8),
                  if (controller.formPhotoPath.value.isNotEmpty)
                    Stack(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => showFullscreenImageViewer(
                            imagePath: controller.formPhotoPath.value,
                            title: isEdit ? 'Foto Produk' : 'Preview Foto Produk',
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: WmsImageDisplay(
                              path: controller.formPhotoPath.value,
                              height: 160,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              fallbackIcon: Icons.broken_image_outlined,
                              fallbackIconSize: 36,
                              fallbackColor: theme.secondaryTextColor,
                            ),
                          ),
                        ),
                        Positioned(
                          right: 8,
                          top: 8,
                          child: InkWell(
                            onTap: controller.removeProductPhoto,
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
                            child: const Text(
                              'Ketuk preview utuh',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ],
                    )
                  else
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        color: theme.isDarkMode
                            ? const Color(0xFF1A2B26)
                            : const Color(0xFFEEF5F2),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF9AC5B7)),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.add_photo_alternate_outlined,
                              size: 32, color: Color(0xFF0E7C61)),
                          const SizedBox(height: 4),
                          Text(
                            'Pilih foto dari Galeri atau ambil via Kamera',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: theme.secondaryTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () =>
                              controller.pickProductPhoto(ImageSource.camera),
                          icon: const Icon(Icons.camera_alt_outlined, size: 17),
                          label: const Text('Kamera',
                              style: TextStyle(
                                  fontSize: 12.5, fontWeight: FontWeight.w700)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0E5C49),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () =>
                              controller.pickProductPhoto(ImageSource.gallery),
                          icon: const Icon(Icons.photo_library_outlined,
                              size: 17),
                          label: const Text('Galeri',
                              style: TextStyle(
                                  fontSize: 12.5, fontWeight: FontWeight.w700)),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFF0E5C49),
                            side: const BorderSide(color: Color(0xFF0E5C49)),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // UI Card 1: Informasi Dasar Produk
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Informasi Dasar',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 14),
                  _BorderInput(
                    controller: controller.nameC,
                    label: 'Nama Produk *',
                    hint: 'Contoh: Speaker Bluetooth Mini',
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _BorderInput(
                          controller: controller.skuC,
                          label: 'SKU *',
                          hint: 'Contoh: ELK-SPK-01',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _BorderInput(
                          controller: controller.barcodeC,
                          label: 'Barcode (Opsional)',
                          hint: 'Contoh: 8991001000011',
                          suffix: IconButton(
                            tooltip: 'Scan Barcode Produk',
                            padding: EdgeInsets.zero,
                            onPressed: controller.scanBarcodeIntoForm,
                            icon: const Icon(Icons.qr_code_scanner_rounded,
                                size: 19, color: Color(0xFF0E7C61)),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _BorderDropdown(
                    label: 'Kategori *',
                    hint: 'Pilih Kategori',
                    value: controller.formCategory.value,
                    items: StokProdukController.categories
                        .where((e) => e != 'Semua Kategori')
                        .toList(),
                    onChanged: (v) => controller.formCategory.value = v,
                  ),
                  const SizedBox(height: 12),
                  _BorderDropdown(
                    label: 'Merek',
                    hint: 'Pilih Merek',
                    value: controller.formBrand.value,
                    items: StokProdukController.brands,
                    onChanged: (v) => controller.formBrand.value = v,
                  ),
                  const SizedBox(height: 12),
                  _BorderInput(
                    controller: controller.descC,
                    label: 'Keterangan / Deskripsi',
                    hint: 'Deskripsi singkat produk...',
                    maxLines: 3,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // UI Card 2: Pengaturan Dasar (Pajak, Stok Minimum, Satuan Dasar)
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pengaturan Dasar',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 2),
                  Text('Pajak, satuan dasar, dan batas minimum inventori',
                      style: TextStyle(
                          fontSize: 11.5, color: theme.secondaryTextColor)),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: _BorderDropdown(
                          label: 'Tipe Pajak',
                          hint: 'Pajak Eksklusif',
                          value: controller.formTaxType.value,
                          items: const ['Pajak Eksklusif', 'Pajak Inklusif', 'Bebas Pajak'],
                          onChanged: (v) {
                            if (v != null) controller.formTaxType.value = v;
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        flex: 2,
                        child: _BorderInput(
                          controller: controller.taxPercentC,
                          label: 'Persentase',
                          hint: '11',
                          keyboardType: TextInputType.number,
                          suffix: Text('%',
                              style: TextStyle(color: theme.secondaryTextColor)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _BorderInput(
                    controller: controller.minStockC,
                    label: 'Stok Minimum (Alert Peringatan)',
                    hint: '10',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Satuan Dasar *',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: theme.textColor)),
                      InkWell(
                        onTap: () {
                          debugPrint('[FormProdukView][BUTTON] Tambah Satuan custom diklik');
                          Get.snackbar('Tambah Satuan',
                              'Demo UI: Dialog tambah satuan custom.',
                              snackPosition: SnackPosition.BOTTOM,
                              margin: const EdgeInsets.all(16));
                        },
                        child: const Text('+ Tambah Satuan',
                            style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0E7C61))),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  _BorderDropdown(
                    label: '',
                    hint: 'Pilih Satuan (Unit, Pcs, Set, Box, Dus)',
                    value: controller.formUnit.value,
                    items: StokProdukController.units,
                    onChanged: (v) => controller.formUnit.value = v,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // UI Card 3: Batas Penjualan (Anti-Hoarding POS & Grosir)
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Batas Penjualan (Anti-Hoarding)',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 2),
                  Text(
                      'Atur batasan jumlah pembelian per transaksi untuk mencegah penimbunan',
                      style: TextStyle(
                          fontSize: 11, color: theme.secondaryTextColor)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _LimitChannelCard(
                          icon: Icons.point_of_sale_rounded,
                          title: 'Batas Kasir\n(POS / B2C)',
                          minC: controller.posMinC,
                          maxC: controller.posMaxC,
                          unitLabel: controller.formUnit.value ?? 'Pcs',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _LimitChannelCard(
                          icon: Icons.receipt_long_rounded,
                          title: 'Batas Grosir\n(Invoice / B2B)',
                          minC: controller.b2bMinC,
                          maxC: controller.b2bMaxC,
                          unitLabel: controller.formUnit.value ?? 'Pcs',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // UI Card 4: Pemetaan Lokasi Penyimpanan Gudang & Cabang
            WmsCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pemetaan Lokasi',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor)),
                  const SizedBox(height: 2),
                  Text(
                      'Tentukan toko atau gudang penyimpanan produk beserta kapasitasnya',
                      style: TextStyle(
                          fontSize: 11, color: theme.secondaryTextColor)),
                  const SizedBox(height: 12),
                  ...List.generate(controller.formLocations.length, (i) {
                    final loc = controller.formLocations[i];
                    final checked = loc['checked'] == true;
                    final isGudang = loc['type'] == 'Gudang';
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      // UI Item Pemetaan Lokasi Gudang/Cabang
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: checked
                              ? (theme.isDarkMode
                                  ? const Color(0xFF1A2F29)
                                  : const Color(0xFFF2F9F6))
                              : theme.backgroundColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: checked
                                ? const Color(0xFF0E7C61)
                                : theme.borderColor,
                          ),
                        ),
                        child: Column(
                          children: [
                            InkWell(
                              onTap: () {
                                loc['checked'] = !checked;
                                controller.formLocations.refresh();
                              },
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: checked,
                                    visualDensity: VisualDensity.compact,
                                    activeColor: const Color(0xFF0E5C49),
                                    onChanged: (v) {
                                      loc['checked'] = v ?? false;
                                      controller.formLocations.refresh();
                                    },
                                  ),
                                  Icon(
                                    isGudang
                                        ? Icons.warehouse_outlined
                                        : Icons.storefront_outlined,
                                    size: 18,
                                    color: theme.textColor,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      loc['name'] as String,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: theme.textColor,
                                      ),
                                    ),
                                  ),
                                  WmsStatusPill(
                                    label: loc['type'] as String,
                                    bg: isGudang
                                        ? const Color(0xFFE5E7EB)
                                        : const Color(0xFFDFF5EC),
                                    fg: isGudang
                                        ? const Color(0xFF374151)
                                        : const Color(0xFF0D7A5F),
                                  ),
                                ],
                              ),
                            ),
                            if (checked) ...[
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: _MiniNumberBox(
                                      label: 'Stok Awal',
                                      initial: '${loc['init']}',
                                      onChanged: (v) => loc['init'] = v,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: _MiniNumberBox(
                                      label: 'Kapasitas (Max)',
                                      initial: '${loc['max']}',
                                      onChanged: (v) => loc['max'] = v,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
        // UI Tombol Simpan Tetap di Bawah (Create / Edit)
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: BoxDecoration(
              color: theme.cardColor,
              border: Border(top: BorderSide(color: theme.borderColor)),
            ),
            child: SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: controller.saveForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0E5C49),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(
                  isEdit ? 'Simpan Perubahan' : 'Simpan Produk Baru',
                  style: const TextStyle(
                      fontSize: 14, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}

/// UI Input Teks dengan Label Mengambang & Border Rapi
class _BorderInput extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final int maxLines;
  final TextInputType keyboardType;
  final Widget? suffix;

  const _BorderInput({
    required this.controller,
    required this.label,
    required this.hint,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: TextStyle(fontSize: 13, color: theme.textColor),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelStyle: TextStyle(fontSize: 12.5, color: theme.secondaryTextColor),
        hintStyle: TextStyle(fontSize: 12.5, color: theme.secondaryTextColor),
        suffixIcon: suffix == null
            ? null
            : Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [suffix!],
                ),
              ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.borderColor),
        ),
      ),
    );
  }
}

class _BorderDropdown extends StatelessWidget {
  final String label;
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _BorderDropdown({
    required this.label,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      style: TextStyle(fontSize: 13, color: theme.textColor),
      decoration: InputDecoration(
        labelText: label.isEmpty ? null : label,
        hintText: hint,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelStyle: TextStyle(fontSize: 12.5, color: theme.secondaryTextColor),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.borderColor),
        ),
      ),
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }
}

class _LimitChannelCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final TextEditingController minC;
  final TextEditingController maxC;
  final String unitLabel;

  const _LimitChannelCard({
    required this.icon,
    required this.title,
    required this.minC,
    required this.maxC,
    required this.unitLabel,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: const Color(0xFF0E7C61)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(title,
                    style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: theme.textColor)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _BorderInput(
            controller: minC,
            label: 'Min. Beli',
            hint: '1',
            keyboardType: TextInputType.number,
            suffix: Text(unitLabel,
                style:
                    TextStyle(fontSize: 11, color: theme.secondaryTextColor)),
          ),
          const SizedBox(height: 10),
          _BorderInput(
            controller: maxC,
            label: 'Maks. Beli',
            hint: '50',
            keyboardType: TextInputType.number,
            suffix: Text(unitLabel,
                style:
                    TextStyle(fontSize: 11, color: theme.secondaryTextColor)),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Satuan:',
                  style: TextStyle(
                      fontSize: 11, color: theme.secondaryTextColor)),
              Text(unitLabel,
                  style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: theme.textColor)),
            ],
          ),
        ],
      ),
    );
  }
}

class _MiniNumberBox extends StatelessWidget {
  final String label;
  final String initial;
  final ValueChanged<String> onChanged;

  const _MiniNumberBox({
    required this.label,
    required this.initial,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return TextFormField(
      initialValue: initial,
      keyboardType: TextInputType.number,
      onChanged: onChanged,
      style: TextStyle(fontSize: 12.5, color: theme.textColor),
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        isDense: true,
        filled: true,
        fillColor: theme.cardColor,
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
    );
  }
}
