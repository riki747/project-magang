import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_nav.dart';
import '../../../../widgets/fullscreen_image_viewer.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/stok_produk_controller.dart';

/// ============================================================================
/// STOK PRODUK VIEW - Halaman Depan Sub-Modul Stok Produk (StockMaster WMS)
/// ============================================================================
/// Berisi:
/// - AppBar dengan ikon Tong Sampah ([Routes.RECOVERY_PRODUK]) & Refresh
/// - Search Bar + Tombol "+ Tambah" ([Routes.FORM_PRODUK])
/// - Filter Chips (Semua, Stok Rendah, Habis, Kategori)
/// - Daftar Kartu Produk (tap kartu -> [Routes.DETAIL_PRODUK], switch aktif,
///   menu titik tiga untuk Detail / Edit / Hapus ke Tong Sampah)
/// ============================================================================
class StokProdukView extends GetView<StokProdukController> {
  const StokProdukView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final items = controller.filteredProducts;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Stok Produk
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Stok Produk',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
          actions: [
            // UI Tombol Tong Sampah -> menuju halaman RecoveryProdukView
            IconButton(
              tooltip: 'Tong Sampah Produk',
              icon: Icon(Icons.delete_outline_rounded, color: theme.textColor),
              onPressed: () {
                debugPrint('[StokProdukView][BUTTON] Buka Tong Sampah Produk');
                Get.toNamed(Routes.RECOVERY_PRODUK);
              },
            ),
            // UI Tombol Refresh Daftar Stok (Isar <-> Supabase)
            IconButton(
              tooltip: 'Muat ulang stok',
              icon: Icon(Icons.refresh_rounded, color: theme.primaryColor),
              onPressed: () async {
                debugPrint('[StokProdukView][BUTTON] Refresh AppBar ditekan');
                await controller.refreshProducts();
                Get.snackbar(
                  'Diperbarui',
                  'Daftar stok produk disegarkan.',
                  snackPosition: SnackPosition.TOP,
                  margin: const EdgeInsets.all(16),
                  duration: const Duration(seconds: 1),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // UI Header Bar Pencarian + Tombol "+ Tambah" & Filter Chips
            Container(
              color: theme.headerColor,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: WmsSearchBox(
                          hint: 'Cari nama produk, SKU, kategori...',
                          onChanged: (v) => controller.searchQuery.value = v,
                        ),
                      ),
                      const SizedBox(width: 10),
                      // UI Tombol "+ Tambah" -> menuju FormProdukView (Create)
                      ElevatedButton.icon(
                        onPressed: controller.openCreateForm,
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text('Tambah',
                            style: TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w700)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0E5C49),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // UI Baris Filter Chips (Semua, Stok Rendah, Habis, Kategori)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _FilterChipBtn(
                          label: 'Semua',
                          active: controller.activeFilter.value == 'Semua',
                          onTap: () {
                            debugPrint('[StokProdukView][BUTTON] Filter chip -> Semua');
                            controller.activeFilter.value = 'Semua';
                          },
                        ),
                        const SizedBox(width: 8),
                        _FilterChipBtn(
                          label: 'Stok Rendah',
                          dotColor: const Color(0xFFEAB308),
                          active:
                              controller.activeFilter.value == 'Stok Rendah',
                          onTap: () {
                            debugPrint('[StokProdukView][BUTTON] Filter chip -> Stok Rendah');
                            controller.activeFilter.value = 'Stok Rendah';
                          },
                        ),
                        const SizedBox(width: 8),
                        _FilterChipBtn(
                          label: 'Habis',
                          dotColor: const Color(0xFFEF4444),
                          active: controller.activeFilter.value == 'Habis',
                          onTap: () {
                            debugPrint('[StokProdukView][BUTTON] Filter chip -> Habis');
                            controller.activeFilter.value = 'Habis';
                          },
                        ),
                        const SizedBox(width: 8),
                        // UI Dropdown Filter Kategori Produk
                        Container(
                          height: 34,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: theme.cardColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: theme.borderColor),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: controller.selectedCategoryFilter.value,
                              icon: Icon(Icons.keyboard_arrow_down_rounded,
                                  size: 16, color: theme.textColor),
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: theme.textColor),
                              items: StokProdukController.categories
                                  .map((c) => DropdownMenuItem(
                                        value: c,
                                        child: Text(c == 'Semua Kategori'
                                            ? 'Kategori'
                                            : c),
                                      ))
                                  .toList(),
                              onChanged: (v) {
                                if (v != null) {
                                  debugPrint('[StokProdukView][BUTTON] Filter kategori -> $v');
                                  controller.selectedCategoryFilter.value = v;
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
            ),

            // UI Daftar Kartu Stok Produk + Pull-to-Refresh (Isar `Product` <-> Supabase)
            Expanded(
              child: RefreshIndicator(
                color: const Color(0xFF0E7C61),
                onRefresh: controller.refreshProducts,
                child: items.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: 280,
                            child: Center(
                              child: Text(
                                'Produk tidak ditemukan.',
                                style:
                                    TextStyle(color: theme.secondaryTextColor),
                              ),
                            ),
                          ),
                        ],
                      )
                    : ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                        itemCount: items.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (_, i) => _ProdukCard(item: items[i]),
                      ),
              ),
            ),
          ],
        ),
        // UI Bottom Navigation Bar (Parent Tab index 2 = Persediaan)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 2),
      );
    });
  }
}

