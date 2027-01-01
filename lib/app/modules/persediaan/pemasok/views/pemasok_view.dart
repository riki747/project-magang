import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_nav.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/pemasok_controller.dart';

/// ============================================================================
/// PEMASOK VIEW (DAFTAR PEMASOK) - Sub-Modul Persediaan (StockMaster WMS)
/// ============================================================================
/// Halaman Read-Only khusus Petugas Gudang:
/// - Search Bar & Filter Chips (Semua, Aktif, Nonaktif)
/// - Banner Info Mode Lihat Saja (Read-Only)
/// - Kartu Pemasok (klik / "Lihat Detail >" -> Modal Sheet Detail Pemasok)
/// - Modal Bottom Sheet Detail Pemasok: Produk yang Dipasok, Riwayat GRN,
///   dan tombol "Ajukan Restock (PR)" menuju Siklus Pembelian
/// ============================================================================
class PemasokView extends GetView<PemasokController> {
  const PemasokView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final list = controller.filteredSuppliers;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Daftar Pemasok (tanpa tombol Tambah/Hapus - Read Only)
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Daftar Pemasok',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(Icons.refresh_rounded, color: theme.primaryColor),
              onPressed: () async {
                debugPrint('[PemasokView][BUTTON] Refresh AppBar ditekan');
                await controller.refreshSuppliers();
                Get.snackbar(
                  'Diperbarui',
                  'Daftar pemasok disegarkan.',
                  snackPosition: SnackPosition.TOP,
                  margin: const EdgeInsets.all(16),
                  duration: const Duration(seconds: 1),
                );
              },
            ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            // UI Search Bar Pemasok
            WmsSearchBox(
              hint: 'Cari nama pemasok, kode, atau wilayah...',
              onChanged: (v) => controller.searchQuery.value = v,
            ),
            const SizedBox(height: 10),

            // UI Filter Chips: Semua, Aktif, Nonaktif
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ('Semua', 'Semua (${controller.suppliers.length})'),
                  ('Aktif', 'Aktif (${controller.activeCount})'),
                  ('Nonaktif', 'Nonaktif (${controller.inactiveCount})'),
                ].map((entry) {
                  final active = controller.statusFilter.value == entry.$1;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: InkWell(
                      onTap: () {
                        debugPrint('[PemasokView][BUTTON] Filter status -> ${entry.$1}');
                        controller.statusFilter.value = entry.$1;
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        height: 34,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        alignment: Alignment.center,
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
                          entry.$2,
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

            // UI Banner Info Mode Lihat Saja (Read-Only Petugas Gudang)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.isDarkMode
                    ? const Color(0xFF1A2F29)
                    : const Color(0xFFE6F4EE),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: theme.isDarkMode
                      ? const Color(0xFF28483E)
                      : const Color(0xFFBCE3D4),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.privacy_tip_outlined,
                      size: 18, color: Color(0xFF0E7C61)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Mode Lihat Saja (Read-Only). Komunikasi & pemesanan ke vendor dikelola oleh Manager/Admin.',
                      style: TextStyle(
                        fontSize: 11.5,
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
            const SizedBox(height: 14),

            // UI Daftar Container Kartu Pemasok
            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Center(
                  child: Text(
                    'Pemasok tidak ditemukan.',
                    style: TextStyle(color: theme.secondaryTextColor),
                  ),
                ),
              )
            else
              ...list.map((s) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _PemasokCard(
                      item: s,
                      onTap: () => _showDetailBottomSheet(context, s),
                    ),
                  )),
          ],
        ),
        // UI Bottom Navigation Bar (Parent Tab index 2 = Persediaan)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 2),
      );
    });
  }

  /// UI Modal Bottom Sheet Detail Pemasok (dengan latar blur halus)
  void _showDetailBottomSheet(BuildContext context, PemasokItem item) {
    debugPrint('[PemasokView][BUTTON] Buka detail pemasok ${item.code} (${item.name})');
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
        child: _DetailPemasokSheet(
          item: item,
          onClose: () => Navigator.of(sheetCtx).pop(),
          onViewAllProducts: () {
            Navigator.of(sheetCtx).pop();
            Get.toNamed(Routes.STOK_PRODUK);
          },
          onRequestRestock: () {
            Navigator.of(sheetCtx).pop();
            controller.requestRestockPr(item);
          },
        ),
      ),
    );
  }
}

