import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/wms_ui.dart';
import '../../theme/theme_service.dart';
import '../controllers/notifikasi_controller.dart';

/// ============================================================================
/// NOTIFIKASI VIEW - Pusat Notifikasi Gudang (StockMaster WMS)
/// ============================================================================
/// Menampilkan seluruh pemberitahuan operasional (Faktur Packing, PR -> PO/GRN,
/// Peringatan Stok Menipis, Tugas Transfer WMS, Surat Jalan, Stok Opname).
/// - Item yang belum terbaca menampilkan titik bulatan hijau (`• Baru`)
///   sehingga mendorong petugas untuk mengklik & menindaklanjuti task.
/// - Mengklik kartu -> menghilangkan titik belum terbaca secara real-time &
///   menampilkan Pop-Up Modal Blur berisi detail dan tombol aksi langsung.
/// ============================================================================
class NotifikasiView extends GetView<NotifikasiController> {
  const NotifikasiView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final list = controller.filteredNotifications;
      final unread = controller.unreadCount;
      final activeFilter = controller.activeFilter.value;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Notifikasi + Tombol "Tandai Dibaca"
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Notifikasi',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: theme.textColor,
            ),
          ),
          actions: [
            TextButton(
              onPressed: unread > 0 ? controller.markAllAsRead : null,
              child: Text(
                'Tandai Dibaca',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: unread > 0
                      ? (theme.isDarkMode
                          ? const Color(0xFF6EE7B7)
                          : const Color(0xFF0E7C61))
                      : theme.secondaryTextColor.withValues(alpha: 0.5),
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            // UI Filter Chips: Semua | Belum Dibaca (N) | Peringatan / Alert | Logistik | Tugas WMS
            Container(
              width: double.infinity,
              color: theme.headerColor,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: NotifikasiController.filterTabs.map((tab) {
                    final selected = activeFilter == tab;
                    final label = tab == 'Belum Dibaca'
                        ? 'Belum Dibaca ($unread)'
                        : tab;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(20),
                        onTap: () => controller.activeFilter.value = tab,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 7),
                          decoration: BoxDecoration(
                            color: selected
                                ? const Color(0xFF0E5C49)
                                : theme.cardColor,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: selected
                                  ? const Color(0xFF0E5C49)
                                  : theme.borderColor,
                            ),
                          ),
                          child: Text(
                            label,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  selected ? FontWeight.w700 : FontWeight.w500,
                              color: selected
                                  ? Colors.white
                                  : theme.textColor,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // UI Daftar Kartu Notifikasi + Pull-to-Refresh (Isar + Supabase Realtime `notifications`)
            Expanded(
              child: RefreshIndicator(
                color: const Color(0xFF0E7C61),
                onRefresh: controller.refreshNotifications,
                child: list.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: 280,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.notifications_off_outlined,
                                        size: 40,
                                        color: theme.secondaryTextColor),
                                    const SizedBox(height: 10),
                                    Text(
                                      activeFilter == 'Belum Dibaca'
                                          ? 'Semua notifikasi sudah Anda baca & tinjau!'
                                          : 'Belum ada notifikasi pada kategori ini.',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 13,
                                          color: theme.secondaryTextColor),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                      itemCount: list.length,
                      itemBuilder: (_, i) {
                        final item = list[i];
                        final (icon, iconBg, iconFg) =
                            NotifikasiController.styleForType(item.type);
                        final isUnread = !item.isRead;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          // UI Card Item Notifikasi (Alert merah lembut / Normal putih)
                          child: InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () => controller.openNotificationPopup(item),
                            child: WmsCard(
                              padding: const EdgeInsets.all(14),
                              color: item.isAlert
                                  ? (theme.isDarkMode
                                      ? const Color(0xFF2A1818)
                                      : const Color(0xFFFDF2F2))
                                  : theme.cardColor,
                              borderColor: item.isAlert
                                  ? const Color(0xFFF3CECE)
                                  : (isUnread
                                      ? const Color(0xFF0E7C61)
                                          .withValues(alpha: 0.35)
                                      : theme.borderColor),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // UI Ikon Kategori Notifikasi
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: iconBg,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(icon, color: iconFg, size: 20),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.title,
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: isUnread
                                                ? FontWeight.w800
                                                : FontWeight.w700,
                                            color: theme.textColor,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item.message,
                                          style: TextStyle(
                                            fontSize: 12,
                                            height: 1.35,
                                            color: theme.secondaryTextColor,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                '${item.timeAgo}  •  ${item.sourceModule}',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  color:
                                                      theme.secondaryTextColor,
                                                ),
                                              ),
                                            ),
                                            // UI Indikator Titik Bulatan Belum Dibaca (hilang saat dibuka)
                                            if (isUnread)
                                              Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  CircleAvatar(
                                                    radius: 3.5,
                                                    backgroundColor: item.isAlert
                                                        ? const Color(0xFFC5221F)
                                                        : const Color(0xFF0E8A68),
                                                  ),
                                                  const SizedBox(width: 5),
                                                  Text(
                                                    item.isAlert
                                                        ? 'Urgent'
                                                        : 'Baru',
                                                    style: TextStyle(
                                                      fontSize: 11.5,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      color: item.isAlert
                                                          ? const Color(
                                                              0xFFC5221F)
                                                          : const Color(
                                                              0xFF0E8A68),
                                                    ),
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
                          ),
                        );
                      },
                    ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
