import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/custom_nav.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/gudang_controller.dart';

/// ============================================================================
/// GUDANG VIEW (KELOLA GUDANG) - Mode Lihat Saja / Read-Only Role Gudang
/// ============================================================================
/// Disesuaikan untuk batas RBAC demo laporan magang:
/// - Tanpa tombol Tambah, Edit, Hapus, Switch Aktif, maupun Tong Sampah Gudang
///   (karena pengelolaan master gudang merupakan wewenang Admin).
/// - Petugas Gudang dapat mencari, memfilter (Semua/Aktif/Nonaktif), dan
///   memantau alamat serta kapasitas rak & SKU tiap gudang.
/// ============================================================================
class GudangView extends GetView<GudangController> {
  const GudangView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final list = controller.filteredWarehouses;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Daftar Gudang (Read-Only)
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Kelola Gudang',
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
                debugPrint('[GudangView][BUTTON] Refresh AppBar ditekan');
                await controller.refreshWarehouses();
                Get.snackbar(
                  'Diperbarui',
                  'Data gudang disegarkan.',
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
            // UI Kolom Pencarian Gudang
            WmsSearchBox(
              hint: 'Cari nama atau kode gudang...',
              onChanged: (v) => controller.searchQuery.value = v,
            ),
            const SizedBox(height: 10),

            // UI Baris Filter Status (Semua, Aktif, Nonaktif)
            Row(
              children: ['Semua', 'Aktif', 'Nonaktif'].map((f) {
                final active = controller.statusFilter.value == f;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InkWell(
                    onTap: () {
                      debugPrint('[GudangView][BUTTON] Filter status -> $f');
                      controller.statusFilter.value = f;
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 34,
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color:
                            active ? const Color(0xFF0E5C49) : theme.cardColor,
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
            const SizedBox(height: 12),

            // UI Banner Info Hak Akses (Read-Only Role Gudang)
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
                  const Icon(Icons.visibility_outlined,
                      size: 18, color: Color(0xFF0E7C61)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Mode Lihat Saja (Read-Only). Penambahan, perubahan & penghapusan master gudang dikelola oleh Admin.',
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

            // UI Daftar Container Kartu Gudang (Read-Only)
            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 40),
                child: Center(
                  child: Text(
                    'Gudang tidak ditemukan.',
                    style: TextStyle(color: theme.secondaryTextColor),
                  ),
                ),
              )
            else
              ...list.map((item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _GudangCard(item: item),
                  )),
          ],
        ),
        // UI Bottom Navigation Bar (Parent Tab index 2 = Persediaan)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 2),
      );
    });
  }
}

/// UI Container Kartu Data Gudang (Read-Only)
class _GudangCard extends StatelessWidget {
  final GudangItem item;
  const _GudangCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final isPusat = item.branchLocation == 'Kantor Pusat';

    final iconBg = !item.isActive
        ? const Color(0xFFEDEFF2)
        : (isPusat ? const Color(0xFFE6F4EE) : const Color(0xFFFEF3C7));
    final iconColor = !item.isActive
        ? Colors.grey.shade600
        : (isPusat ? const Color(0xFF0E7C61) : const Color(0xFFD97706));

    return WmsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // UI Ikon Gudang / Cabang
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isPusat
                      ? Icons.warehouse_outlined
                      : Icons.storefront_outlined,
                  color: iconColor,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),

              // UI Nama, Kode & Lokasi Cabang Gudang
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
                      '${item.code}  •  ${item.branchLocation}',
                      style: TextStyle(
                        fontSize: 12,
                        color: theme.secondaryTextColor,
                      ),
                    ),
                  ],
                ),
              ),

              // UI Badge Status Aktif / Nonaktif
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

          // UI Baris Alamat Lengkap Gudang
          Row(
            children: [
              Icon(Icons.location_on_outlined,
                  size: 14, color: theme.secondaryTextColor),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  item.address,
                  style: TextStyle(
                      fontSize: 12, color: theme.secondaryTextColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // UI Baris Jumlah Rak, SKU & Indikator Kapasitas (%)
          Row(
            children: [
              Icon(Icons.inventory_2_outlined,
                  size: 14, color: theme.secondaryTextColor),
              const SizedBox(width: 5),
              Text(
                '${item.rackCount} Rak  •  ${item.skuCount} SKU',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: theme.textColor,
                ),
              ),
              const Spacer(),
              if (item.skuCount > 0)
                SizedBox(
                  width: 112,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Kapasitas: ${item.capacityPercent}%',
                        style: TextStyle(
                          fontSize: 10.5,
                          color: theme.secondaryTextColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: item.capacityRatio,
                          minHeight: 4,
                          backgroundColor: theme.borderColor,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFF0E7C61)),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