/// UI Container Kartu Pemasok (Read-Only)
class _PemasokCard extends StatelessWidget {
  final PemasokItem item;
  final VoidCallback onTap;

  const _PemasokCard({required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: WmsCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // UI Ikon Truk Pemasok
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: item.isActive
                        ? const Color(0xFFE6F4EE)
                        : const Color(0xFFEDEFF2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.local_shipping_outlined,
                    size: 22,
                    color: item.isActive
                        ? const Color(0xFF0E7C61)
                        : Colors.grey.shade600,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${item.code} • ${item.category}',
                        style: TextStyle(
                          fontSize: 12,
                          color: theme.secondaryTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
                WmsStatusPill(
                  label: item.isActive ? 'Aktif' : 'Nonaktif',
                  bg: item.isActive
                      ? const Color(0xFFDFF5EC)
                      : const Color(0xFFE5E7EB),
                  fg: item.isActive
                      ? const Color(0xFF0D7A5F)
                      : Colors.grey.shade700,
                ),
              ],
            ),
            const SizedBox(height: 10),

            // UI Estimasi Waktu Kirim & Jumlah SKU
            Row(
              children: [
                Icon(Icons.access_time_rounded,
                    size: 14, color: theme.secondaryTextColor),
                const SizedBox(width: 4),
                Text(
                  'Est. ${item.leadTime}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.textColor,
                  ),
                ),
                const SizedBox(width: 14),
                Icon(Icons.inventory_2_outlined,
                    size: 14, color: theme.secondaryTextColor),
                const SizedBox(width: 4),
                Text(
                  '${item.skuCount} SKU',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: theme.textColor,
                  ),
                ),
              ],
            ),
            Divider(height: 18, color: theme.borderColor),

