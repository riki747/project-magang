import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/fullscreen_image_viewer.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/stok_produk_controller.dart';

/// ============================================================================
/// DETAIL PRODUK VIEW (4 TABS DALAM 1 FILE) - Sub-Modul Stok Produk
/// ============================================================================
/// Memuat header produk + 4 tab dalam satu halaman:
/// - Tab 0 [Detail]  : Informasi Umum, Harga & Distribusi, Deskripsi Produk
/// - Tab 1 [Stok]    : Sebaran Stok per Lokasi + tombol "Sesuaikan" (Modal Blur)
/// - Tab 2 [Riwayat] : Filter & log mutasi stok (klik item -> Modal Detail Blur)
/// - Tab 3 [Barcode] : Printer Thermal, Pratinjau Label, Antrean & Ukuran Kertas
/// ============================================================================
class DetailProdukView extends GetView<StokProdukController> {
  const DetailProdukView({super.key});

  static const _tabs = ['Detail', 'Stok', 'Riwayat', 'Barcode'];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final prod = controller.selectedProduct.value ?? controller.products.first;
      final activeTab = controller.detailTab.value;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Detail Produk + Edit & Menu Opsi
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Detail Produk',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              tooltip: 'Edit Produk',
              icon: Icon(Icons.edit_note_rounded, color: theme.textColor),
              onPressed: () => controller.openEditForm(prod),
            ),
            PopupMenuButton<String>(
              icon: Icon(Icons.more_vert_rounded, color: theme.textColor),
              onSelected: (v) async {
                debugPrint('[DetailProdukView][BUTTON] Menu titik tiga (${prod.sku}) -> $v');
                if (v == 'edit') controller.openEditForm(prod);
                if (v == 'trash') {
                  final deleted = await controller.moveToTrash(prod);
                  if (deleted) Get.back();
                }
              },
              itemBuilder: (_) => const [
                PopupMenuItem(value: 'edit', child: Text('Edit Produk')),
                PopupMenuItem(
                    value: 'trash', child: Text('Hapus ke Tong Sampah')),
              ],
            ),
          ],
        ),
        body: Column(
          children: [
            // UI Header Summary Produk + 4 Tab Switcher (Detail, Stok, Riwayat, Barcode)
            Container(
              color: theme.headerColor,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                    child: WmsCard(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          // UI Thumbnail Foto Produk (ketuk untuk preview layar utuh)
                          InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: prod.photoPath.isEmpty
                                ? null
                                : () => showFullscreenImageViewer(
                                      imagePath: prod.photoPath,
                                      title: prod.name,
                                    ),
                            child: Container(
                              width: 60,
                              height: 60,
                              decoration: BoxDecoration(
                                color: theme.isDarkMode
                                    ? const Color(0xFF223530)
                                    : const Color(0xFFEEF2F1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: theme.borderColor),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: WmsImageDisplay(
                                path: prod.photoPath,
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                                fallbackIcon: Icons.inventory_2_outlined,
                                fallbackIconSize: 26,
                                fallbackColor: theme.secondaryTextColor,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        prod.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w800,
                                          color: theme.textColor,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    WmsStatusPill(
                                      label: '${prod.totalStock} ${prod.unit}',
                                      bg: const Color(0xFF0E5C49),
                                      fg: Colors.white,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'SKU: ${prod.sku} • ${prod.barcode}',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: theme.secondaryTextColor,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: prod.isActive
                                        ? const Color(0xFFDFF5EC)
                                        : const Color(0xFFE5E7EB),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      CircleAvatar(
                                        radius: 3,
                                        backgroundColor: prod.isActive
                                            ? const Color(0xFF10B981)
                                            : Colors.grey,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        prod.isActive ? 'Aktif' : 'Nonaktif',
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                          color: prod.isActive
                                              ? const Color(0xFF0D7A5F)
                                              : Colors.grey.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // UI Baris 4 Tab: Detail | Stok | Riwayat | Barcode
                  Row(
                    children: List.generate(_tabs.length, (i) {
                      final selected = activeTab == i;
                      return Expanded(
                        child: InkWell(
                          onTap: () {
                            debugPrint('[DetailProdukView][BUTTON] Pindah tab -> ${_tabs[i]}');
                            controller.detailTab.value = i;
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: selected
                                      ? const Color(0xFF0E5C49)
                                      : theme.borderColor,
                                  width: selected ? 2.5 : 1,
                                ),
                              ),
                            ),
                            child: Text(
                              _tabs[i],
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: selected
                                    ? FontWeight.w800
                                    : FontWeight.w500,
                                color: selected
                                    ? const Color(0xFF0E5C49)
                                    : theme.secondaryTextColor,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            // UI Konten Tab Aktif
            Expanded(
              child: switch (activeTab) {
                0 => _DetailTab(prod: prod),
                1 => _StokTab(
                    prod: prod,
                    onAdjustTap: (idx) => _showAdjustStockDialog(prod, idx),
                  ),
                2 => _RiwayatTab(onItemTap: _showHistoryDetailDialog),
                _ => _BarcodeTab(prod: prod),
              },
            ),
          ],
        ),

        // UI Bottom Action Bar (menyesuaikan tab aktif)
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: BoxDecoration(
              color: theme.cardColor,
              border: Border(top: BorderSide(color: theme.borderColor)),
            ),
            child: activeTab == 3
                ? Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            debugPrint('[DetailProdukView][BUTTON] Pratinjau PDF label (${controller.selectedLabelSize.value})');
                            Get.snackbar(
                              'Pratinjau PDF',
                              'Demo UI: Tampilkan preview PDF label ${controller.selectedLabelSize.value}.',
                              snackPosition: SnackPosition.BOTTOM,
                              margin: const EdgeInsets.all(16),
                            );
                          },
                          icon: const Icon(Icons.description_outlined,
                              size: 18),
                          label: const Text('Pratinjau PDF',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: theme.textColor,
                            side: const BorderSide(color: Color(0xFF0E5C49)),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            debugPrint('[DetailProdukView][BUTTON] Cetak ${controller.totalPrintLabels} label');
                            Get.snackbar(
                              'Cetak Label Barcode',
                              'Demo UI: Mencetak ${controller.totalPrintLabels} label ke ${controller.printerName.value}.',
                              snackPosition: SnackPosition.BOTTOM,
                              margin: const EdgeInsets.all(16),
                            );
                          },
                          icon: const Icon(Icons.print_outlined, size: 18),
                          label: Text(
                            'Cetak ${controller.totalPrintLabels} Label',
                            style: const TextStyle(fontWeight: FontWeight.w700),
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
                  )
                : Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _showAdjustStockDialog(prod, 0),
                          icon: const Icon(Icons.tune_rounded, size: 18),
                          label: const Text('Ubah / Sesuaikan Stok',
                              style: TextStyle(
                                  fontSize: 12.5, fontWeight: FontWeight.w700)),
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
                        child: ElevatedButton(
                          onPressed: () => controller.openEditForm(prod),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0E5C49),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text(
                            'Edit Informasi Produk',
                            style: TextStyle(
                                fontSize: 12.5, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      );
    });
  }

  /// UI Modal Blur Sesuaikan Stok Lokasi (Get.dialog + BackdropFilter + ImageFilter.blur)
  void _showAdjustStockDialog(ProdukItem prod, int locationIndex) {
    if (prod.locations.isEmpty) {
      debugPrint('[DetailProdukView][WARN] Modal sesuaikan stok dibatalkan: lokasi kosong');
      return;
    }
    debugPrint('[DetailProdukView][BUTTON] Buka modal sesuaikan stok ${prod.sku} locIdx=$locationIndex');
    final loc = prod.locations[locationIndex.clamp(0, prod.locations.length - 1)];

    Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: _AdjustStockDialogCard(
            prod: prod,
            loc: loc,
            locIndex: locationIndex,
          ),
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.25),
    );
  }

  /// UI Modal Blur Detail Riwayat Pergerakan Stok (saat item Riwayat diklik)
  void _showHistoryDetailDialog(StokRiwayatItem item) {
    final theme = ThemeService.to;
    Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Builder(
          builder: (dialogCtx) => Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(horizontal: 22),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Detail Riwayat Stok',
                          style: TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        onPressed: () => Navigator.of(dialogCtx).pop(),
                        icon: Icon(Icons.close_rounded, color: theme.textColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  WmsStatusPill(
                    label: '${item.category} • ${item.deltaLabel}',
                    bg: const Color(0xFFDFF5EC),
                    fg: const Color(0xFF0D7A5F),
                  ),
                  const SizedBox(height: 12),
                  _KvRow('Aktivitas', item.title),
                  _KvRow('Lokasi & Waktu', item.routeInfo),
                  _KvRow('Perubahan', item.stockFlow),
                  _KvRow('Petugas', item.officer.replaceFirst('Oleh: ', '')),
                  _KvRow('Catatan', item.note),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(dialogCtx).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E5C49),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Tutup'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.25),
    );
  }
}

/// ============================================================================
/// TAB 0: DETAIL (Informasi Umum, Harga & Distribusi, Deskripsi Produk)
/// ============================================================================
class _DetailTab extends StatelessWidget {
  final ProdukItem prod;
  const _DetailTab({required this.prod});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        WmsCard(
          child: Column(
            children: [
              const WmsSectionTitle(title: 'Informasi Umum'),
              const SizedBox(height: 12),
              _KvRow('Kategori', prod.category),
              _KvRow('Merek', prod.brand),
              _KvRow('Satuan', prod.unit),
              _KvRow('Rak Default', prod.defaultRack),
              _KvRow('Pemasok', prod.supplier),
              _KvRow('Batas Stok Menipis', '${prod.minStock} ${prod.unit}',
                  showDivider: false),
            ],
          ),
        ),
        const SizedBox(height: 12),
        // UI Distribusi & Status Katalog (HPP & Harga Jual disembunyikan untuk Role Gudang)
        const WmsCard(
          child: Column(
            children: [
              WmsSectionTitle(title: 'Distribusi & Status Katalog'),
              SizedBox(height: 12),
              _KvRow('Tipe Pajak', 'PPN Eksklusif 11%'),
              _KvRow('Akses Harga', 'Dikelola Role Finance / Admin'),
              _KvRow('Status Katalog', 'Aktif di Gudang & POS',
                  showDivider: false),
            ],
          ),
        ),
        const SizedBox(height: 12),
        WmsCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const WmsSectionTitle(title: 'Deskripsi Produk'),
              const SizedBox(height: 10),
              Text(
                prod.description,
                style: TextStyle(
                  fontSize: 12.5,
                  height: 1.45,
                  color: theme.textColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// ============================================================================
/// TAB 1: STOK PER LOKASI (Gudang & Cabang + Tombol Sesuaikan)
/// ============================================================================
class _StokTab extends StatelessWidget {
  final ProdukItem prod;
  final ValueChanged<int> onAdjustTap;

  const _StokTab({required this.prod, required this.onAdjustTap});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const WmsSectionTitle(title: 'Sebaran Stok per Lokasi'),
        const SizedBox(height: 12),
        ...List.generate(prod.locations.length, (i) {
          final loc = prod.locations[i];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            // UI Card Sebaran Stok per Lokasi
            child: WmsCard(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loc.name,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${loc.rack} • ${loc.type}',
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.secondaryTextColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${loc.stock} ${prod.unit}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0E7C61),
                          ),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () => onAdjustTap(i),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0E5C49),
                      side: const BorderSide(color: Color(0xFF0E5C49)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Sesuaikan',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

/// ============================================================================
/// TAB 2: RIWAYAT MUTASI STOK (Filter Chips + Kartu Klik -> Modal Detail)
/// ============================================================================
class _RiwayatTab extends GetView<StokProdukController> {
  final ValueChanged<StokRiwayatItem> onItemTap;
  const _RiwayatTab({required this.onItemTap});

  static const _filters = ['Semua', 'Masuk', 'Keluar', 'Penyesuaian'];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final filter = controller.historyFilter.value;
      final list = controller.historyList
          .where((e) => filter == 'Semua' || e.category == filter)
          .toList();

      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // UI Baris Filter Riwayat (Semua, Masuk, Keluar, Penyesuaian)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _filters.map((f) {
                final active = filter == f;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InkWell(
                    onTap: () => controller.historyFilter.value = f,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: active
                            ? const Color(0xFF0E5C49)
                            : theme.cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: active
                              ? const Color(0xFF0E5C49)
                              : theme.borderColor,
                        ),
                      ),
                      child: Text(
                        f,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: active ? Colors.white : theme.textColor,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),

          // UI Daftar Kartu Riwayat Pergerakan Stok (klik -> modal blur detail)
          ...list.map((item) {
            final badgeColors = switch (item.category) {
              'Masuk' => (const Color(0xFFDFF5EC), const Color(0xFF0D7A5F)),
              'Penyesuaian' =>
                (const Color(0xFFFEF3C7), const Color(0xFFD97706)),
              _ => (const Color(0xFFFBE0E0), const Color(0xFFC5221F)),
            };
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => onItemTap(item),
                borderRadius: BorderRadius.circular(14),
                child: WmsCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              item.title,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor,
                              ),
                            ),
                          ),
                          WmsStatusPill(
                            label: item.deltaLabel,
                            bg: badgeColors.$1,
                            fg: badgeColors.$2,
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.routeInfo,
                        style: TextStyle(
                            fontSize: 11.5, color: theme.secondaryTextColor),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.note,
                        style: TextStyle(fontSize: 12, color: theme.textColor),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(item.stockFlow,
                              style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: theme.textColor)),
                          Text(item.officer,
                              style: TextStyle(
                                  fontSize: 11,
                                  color: theme.secondaryTextColor)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      );
    });
  }
}

/// ============================================================================
/// TAB 3: BARCODE (Printer Thermal, Pratinjau Label, Antrean & Ukuran Kertas)
/// ============================================================================
class _BarcodeTab extends GetView<StokProdukController> {
  final ProdukItem prod;
  const _BarcodeTab({required this.prod});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // UI Status Koneksi Printer Thermal
          WmsCard(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            child: Row(
              children: [
                const CircleAvatar(
                    radius: 4, backgroundColor: Color(0xFF10B981)),
                const SizedBox(width: 8),
                Icon(Icons.print_outlined, size: 18, color: theme.textColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    controller.printerName.value,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: theme.textColor,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => Get.snackbar(
                    'Pilih Printer',
                    'Demo UI: Daftar perangkat Bluetooth/USB Printer.',
                    snackPosition: SnackPosition.BOTTOM,
                    margin: const EdgeInsets.all(16),
                  ),
                  child: const Text(
                    'Ganti',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0E7C61),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // UI Card Pratinjau Label Barcode
          WmsCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.barcode_reader, size: 17, color: theme.textColor),
                    const SizedBox(width: 6),
                    Text(
                      'Pratinjau Label (${controller.selectedLabelSize.value})',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: theme.textColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFD5DFDB)),
                    ),
                    child: Column(
                      children: [
                        Text(
                          prod.name,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF162B25),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'SKU: ${prod.sku}',
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: Color(0xFF6B7C76),
                          ),
                        ),
                        const SizedBox(height: 8),
                        // UI Garis Simulasi Barcode 1D
                        SizedBox(
                          height: 40,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(
                              28,
                              (i) => Container(
                                width: (i % 3 == 0) ? 3 : 1.5,
                                margin:
                                    EdgeInsets.only(right: (i % 4 == 0) ? 3 : 1.5),
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          prod.barcode,
                          style: const TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.2,
                            color: Color(0xFF162B25),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // UI Header Antrean Cetak Barcode
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Antrean Cetak Barcode',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: theme.textColor,
                ),
              ),
              WmsStatusPill(
                label:
                    '${controller.printQueue.length} Produk • ${controller.totalPrintLabels} Label',
                bg: const Color(0xFF0E8A68),
                fg: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 10),
          const WmsSearchBox(hint: 'Tambahkan produk lain (Nama / SKU)...'),
          const SizedBox(height: 10),

          // UI Daftar Antrean Cetak Label + Stepper Jumlah
          WmsCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: List.generate(controller.printQueue.length, (i) {
                final q = controller.printQueue[i];
                return Column(
                  children: [
                    if (i > 0) Divider(height: 1, color: theme.borderColor),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(q.name,
                                    style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: theme.textColor)),
                                Text(q.sku,
                                    style: TextStyle(
                                        fontSize: 11.5,
                                        color: theme.secondaryTextColor)),
                              ],
                            ),
                          ),
                          // Stepper - qty +
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: theme.borderColor),
                            ),
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () => controller.updatePrintQty(i, -1),
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    child: Icon(Icons.remove, size: 15),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 6),
                                  child: Text('${q.qty}',
                                      style: TextStyle(
                                          fontWeight: FontWeight.w700,
                                          color: theme.textColor)),
                                ),
                                InkWell(
                                  onTap: () => controller.updatePrintQty(i, 1),
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    child: Icon(Icons.add, size: 15),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          InkWell(
                            onTap: () => controller.removePrintItem(i),
                            child: const Icon(Icons.delete_outline_rounded,
                                size: 20, color: Color(0xFFC5221F)),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 14),

          // UI Pilihan Ukuran Kertas Label
          Text(
            'Ukuran Kertas Label',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: theme.textColor,
            ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: StokProdukController.labelSizes.map((size) {
                final active = controller.selectedLabelSize.value == size;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InkWell(
                    onTap: () => controller.selectedLabelSize.value = size,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: active
                            ? const Color(0xFF0E5C49)
                            : theme.cardColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: active
                              ? const Color(0xFF0E5C49)
                              : theme.borderColor,
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(
                            size,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: active ? Colors.white : theme.textColor,
                            ),
                          ),
                          if (active) ...[
                            const SizedBox(width: 4),
                            const Icon(Icons.check_rounded,
                                size: 14, color: Colors.white),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      );
    });
  }
}

/// ============================================================================
/// WIDGET MODAL CARD: SESUAIKAN STOK LOKASI (Di dalam Get.dialog + Blur)
/// ============================================================================
class _AdjustStockDialogCard extends StatefulWidget {
  final ProdukItem prod;
  final LokasiStokItem loc;
  final int locIndex;

  const _AdjustStockDialogCard({
    required this.prod,
    required this.loc,
    required this.locIndex,
  });

  @override
  State<_AdjustStockDialogCard> createState() => _AdjustStockDialogCardState();
}

class _AdjustStockDialogCardState extends State<_AdjustStockDialogCard> {
  // Hanya 2 mode penyesuaian: 'add' (+ Tambah) dan 'sub' (− Kurangi).
  // Mode 'set' (Setel) dihapus agar input perubahan stok lebih jelas;
  // tidak memengaruhi DB Supabase karena RPC hanya mengirim selisih (`p_delta`).
  String _mode = 'add'; // 'add' | 'sub'
  int _amount = 10;

  /// 5 pilihan cepat alasan perubahan stok (disimpan sebagai teks biasa ke
  /// kolom `catatan` di Isar & Supabase `inventory_logs`, tanpa ubah skema DB).
  static const List<String> _quickNotes = [
    'Barang masuk dari pemasok',
    'Barang keluar / terpakai',
    'Barang rusak / cacat',
    'Koreksi hitung fisik',
    'Retur / pengembalian',
  ];

  late final TextEditingController _noteC =
      TextEditingController(text: _quickNotes.first);

  @override
  void dispose() {
    _noteC.dispose();
    super.dispose();
  }

  int get _estimatedNew => _mode == 'add'
      ? widget.loc.stock + _amount
      : (widget.loc.stock - _amount).clamp(0, 999999);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final ctrl = Get.find<StokProdukController>();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Sesuaikan Stok Lokasi',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: theme.textColor,
                    ),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.close_rounded, color: theme.textColor),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // UI Pill Info Lokasi & Stok Saat Ini
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFFE6F4EE),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warehouse_outlined,
                      size: 17, color: Color(0xFF0E7C61)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${widget.loc.name} • Stok Saat Ini: ${widget.loc.stock} ${widget.prod.unit}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0E5C49),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // UI Segmented Mode: + Tambah | − Kurangi (opsi Setel dihapus)
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: theme.backgroundColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.borderColor),
              ),
              child: Row(
                children: [
                  _modeBtn('+ Tambah', 'add'),
                  _modeBtn('− Kurangi', 'sub'),
                ],
              ),
            ),
            const SizedBox(height: 14),

            Text(
              'Jumlah Penyesuaian',
              style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: theme.textColor),
            ),
            const SizedBox(height: 8),

            // UI Stepper Jumlah Penyesuaian (- 10 +)
            Container(
              height: 46,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.borderColor),
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () =>
                        setState(() => _amount = (_amount - 1).clamp(0, 999999)),
                    child: SizedBox(
                      width: 48,
                      height: double.infinity,
                      child: Icon(Icons.remove, color: theme.textColor),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      '$_amount',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: theme.textColor,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => setState(() => _amount++),
                    child: SizedBox(
                      width: 48,
                      height: double.infinity,
                      child: Icon(Icons.add, color: theme.textColor),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Estimasi stok baru: $_estimatedNew ${widget.prod.unit}',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0E7C61),
              ),
            ),
            const SizedBox(height: 14),

            Text(
              'Catatan Perubahan *',
              style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: theme.textColor),
            ),
            const SizedBox(height: 8),
            // UI 5 Pilihan Cepat Catatan Perubahan Stok (tap untuk isi otomatis)
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: _quickNotes.map((opt) {
                final selected = _noteC.text.trim() == opt;
                return InkWell(
                  onTap: () => setState(() => _noteC.text = opt),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFF0E5C49)
                          : theme.backgroundColor,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected
                            ? const Color(0xFF0E5C49)
                            : theme.borderColor,
                      ),
                    ),
                    child: Text(
                      opt,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected
                            ? Colors.white
                            : theme.secondaryTextColor,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _noteC,
              maxLines: 2,
              onChanged: (_) => setState(() {}),
              style: TextStyle(fontSize: 12.5, color: theme.textColor),
              decoration: InputDecoration(
                hintText: 'Atau tulis alasan perubahan stok...',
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
            const SizedBox(height: 16),

            // UI Tombol Batal & Simpan Perubahan
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0E5C49),
                      side: const BorderSide(color: Color(0xFF0E5C49)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Batal',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      debugPrint(
                        '[DetailProdukView][BUTTON] Simpan penyesuaian stok '
                        '(${widget.prod.sku} @ ${widget.loc.name}, mode=$_mode, amount=$_amount)',
                      );
                      ctrl.applyStockAdjustment(
                        locationIndex: widget.locIndex,
                        mode: _mode,
                        amount: _amount,
                        note: _noteC.text,
                      );
                      Navigator.of(context).pop();
                      Get.snackbar(
                        'Stok Diperbarui',
                        'Stok ${widget.loc.name} menjadi $_estimatedNew ${widget.prod.unit}.',
                        snackPosition: SnackPosition.BOTTOM,
                        margin: const EdgeInsets.all(16),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0E5C49),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Simpan Perubahan',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _modeBtn(String label, String key) {
    final active = _mode == key;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _mode = key),
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF0E5C49) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: active ? Colors.white : ThemeService.to.textColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _KvRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showDivider;

  const _KvRow(this.label, this.value, {this.showDivider = true});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 7),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(label,
                    style: TextStyle(
                        fontSize: 12.5, color: theme.secondaryTextColor)),
              ),
              Expanded(
                flex: 3,
                child: Text(
                  value,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: theme.textColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showDivider) Divider(height: 1, color: theme.borderColor),
      ],
    );
  }
}
