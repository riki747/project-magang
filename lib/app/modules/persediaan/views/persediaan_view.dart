import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_pages.dart';
import '../../../widgets/custom_nav.dart';
import '../../../widgets/wms_ui.dart';
import '../../theme/theme_service.dart';
import '../controllers/persediaan_controller.dart';

/// ============================================================================
/// PERSEDIAAN VIEW - Parent Tab 2 (StockMaster WMS)
/// ============================================================================
/// Parent halaman modul Persediaan berisi:
/// - Hero Banner Kelola Persediaan & lokasi gudang aktif
/// - 3 Kartu Ringkasan (Total Produk, Stok Menipis, Stok Habis)
/// - Menu Persediaan: Stok Produk, Stok Opname, Grid 2x2 (Rak & Lokasi, Kategori,
///   Daftar Pemasok, Kelola Gudang), dan Laporan & Kartu Stok
/// ============================================================================
class PersediaanView extends GetView<PersediaanController> {
  const PersediaanView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Persediaan
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          title: Text(
            'Persediaan',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
          actions: [
           
            // UI Lonceng Notifikasi Stok (selaras dengan Home: iconSize 26 & badge angka)
            const Padding(
              padding: EdgeInsets.only(right: 8),
              child: WmsNotifBellButton(iconSize: 26),
            ),
          ],
        ),
        // UI Pull-to-Refresh Ringkasan Persediaan (Isar <-> Supabase)
        body: RefreshIndicator(
          color: const Color(0xFF0E7C61),
          onRefresh: controller.refreshSummary,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            // UI Hero Banner Kelola Persediaan
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF148365), Color(0xFF0B4F3E)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0E7C61).withValues(alpha: 0.24),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -6,
                    bottom: -14,
                    child: Icon(
                      Icons.warehouse_outlined,
                      size: 88,
                      color: Colors.white.withValues(alpha: 0.12),
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // UI Ikon Kotak Produk pada Banner
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.inventory_2_outlined,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Kelola Persediaan',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                // UI Badge Gudang Aktif
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.18),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const CircleAvatar(
                                        radius: 3.5,
                                        backgroundColor: Color(0xFF4ADE80),
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        controller.activeWarehouse.value,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Pantau stok multi-lokasi, rak & kategori',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // UI 3 Kartu Ringkasan Persediaan (Total Produk, Menipis, Habis)
            Row(
              children: [
                _StockSummaryCard(
                  icon: Icons.inventory_2_outlined,
                  iconBg: const Color(0xFFE6F4EE),
                  accent: const Color(0xFF0E7C61),
                  count: '${controller.totalProduk.value}',
                  countColor: theme.textColor,
                  label: 'Total Produk',
                ),
                const SizedBox(width: 10),
                _StockSummaryCard(
                  icon: Icons.warning_amber_rounded,
                  iconBg: const Color(0xFFFEF3C7),
                  accent: const Color(0xFFD97706),
                  count: '${controller.stokMenipis.value}',
                  countColor: const Color(0xFFD97706),
                  label: 'Stok Menipis',
                ),
                const SizedBox(width: 10),
                _StockSummaryCard(
                  icon: Icons.cancel_outlined,
                  iconBg: const Color(0xFFFBE0E0),
                  accent: const Color(0xFFC5221F),
                  count: '${controller.stokHabis.value}',
                  countColor: const Color(0xFFC5221F),
                  label: 'Stok Habis',
                ),
              ],
            ),
            const SizedBox(height: 18),

            // UI Section Header Menu Persediaan
            const WmsSectionTitle(
              title: 'MENU PERSEDIAAN',
              accentColor: Color(0xFF0E5C49),
            ),
            const SizedBox(height: 12),

            // UI Container Menu Utama Stok Produk (menuju halaman StokProdukView)
            InkWell(
              onTap: () {
                debugPrint('[PersediaanView][BUTTON] Buka Stok Produk');
                Get.toNamed(Routes.STOK_PRODUK);
              },
              borderRadius: BorderRadius.circular(14),
              child: WmsCard(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F4EE),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.inventory_2_outlined,
                        color: Color(0xFF0E7C61),
                        size: 23,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Stok Produk',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Kelola katalog, lokasi rak & penyesuaian stok',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: theme.secondaryTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: theme.secondaryTextColor,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // UI Container Menu Stok Opname (menuju halaman StokOpnameView)
            InkWell(
              onTap: () {
                debugPrint('[PersediaanView][BUTTON] Buka Stok Opname');
                Get.toNamed(Routes.STOK_OPNAME);
              },
              borderRadius: BorderRadius.circular(14),
              child: WmsCard(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F4EE),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.assignment_turned_in_outlined,
                        color: Color(0xFF0E7C61),
                        size: 23,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Stok Opname',
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Audit & hitung fisik, kelola selisih surplus & susut',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: theme.secondaryTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      color: theme.secondaryTextColor,
                      size: 22,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // UI Grid 2x2 Menu Rak & Lokasi, Kategori, Daftar Pemasok, Kelola Gudang
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.gridMenus.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.18,
              ),
              itemBuilder: (_, i) {
                final menu = controller.gridMenus[i];
                // UI Container Kartu Menu Persediaan (Rak & Lokasi, Kategori, Daftar Pemasok, Kelola Gudang)
                return InkWell(
                  onTap: () {
                    debugPrint('[PersediaanView][BUTTON] Buka menu grid: ${menu.title}');
                    if (menu.title == 'Rak & Lokasi') {
                      Get.toNamed(Routes.KELOLA_RAK);
                    } else if (menu.title == 'Kategori') {
                      Get.toNamed(Routes.KELOLA_KATEGORI);
                    } else if (menu.title == 'Daftar Pemasok') {
                      Get.toNamed(Routes.DAFTAR_PEMASOK);
                    } else if (menu.title == 'Kelola Gudang') {
                      Get.toNamed(Routes.KELOLA_GUDANG);
                    } else {
                      controller.openMenuPreview(menu.title, menu.destination);
                    }
                  },
                  borderRadius: BorderRadius.circular(14),
                  child: WmsCard(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE6F4EE),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            menu.icon,
                            color: const Color(0xFF0E7C61),
                            size: 21,
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    menu.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: theme.textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    menu.subtitle,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: theme.secondaryTextColor,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              size: 18,
                              color: theme.secondaryTextColor,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),

            // UI Container Laporan & Kartu Stok (menuju halaman LaporanStokView)
            InkWell(
              onTap: () {
                debugPrint('[PersediaanView][BUTTON] Buka Laporan & Kartu Stok');
                Get.toNamed(Routes.LAPORAN_STOK);
              },
              borderRadius: BorderRadius.circular(14),
              child: WmsCard(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6F4EE),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.description_outlined,
                        color: Color(0xFF0E7C61),
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Laporan & Kartu Stok',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: theme.textColor,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Umur persediaan, pergerakan & mutasi',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: theme.secondaryTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 20,
                      color: theme.secondaryTextColor,
                    ),
                  ],
                ),
              ),
            ),
          ],
          ),
        ),
        // UI Bottom Navigation Bar (Parent Tab index 2 = Persediaan)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 2),
      );
    });
  }
}

/// UI Kartu Metrik Ringkasan Persediaan (Total Produk, Stok Menipis, Stok Habis)
class _StockSummaryCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color accent;
  final String count;
  final Color countColor;
  final String label;

  const _StockSummaryCard({
    required this.icon,
    required this.iconBg,
    required this.accent,
    required this.count,
    required this.countColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Expanded(
      child: WmsCard(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        child: Column(
          children: [
            CircleAvatar(
              radius: 17,
              backgroundColor: iconBg,
              child: Icon(icon, size: 18, color: accent),
            ),
            const SizedBox(height: 8),
            Text(
              count,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: countColor,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11, color: theme.secondaryTextColor),
            ),
          ],
        ),
      ),
    );
  }
}