            // UI Baris Bawah: Info GRN Terakhir & Tautan Lihat Detail
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  item.lastGrnLabel,
                  style: TextStyle(
                      fontSize: 11.5, color: theme.secondaryTextColor),
                ),
                Row(
                  children: [
                    Text(
                      'Lihat Detail',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: theme.textColor,
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded,
                        size: 17, color: theme.textColor),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// ============================================================================
/// WIDGET MODAL BOTTOM SHEET: DETAIL PEMASOK + AJUKAN RESTOCK (PR)
/// ============================================================================
class _DetailPemasokSheet extends StatelessWidget {
  final PemasokItem item;
  final VoidCallback onClose;
  final VoidCallback onViewAllProducts;
  final VoidCallback onRequestRestock;

  const _DetailPemasokSheet({
    required this.item,
    required this.onClose,
    required this.onViewAllProducts,
    required this.onRequestRestock,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.86,
      ),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: theme.borderColor,
                borderRadius: BorderRadius.circular(4),
              ),
            ),

            // UI Header Modal Sheet Detail Pemasok
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 14, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Detail Pemasok',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Mode Lihat Saja • Referensi Operasional',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: theme.secondaryTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    radius: 16,
                    backgroundColor: theme.backgroundColor,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(Icons.close_rounded,
                          size: 18, color: theme.textColor),
                      onPressed: onClose,
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: theme.borderColor),

            // UI Konten Scrollable Detail Pemasok
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // UI Info Identitas & Alamat Gudang Pemasok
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
                          child: const Icon(Icons.local_shipping_outlined,
                              size: 20, color: Color(0xFF0E7C61)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: theme.textColor,
                                ),
                              ),
                              Text(
                                '${item.code} • ${item.category} • Est. Kirim ${item.leadTime}',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: theme.secondaryTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        WmsStatusPill(
                          label: item.isActive ? 'Aktif' : 'Nonaktif',
                          bg: item.isActive
                              ? const Color(0xFFDFF5EC)
                              : const Color(0xFFE5E7EB),
                          fg: item.isActive
                              ? const Color(0xFF0D7A5F)
                              : Colors.grey.shade700,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 14, color: theme.secondaryTextColor),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            item.regionAddress,
                            style: TextStyle(
                                fontSize: 12, color: theme.secondaryTextColor),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // UI Banner Pembatasan Kontak Vendor & Arahkan ke PR
                    Container(
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: theme.isDarkMode
                            ? const Color(0xFF1A2F29)
                            : const Color(0xFFE6F4EE),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.verified_user_outlined,
                              size: 17, color: Color(0xFF0E7C61)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Kontak langsung vendor & negosiasi harga dikelola oleh Manager/Admin. Gunakan PR untuk pengajuan restock.',
                              style: TextStyle(
                                fontSize: 11.5,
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
                    const SizedBox(height: 16),

                    // UI Section Produk yang Dipasok
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Produk yang Dipasok (${item.skuCount} SKU)',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        InkWell(
                          onTap: onViewAllProducts,
                          child: const Row(
                            children: [
                              Text(
                                'Semua',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0E7C61),
                                ),
                              ),
                              Icon(Icons.chevron_right_rounded,
                                  size: 17, color: Color(0xFF0E7C61)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    if (item.suppliedProducts.isEmpty)
                      WmsCard(
                        child: Center(
                          child: Text('Belum ada data SKU terkait.',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: theme.secondaryTextColor)),
                        ),
                      )
                    else
                      WmsCard(
                        padding: EdgeInsets.zero,
                        child: Column(
                          children: List.generate(item.suppliedProducts.length,
                              (i) {
                            final p = item.suppliedProducts[i];
                            final badgeColors = switch (p.level) {
                              'empty' => (
                                  const Color(0xFFFBE0E0),
                                  const Color(0xFFC5221F)
                                ),
                              'low' => (
                                  const Color(0xFFFEF3C7),
                                  const Color(0xFFB45309)
                                ),
                              _ => (
                                  const Color(0xFFDFF5EC),
                                  const Color(0xFF0D7A5F)
                                ),
                            };
                            return Column(
                              children: [
                                if (i > 0)
                                  Divider(height: 1, color: theme.borderColor),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(p.name,
                                                style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w700,
                                                    color: theme.textColor)),
                                            Text(p.sku,
                                                style: TextStyle(
                                                    fontSize: 11,
                                                    color: theme
                                                        .secondaryTextColor)),
                                          ],
                                        ),
                                      ),
                                      WmsStatusPill(
                                        label: p.stockBadge,
                                        bg: badgeColors.$1,
                                        fg: badgeColors.$2,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),
                      ),
                    const SizedBox(height: 16),

                    // UI Section Riwayat Penerimaan Terakhir (GRN)
                    Text(
                      'Riwayat Penerimaan Terakhir (GRN)',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: theme.textColor,
                      ),
                    ),
                    const SizedBox(height: 8),

                    if (item.recentGrns.isEmpty)
                      WmsCard(
                        child: Center(
                          child: Text('Belum ada riwayat GRN.',
                              style: TextStyle(
                                  fontSize: 12,
                                  color: theme.secondaryTextColor)),
                        ),
                      )
                    else
                      WmsCard(
                        padding: EdgeInsets.zero,
                        child: Column(
                          children:
                              List.generate(item.recentGrns.length, (i) {
                            final g = item.recentGrns[i];
                            return Column(
                              children: [
                                if (i > 0)
                                  Divider(height: 1, color: theme.borderColor),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(g.code,
                                                style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w700,
                                                    color: theme.textColor)),
                                            Text(g.info,
                                                style: TextStyle(
                                                    fontSize: 11,
                                                    color: theme
                                                        .secondaryTextColor)),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        g.qtyDelta,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF0E7C61),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // UI Footer Tombol Tutup & Ajukan Restock (PR)
            Container(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
              decoration: BoxDecoration(
                color: theme.cardColor,
                border: Border(top: BorderSide(color: theme.borderColor)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onClose,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: theme.textColor,
                        side: BorderSide(color: theme.borderColor),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Tutup',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: onRequestRestock,
                      icon: const Icon(Icons.note_add_outlined, size: 17),
                      label: const Text('Ajukan Restock (PR)',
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
          ],
        ),
      ),
    );
  }
}
