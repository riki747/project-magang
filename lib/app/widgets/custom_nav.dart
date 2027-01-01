import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/theme/theme_service.dart';
import '../routes/app_pages.dart';

/// ============================================================================
/// CUSTOM BOTTOM NAVIGATION BAR (Parent Tabs Modul Gudang - StockMaster WMS)
/// ============================================================================
/// Setiap icon navigasi mengarah ke halaman Parent Module masing-masing:
///   0 -> [Routes.HOME]       (Beranda / Dashboard Gudang)
///   1 -> [Routes.AKTIVITAS]  (Aktivitas Gudang: Siklus Penjualan & Pembelian)
///   2 -> [Routes.PERSEDIAAN] (Persediaan: Stok, Rak, Kategori, Pemasok, Gudang)
///   3 -> [Routes.PROFIL]     (Profil Saya: Akun, Keamanan, Scanner & Sinkronisasi)
/// ============================================================================
class CustomNavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final String route;

  const CustomNavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.route,
  });
}

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int>? onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    this.onTap,
  });

  // UI Daftar 4 Parent Tab Khusus Petugas Gudang
  static const List<CustomNavItem> warehouseItems = [
    CustomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home_rounded,
      label: 'Beranda',
      route: Routes.HOME,
    ),
    CustomNavItem(
      icon: Icons.assignment_outlined,
      activeIcon: Icons.assignment_rounded,
      label: 'Aktivitas',
      route: Routes.AKTIVITAS,
    ),
    CustomNavItem(
      icon: Icons.inventory_2_outlined,
      activeIcon: Icons.inventory_2_rounded,
      label: 'Persediaan',
      route: Routes.PERSEDIAAN,
    ),
    CustomNavItem(
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      label: 'Profil',
      route: Routes.PROFIL,
    ),
  ];

  // Navigasi ke parent route masing-masing tab saat icon diklik
  void _navigateToParent(int index) {
    if (index == currentIndex || index >= warehouseItems.length) return;
    Get.offAllNamed(warehouseItems[index].route);
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final primary = theme.primaryColor;
      final inactive = theme.secondaryTextColor;

      // UI Container Bottom Navigation Bar
      return Container(
        decoration: BoxDecoration(
          color: theme.cardColor,
          border: Border(top: BorderSide(color: theme.borderColor)),
          boxShadow: [
            BoxShadow(
              color: Colors.black
                  .withValues(alpha: theme.isDarkMode ? 0.25 : 0.04),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 68,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: Row(
                  children: List.generate(warehouseItems.length, (i) {
                    final item = warehouseItems[i];
                    final selected = i == currentIndex;

                    // UI Item Navigasi (Highlight kapsul lembut saat aktif)
                    return Expanded(
                      child: InkWell(
                        onTap: () => onTap != null
                            ? onTap!(i)
                            : _navigateToParent(i),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 160),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 4),
                              decoration: BoxDecoration(
                                color: selected
                                    ? primary.withValues(alpha: 0.14)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                selected ? item.activeIcon : item.icon,
                                size: 22,
                                color: selected ? primary : inactive,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              item.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: selected ? primary : inactive,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
