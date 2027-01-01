import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/notifikasi/controllers/notifikasi_controller.dart';
import '../modules/theme/theme_service.dart';
import '../routes/app_pages.dart';

/// ============================================================================
/// WMS UI HELPERS - Komponen UI Ringkas & Konsisten (StockMaster WMS)
/// ============================================================================
/// Kumpulan widget reusable agar kode tampilan di Home, Aktivitas, Persediaan,
/// dan Profil tetap hemat baris dan seragam.
/// ============================================================================

/// UI Header Section dengan garis vertikal aksen di sebelah kiri
class WmsSectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Color accentColor;
  final Widget? trailing;

  const WmsSectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.accentColor = ThemeService.defaultPrimary,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 3.5,
              height: 16,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: theme.textColor,
                  letterSpacing: 0.2,
                ),
              ),
            ),
            ?trailing,
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 3),
          Text(
            subtitle!,
            style: TextStyle(fontSize: 11.5, color: theme.secondaryTextColor),
          ),
        ],
      ],
    );
  }
}

/// UI Pill Status / Badge kecil (Menunggu, Selesai, Kritis, dll.)
class WmsStatusPill extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;
  final IconData? icon;

  const WmsStatusPill({
    super.key,
    required this.label,
    required this.bg,
    required this.fg,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3.5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
          if (icon != null) ...[
            const SizedBox(width: 4),
            Icon(icon, size: 12, color: fg),
          ],
        ],
      ),
    );
  }
}

/// UI Kolom Pencarian standar gudang
class WmsSearchBox extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onChanged;

  const WmsSearchBox({super.key, required this.hint, this.onChanged});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.borderColor),
      ),
      child: TextField(
        onChanged: onChanged,
        style: TextStyle(fontSize: 13, color: theme.textColor),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(fontSize: 12.5, color: theme.secondaryTextColor),
          prefixIcon: Icon(Icons.search_rounded,
              size: 19, color: theme.secondaryTextColor),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 11),
        ),
      ),
    );
  }
}

/// UI Container Kartu standar dengan border lembut
class WmsCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Color? borderColor;

  const WmsCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.color,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? theme.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor ?? theme.borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: theme.isDarkMode ? 0.16 : 0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// UI Tombol Lonceng Notifikasi Terpadu (Sinkron di Beranda, Aktivitas, Persediaan)
/// Menampilkan badge bulatan / angka selama `unreadCount > 0`.
/// Begitu notifikasi dibuka atau `Tandai Dibaca`, badge otomatis hilang.
class WmsNotifBellButton extends StatelessWidget {
  final String initialFilter;
  final double iconSize;
  final bool showCount;

  const WmsNotifBellButton({
    super.key,
    this.initialFilter = 'Semua',
    this.iconSize = 25,
    this.showCount = true,
  });

  @override
  Widget build(BuildContext context) {
    final notifCtrl = NotifikasiController.to;
    return Obx(() {
      final theme = ThemeService.to;
      final unread = notifCtrl.unreadCount;

      return Stack(
        clipBehavior: Clip.none,
        children: [
          IconButton(
            tooltip: 'Notifikasi Gudang',
            icon: Icon(Icons.notifications_none_rounded,
                size: iconSize, color: theme.textColor),
            onPressed: () {
              notifCtrl.activeFilter.value = initialFilter;
              Get.toNamed(Routes.NOTIFIKASI);
            },
          ),
          if (unread > 0)
            Positioned(
              right: showCount ? 6 : 11,
              top: showCount ? 6 : 11,
              child: showCount
                  ? Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 1),
                      decoration: const BoxDecoration(
                        color: Color(0xFF0E8A68),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '$unread',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  : const CircleAvatar(
                      radius: 4,
                      backgroundColor: Color(0xFF0E8A68),
                    ),
            ),
        ],
      );
    });
  }
}
