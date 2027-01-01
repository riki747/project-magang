import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_nav.dart';
import '../../../widgets/wms_ui.dart';
import '../../theme/theme_service.dart';
import '../controllers/home_controller.dart';
import '../tugas_wms/controllers/tugas_wms_controller.dart';

/// ============================================================================
/// HOME VIEW (BERANDA GUDANG) - Parent Tab 0 (StockMaster WMS)
/// ============================================================================
/// Halaman utama Beranda menggunakan [CustomBottomNav] (currentIndex: 0).
/// Berisi header status gudang, 3 kartu aksi cepat, banner Scan Barcode
/// Emerald (non-biru), kartu Peringatan Stok Rendah, dan ringkasan tugas WMS.
/// ============================================================================
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final taskCtrl = Get.find<TugasWmsController>();

    return Obx(() {
      final theme = ThemeService.to;
      final online = controller.isOnline.value;
      final task = taskCtrl.spotlightTask;
      final firstItem =
          task != null && task.items.isNotEmpty ? task.items.first : null;
      final routeLabel = firstItem != null
          ? '${firstItem.sourceRack} → ${firstItem.targetRack.replaceAll(' (Tujuan)', '')}'
          : (task?.warehouse ?? controller.activeWarehouseName.value);
      final qtySummary = firstItem != null
          ? '${firstItem.requestedQty} ${firstItem.unit} (${firstItem.productName})'
          : (task?.itemsSummary ?? '-');
      final lowCount = controller.lowStockTotalCount.value;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        body: SafeArea(
          // UI Pull-to-Refresh Beranda (sinkronisasi ringkasan stok & Tugas WMS)
          child: RefreshIndicator(
            color: const Color(0xFF0E7C61),
            onRefresh: controller.refreshHome,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // UI Header Brand WMS, Lokasi Gudang, Status Online & Notifikasi
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'WMS StockMaster',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: theme.isDarkMode
                                  ? theme.textColor
                                  : const Color(0xFF0B4A3B),
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 8,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.location_on_outlined,
                                      size: 14, color: theme.secondaryTextColor),
                                  const SizedBox(width: 2),
                                  Text(
                                    controller.activeWarehouseName.value,
                                    style: TextStyle(
                                        fontSize: 12.5,
                                        color: theme.secondaryTextColor),
                                  ),
                                ],
                              ),
                              // UI Badge Status Koneksi Online (Supabase) / Offline (Isar)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: online
                                      ? const Color(0xFFDFF5EC)
                                      : const Color(0xFFFEF3C7),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CircleAvatar(
                                      radius: 3.5,
                                      backgroundColor: online
                                          ? const Color(0xFF10B981)
                                          : const Color(0xFFD97706),
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      online
                                          ? 'Terhubung (Online)'
                                          : 'Mode Offline (Isar)',
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w700,
                                        color: online
                                            ? const Color(0xFF0D7A5F)
                                            : const Color(0xFFB45309),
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
                    // UI Tombol Notifikasi + Badge Jumlah Belum Dibaca (hilang jika semua dibaca)
                    const WmsNotifBellButton(iconSize: 26),
                  ],
                ),

                // UI Baris Info Sinkronisasi Terakhir (Isar <-> Supabase)
                InkWell(
                  onTap: controller.syncNow,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.sync_rounded,
                            size: 14, color: theme.secondaryTextColor),
                        const SizedBox(width: 5),
                        Text(
                          'Sinkronisasi Terakhir: ${controller.lastSyncTime.value}',
                          style: TextStyle(
                              fontSize: 11.5, color: theme.secondaryTextColor),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // UI 3 Container Menu Cepat (Katalog & Stok, Terima Barang, Mutasi & Opname)
                Row(
                  children: [
                    _QuickMenuCard(
                      icon: Icons.shelves,
                      title: 'Katalog & Stok',
                      subtitle: 'Master Produk /\nStock Catalog',
                      // Menuju StokProdukView (Isar: ProductItem & RackStock)
                      onTap: controller.goToKatalogStok,
                    ),
                    const SizedBox(width: 10),
                    _QuickMenuCard(
                      icon: Icons.move_to_inbox_rounded,
                      title: 'Terima Barang',
                      subtitle: 'Inbound Goods /\nGRN',
                      // Menuju Aktivitas Tab Siklus Pembelian / PR & GRN (Isar: GoodsReceipt)
                      onTap: controller.goToTerimaBarang,
                    ),
                    const SizedBox(width: 10),
                    _QuickMenuCard(
                      icon: Icons.swap_horiz_rounded,
                      title: 'Mutasi & Opname',
                      subtitle: 'Stock Movement &\nCount',
                      // Menuju StokOpnameView (Isar: StockOpnameSession & StockMovement)
                      onTap: controller.goToMutasiOpname,
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // UI Banner Scan Barcode Cepat (Gradasi Emerald, buka live camera + senter)
                InkWell(
                  // Menuju BarcodeScannerView mode 'adhoc' (tanpa upload gambar)
                  // -> Lookup Isar `Product.barcode`/`sku` -> DetailProdukView
                  onTap: controller.openQuickBarcodeScanner,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF138E6E), Color(0xFF0A5C48)],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFF0E7C61).withValues(alpha: 0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.qr_code_scanner_rounded,
                                color: Colors.white, size: 20),
                            SizedBox(width: 8),
                            Text(
                              'Scan Barcode Cepat (Ad-Hoc)',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Pindai langsung untuk cek detail produk & lokasi rak',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Ringkasan KPI Live dari Isar (Produk, Faktur Packing, PR Aktif)
                Row(
                  children: [
                    _TaskStatCard(
                      badge: 'SKU AKTIF',
                      badgeBg: const Color(0xFFDFF5EC),
                      badgeFg: const Color(0xFF0D7A5F),
                      count: '${controller.totalActiveProducts.value}',
                      caption: 'Produk aktif',
                    ),
                    const SizedBox(width: 10),
                    _TaskStatCard(
                      badge: 'PACKING',
                      badgeBg: const Color(0xFFFEF3C7),
                      badgeFg: const Color(0xFFB45309),
                      count: '${controller.pendingPackingInvoicesCount.value}',
                      caption: 'Faktur tunggu',
                    ),
                    const SizedBox(width: 10),
                    _TaskStatCard(
                      badge: 'PR AKTIF',
                      badgeBg: const Color(0xFFDBEAFE),
                      badgeFg: const Color(0xFF1D4ED8),
                      count: '${controller.activePrCount.value}',
                      caption: 'Belum GRN',
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // UI Container Peringatan Stok Rendah (live `ProductLocal` + `InventoryLocal`)
                WmsCard(
                  color: theme.isDarkMode
                      ? const Color(0xFF2A1818)
                      : const Color(0xFFFDF2F2),
                  borderColor: theme.isDarkMode
                      ? const Color(0xFF5C2B2B)
                      : const Color(0xFFF3CECE),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.warning_amber_rounded,
                                  color: Color(0xFFD93025), size: 19),
                              const SizedBox(width: 6),
                              Text(
                                'Peringatan Stok Rendah',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: theme.isDarkMode
                                      ? const Color(0xFFFCA5A5)
                                      : const Color(0xFF7A1D1D),
                                ),
                              ),
                            ],
                          ),
                          WmsStatusPill(
                            label: lowCount == 0
                                ? 'Semua Stok Aman'
                                : '$lowCount Item Butuh Re-Stock',
                            bg: lowCount == 0
                                ? const Color(0xFFDFF5EC)
                                : const Color(0xFFF9DADA),
                            fg: lowCount == 0
                                ? const Color(0xFF0D7A5F)
                                : const Color(0xFFB3261E),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      if (controller.lowStockItems.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Text(
                            'Tidak ada produk yang berada di bawah stok minimum.',
                            style: TextStyle(
                              fontSize: 12,
                              color: theme.secondaryTextColor,
                            ),
                          ),
                        )
                      else
                        // Setiap kartu peringatan bisa diklik langsung ke DetailProdukView
                        ...List.generate(controller.lowStockItems.length, (i) {
                          final item = controller.lowStockItems[i];
                          return Column(
                            children: [
                              if (i > 0)
                                Divider(
                                  height: 14,
                                  color: theme.isDarkMode
                                      ? const Color(0xFF472525)
                                      : const Color(0xFFF2DADA),
                                ),
                              InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: () =>
                                    controller.openLowStockProductDetail(item),
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.name,
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w700,
                                                color: theme.textColor,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              'SKU: ${item.sku} • Lokasi: ${item.location}',
                                              style: TextStyle(
                                                fontSize: 11,
                                                color: theme.secondaryTextColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      WmsStatusPill(
                                        label: item.statusLabel,
                                        bg: item.isOutOfStock
                                            ? const Color(0xFFFBE0E0)
                                            : const Color(0xFFFDEBD6),
                                        fg: item.isOutOfStock
                                            ? const Color(0xFFC5221F)
                                            : const Color(0xFFD96B08),
                                      ),
                                      const SizedBox(width: 4),
                                      Icon(
                                        Icons.chevron_right_rounded,
                                        size: 18,
                                        color: theme.secondaryTextColor,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // UI Header Section Sistem Manajemen Gudang (WMS) + Pill Semua Tugas
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Sistem Manajemen Gudang (WMS)',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        color: theme.textColor,
                      ),
                    ),
                    InkWell(
                      // Menuju halaman Tugas WMS (Isar: WmsTask | Supabase: warehouse_tasks)
                      onTap: controller.goToTugasWms,
                      borderRadius: BorderRadius.circular(20),
                      child: const WmsStatusPill(
                        label: 'Semua Tugas',
                        bg: Color(0xFF0E8A68),
                        fg: Colors.white,
                        icon: Icons.chevron_right_rounded,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // UI 3 Container Kartu Status Tugas (tersinkron dengan TugasWmsController)
                Row(
                  children: [
                    _TaskStatCard(
                      badge: 'MENUNGGU',
                      badgeBg: const Color(0xFFFEF3C7),
                      badgeFg: const Color(0xFFB45309),
                      count: '${taskCtrl.waitingCount}',
                      caption: 'Tugas baru',
                    ),
                    const SizedBox(width: 10),
                    _TaskStatCard(
                      badge: 'DIPROSES',
                      badgeBg: const Color(0xFFDBEAFE),
                      badgeFg: const Color(0xFF1D4ED8),
                      count: '${taskCtrl.inProgressCount}',
                      caption: 'Dalam pengerjaan',
                    ),
                    const SizedBox(width: 10),
                    _TaskStatCard(
                      badge: 'SELESAI',
                      badgeBg: const Color(0xFFE5E7EB),
                      badgeFg: const Color(0xFF4B5563),
                      count: '${taskCtrl.completedCount}',
                      caption: 'Tuntas hari ini',
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // UI Card Tugas Aktif (Isar/Supabase `wms_tasks`)
                if (task == null)
                  WmsCard(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Center(
                        child: Text(
                          'Belum ada tugas WMS aktif saat ini.',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: theme.secondaryTextColor,
                          ),
                        ),
                      ),
                    ),
                  )
                else
                  WmsCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                'Tugas ${task.type}: ${task.code}',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: theme.textColor,
                                ),
                              ),
                            ),
                            WmsStatusPill(
                              label: task.status,
                              bg: task.isCompleted
                                  ? const Color(0xFFDFF5EC)
                                  : task.isCancelled
                                      ? const Color(0xFFFBE0E0)
                                      : const Color(0xFFFEF3C7),
                              fg: task.isCompleted
                                  ? const Color(0xFF0D7A5F)
                                  : task.isCancelled
                                      ? const Color(0xFFC5221F)
                                      : const Color(0xFFB45309),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          children: [
                            _MiniChip(label: '⇄ ${task.docTypeLabel}'),
                            _MiniChip(label: task.priority),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                routeLabel,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: theme.textColor,
                                ),
                              ),
                            ),
                            Text(
                              qtySummary,
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.secondaryTextColor,
                              ),
                            ),
                          ],
                        ),
                        Divider(height: 18, color: theme.borderColor),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Petugas: ${task.assignedTo}',
                              style: TextStyle(
                                fontSize: 12,
                                color: theme.secondaryTextColor,
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () =>
                                  controller.openSpotlightTaskDetail(task),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0E8A68),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 8),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: const Text(
                                'Mulai Hitung / Lihat',
                                style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        ),
        // UI Bottom Navigation Bar (Parent Tab index 0 = Beranda)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 0),
      );
    });
  }
}