/// UI Kartu Item Produk pada Daftar Stok Produk
class _ProdukCard extends GetView<StokProdukController> {
  final ProdukItem item;
  const _ProdukCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final total = item.totalStock;
    final stockColor = total == 0
        ? const Color(0xFFC5221F)
        : (total <= item.minStock
            ? theme.textColor
            : const Color(0xFF0E7C61));

    return InkWell(
      // Tap kartu -> menuju DetailProdukView
      onTap: () => controller.openDetail(item),
      borderRadius: BorderRadius.circular(14),
      child: WmsCard(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // UI Thumbnail Gambar Produk (dukung file lokal HP & `photo_url` Supabase)
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: theme.isDarkMode
                    ? const Color(0xFF223530)
                    : const Color(0xFFEEF2F1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: theme.borderColor),
              ),
              clipBehavior: Clip.antiAlias,
              child: WmsImageDisplay(
                path: item.photoPath,
                width: 54,
                height: 54,
                fit: BoxFit.cover,
                fallbackIcon: Icons.inventory_2_outlined,
                fallbackIconSize: 24,
                fallbackColor: theme.secondaryTextColor,
              ),
            ),
            const SizedBox(width: 12),

            // UI Informasi Nama, SKU, Pajak, Kategori & Tipe Produk
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // UI Total Stok + Satuan
                      Text(
                        '$total ${item.unit}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: stockColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                _OutlineMiniTag(item.sku),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDFF5EC),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    item.taxLabel,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF0D7A5F),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Wrap(
                              spacing: 6,
                              children: [
                                _OutlineMiniTag(item.category),
                                _OutlineMiniTag(item.typeLabel),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // UI Switch Aktif Produk & Menu Titik Tiga
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Transform.scale(
                            scale: 0.78,
                            child: Switch(
                              value: item.isActive,
                              activeThumbColor: Colors.white,
                              activeTrackColor: const Color(0xFF10B981),
                              onChanged: (v) =>
                                  controller.toggleProductActive(item, v),
                            ),
                          ),
                          PopupMenuButton<String>(
                            padding: EdgeInsets.zero,
                            icon: Icon(Icons.more_vert_rounded,
                                size: 20, color: theme.textColor),
                            onSelected: (action) {
                              debugPrint(
                                '[StokProdukView][BUTTON] Menu titik tiga (${item.sku}) -> $action',
                              );
                              if (action == 'detail') {
                                controller.openDetail(item);
                              } else if (action == 'edit') {
                                controller.openEditForm(item);
                              } else if (action == 'delete') {
                                controller.moveToTrash(item);
                              }
                            },
                            itemBuilder: (_) => const [
                              PopupMenuItem(
                                  value: 'detail', child: Text('Detail Produk')),
                              PopupMenuItem(
                                  value: 'edit', child: Text('Edit Produk')),
                              PopupMenuItem(
                                  value: 'delete',
                                  child: Text('Hapus ke Tong Sampah')),
                            ],
                          ),
                        ],
                      ),
                    ],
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

class _FilterChipBtn extends StatelessWidget {
  final String label;
  final Color? dotColor;
  final bool active;
  final VoidCallback onTap;

  const _FilterChipBtn({
    required this.label,
    this.dotColor,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF0E5C49) : theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? const Color(0xFF0E5C49) : theme.borderColor,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (dotColor != null) ...[
              CircleAvatar(radius: 3.5, backgroundColor: dotColor),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: active ? Colors.white : theme.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OutlineMiniTag extends StatelessWidget {
  final String text;
  const _OutlineMiniTag(this.text);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: theme.borderColor),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: theme.secondaryTextColor,
        ),
      ),
    );
  }
}
