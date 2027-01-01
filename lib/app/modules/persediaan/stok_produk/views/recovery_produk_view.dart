import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/custom_nav.dart';
import '../../../../widgets/fullscreen_image_viewer.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/stok_produk_controller.dart';

/// ============================================================================
/// RECOVERY PRODUK VIEW (TONG SAMPAH PRODUK) - Sub-Modul Stok Produk
/// ============================================================================
/// Dibuka dari ikon Tong Sampah pada [StokProdukView].
/// Memungkinkan petugas gudang memulihkan produk terarsip kembali ke stok aktif.
/// Hapus permanen dinonaktifkan demi menjaga integritas riwayat stok (`ON DELETE RESTRICT`).
/// Rencana DB: Query Isar `ProductLocal` dengan `deletedAt != null`.
/// ============================================================================
class RecoveryProdukView extends GetView<StokProdukController> {
  const RecoveryProdukView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final list = controller.filteredDeletedProducts;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Tong Sampah Produk
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Tong Sampah Produk',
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
                debugPrint('[RecoveryProdukView][BUTTON] Refresh AppBar ditekan');
                await controller.refreshProducts();
                Get.snackbar(
                  'Diperbarui',
                  'Daftar produk di tong sampah disegarkan.',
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
            // UI Banner Info Tong Sampah Produk
            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: theme.isDarkMode
                    ? const Color(0xFF1A2F29)
                    : const Color(0xFFE6F4EE),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_outline_rounded,
                      size: 18, color: Color(0xFFD97706)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Produk terarsip dapat dipulihkan kembali ke daftar stok aktif. Penghapusan permanen dinonaktifkan demi menjaga integritas riwayat stok.',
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

            // UI Search Bar Produk Terhapus
            WmsSearchBox(
              hint: 'Cari produk terhapus, SKU...',
              onChanged: (v) => controller.trashSearchQuery.value = v,
            ),
            const SizedBox(height: 14),

            // UI Daftar Kartu Produk di Tong Sampah
            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Center(
                  child: Text(
                    'Tong sampah produk kosong.',
                    style: TextStyle(color: theme.secondaryTextColor),
                  ),
                ),
              )
            else
              ...list.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: WmsCard(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          // UI Thumbnail Gambar / Ikon Produk di Tong Sampah
                          Container(
                            width: 52,
                            height: 52,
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
                              width: 52,
                              height: 52,
                              fit: BoxFit.cover,
                              fallbackIcon: Icons.inventory_2_outlined,
                              fallbackIconSize: 22,
                              fallbackColor: theme.secondaryTextColor,
                            ),
                          ),
                          const SizedBox(width: 12),

                          // UI Detail Nama, SKU, Pajak & Kategori
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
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
                                    Text(
                                      '${item.totalStock} ${item.unit}',
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w800,
                                        color: Color(0xFFC5221F),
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Wrap(
                                            spacing: 6,
                                            runSpacing: 4,
                                            children: [
                                              _Tag(item.sku),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 7,
                                                        vertical: 2),
                                                decoration: BoxDecoration(
                                                  color:
                                                      const Color(0xFFDFF5EC),
                                                  borderRadius:
                                                      BorderRadius.circular(6),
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
                                              _Tag(item.category),
                                              _Tag(item.typeLabel),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    // UI Tombol Pulihkan (Biru lembut); Hapus Permanen dinonaktifkan
                                    _ActionSquareBtn(
                                      icon: Icons.replay_rounded,
                                      bg: const Color(0xFFE0F2FE),
                                      fg: const Color(0xFF0284C7),
                                      onTap: () =>
                                          controller.restoreProduct(item),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
          ],
        ),
        // UI Bottom Navigation Bar (Parent Tab index 2 = Persediaan)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 2),
      );
    });
  }
}

class _Tag extends StatelessWidget {
  final String text;
  const _Tag(this.text);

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
            color: theme.secondaryTextColor),
      ),
    );
  }
}

class _ActionSquareBtn extends StatelessWidget {
  final IconData icon;
  final Color bg;
  final Color fg;
  final VoidCallback onTap;

  const _ActionSquareBtn({
    required this.icon,
    required this.bg,
    required this.fg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 18, color: fg),
      ),
    );
  }
}