/// UI Container Kartu Menu Cepat Beranda
class _QuickMenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickMenuCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: WmsCard(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
          child: Column(
            children: [
              Icon(
                icon,
                size: 28,
                color: theme.isDarkMode
                    ? const Color(0xFF6EE7B7)
                    : const Color(0xFF0E5A47),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: theme.textColor,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 10,
                  height: 1.25,
                  color: theme.secondaryTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// UI Container Kartu Statistik Status Tugas WMS
class _TaskStatCard extends StatelessWidget {
  final String badge;
  final Color badgeBg;
  final Color badgeFg;
  final String count;
  final String caption;

  const _TaskStatCard({
    required this.badge,
    required this.badgeBg,
    required this.badgeFg,
    required this.count,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Expanded(
      child: WmsCard(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(
          children: [
            WmsStatusPill(label: badge, bg: badgeBg, fg: badgeFg),
            const SizedBox(height: 6),
            Text(
              count,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: theme.textColor,
              ),
            ),
            Text(
              caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 10.5, color: theme.secondaryTextColor),
            ),
          ],
        ),
      ),
    );
  }
}

/// UI Chip Label Jenis/Prioritas Tugas
class _MiniChip extends StatelessWidget {
  final String label;
  const _MiniChip({required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.borderColor),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: theme.secondaryTextColor,
        ),
      ),
    );
  }
}
