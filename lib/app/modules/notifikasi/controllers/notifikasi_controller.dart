import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/repositories/notification_repository.dart';
import '../../../data/sync/sync_engine.dart';
import '../../../routes/app_pages.dart';
import '../../persediaan/stok_produk/controllers/stok_produk_controller.dart';
import '../../theme/theme_service.dart';

/// ============================================================================
/// MODEL DATA NOTIFIKASI GUDANG (Isar Collection & Supabase Realtime DTO)
/// ============================================================================
enum NotifType {
  packing, // Faktur baru siap dipacking -> Aktivitas (Siklus Penjualan)
  purchaseGrn, // PR disetujui menjadi PO -> Aktivitas (Siklus Pembelian)
  lowStockAlert, // Peringatan stok menipis -> Stok Produk / Buat PR
  transferTask, // Tugas mutasi/transfer rak -> Tugas WMS
  deliveryPod, // Surat jalan dikirim -> Aktivitas (Surat Jalan / POD)
  opnameResult, // Sesi stok opname selesai -> Stok Opname
}

class AppNotification {
  final String id;
  final String title;
  final String message;
  final String timeAgo;
  final String sourceModule;
  final String category; // 'Logistik' | 'Alert' | 'Tugas WMS'
  final String refCode;
  final String actionLabel;
  final String actionHint;
  final NotifType type;
  final bool isAlert;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeAgo,
    required this.sourceModule,
    required this.category,
    required this.refCode,
    required this.actionLabel,
    required this.actionHint,
    required this.type,
    this.isAlert = false,
    this.isRead = false,
  });
}

/// ============================================================================
/// NOTIFIKASI CONTROLLER - Layanan Notifikasi Global (StockMaster WMS)
/// ============================================================================
/// Dipasang secara permanen via [NotifikasiController.to] agar indikator titik
/// bulatan / badge belum terbaca pada ikon lonceng di Beranda, Aktivitas, dan
/// Persediaan selalu tersinkronisasi secara real-time.
///
/// Perilaku UX:
/// - Item belum terbaca menampilkan titik bulatan `• Baru` (atau `• Urgent`)
///   yang memicu pengguna mengklik untuk melihat detail & mengerjakan tugas.
/// - Saat item diklik -> titik bulatan langsung hilang (`isRead = true`), badge
///   lonceng berkurang, lalu muncul modal blur [Get.dialog] sesuai isi
///   notifikasi beserta tombol CTA langsung menuju halaman tugasnya.
///
/// Rencana Integrasi Database (Offline-First):
/// - Offline (Flutter Isar) : `AppNotificationItem` (simpan `isRead` lokal agar
///   titik belum terbaca tetap akurat meski sedang offline).
/// - Online (Supabase)      : Tabel `notifications` + Supabase Realtime Stream
///   (`supabase.from('notifications').stream(...)`) untuk push faktur baru, PR
///   disetujui, alert stok menipis, & penugasan WMS.
/// ============================================================================
class NotifikasiController extends GetxController {
  /// Akses singleton aman: otomatis mendaftarkan controller permanen jika belum ada.
  static NotifikasiController get to => Get.isRegistered<NotifikasiController>()
      ? Get.find<NotifikasiController>()
      : Get.put(NotifikasiController(), permanent: true);

  // Filter chip aktif: 'Semua' | 'Belum Dibaca' | 'Peringatan / Alert' | 'Logistik' | 'Tugas WMS'
  final activeFilter = 'Semua'.obs;

  static const filterTabs = [
    'Semua',
    'Belum Dibaca',
    'Peringatan / Alert',
    'Logistik',
    'Tugas WMS',
  ];

  // Daftar notifikasi gudang (TODO Isar + Supabase Realtime: query & stream `notifications`)
  final notifications = <AppNotification>[
    AppNotification(
      id: 'NTF-001',
      title: 'Faktur Baru: INV2610-0005',
      message:
          'Pesanan baru siap dipacking: 4 Unit Speaker Bluetooth Mini. Segera lakukan pengepakan di antrean.',
      timeAgo: '10 mnt yang lalu',
      sourceModule: 'Siklus Penjualan',
      category: 'Logistik',
      refCode: 'INV2610-0005',
      actionLabel: 'Mulai Packing Sekarang',
      actionHint:
          'Buka antrean Siklus Penjualan dan siapkan Koli pengepakan untuk faktur ini.',
      type: NotifType.packing,
      isRead: false,
    ),
    AppNotification(
      id: 'NTF-002',
      title: 'PR #PR2610-0001 Disetujui menjadi PO',
      message:
          'Permintaan Pembelian disetujui (PO: PUR2610-0001) untuk Adaptor Charger 65W. Siap diproses GRN.',
      timeAgo: '30 mnt yang lalu',
      sourceModule: 'Siklus Pembelian',
      category: 'Logistik',
      refCode: 'PUR2610-0001',
      actionLabel: 'Proses Penerimaan (GRN)',
      actionHint:
          'Catat fisik kedatangan barang pada Siklus Pembelian agar stok gudang bertambah.',
      type: NotifType.purchaseGrn,
      isRead: false,
    ),
    AppNotification(
      id: 'NTF-003',
      title: 'Peringatan: Stok Mouse Wireless Menipis!',
      message:
          'Sisa stok di Gudang Utama tinggal 4 Pcs (Batas minimum: 15 Pcs). Harap segera ajukan PR baru.',
      timeAgo: '1 jam yang lalu',
      sourceModule: 'Stok & Inventori',
      category: 'Peringatan / Alert',
      refCode: 'ELK-MSE-03',
      actionLabel: 'Cek Stok & Ajukan Restok',
      actionHint:
          'Periksa jumlah stok terkini di Katalog Produk atau buat Permintaan Pembelian.',
      type: NotifType.lowStockAlert,
      isAlert: true,
      isRead: false,
    ),
    AppNotification(
      id: 'NTF-004',
      title: 'Tugas Transfer Baru: TRF-261019-001',
      message:
          'Tugas pemindahan 24 Unit Keyboard Mekanikal dari Rak A-01 ke Rak D-01 ditugaskan kepada Rhiki Sulistiyo.',
      timeAgo: '2 jam yang lalu',
      sourceModule: 'Tugas WMS',
      category: 'Tugas WMS',
      refCode: 'TRF-261019-001',
      actionLabel: 'Buka Tugas WMS',
      actionHint:
          'Pindai barcode barang dan pindahkan ke rak tujuan pada halaman Tugas WMS.',
      type: NotifType.transferTask,
      isRead: true,
    ),
    AppNotification(
      id: 'NTF-005',
      title: 'Surat Jalan Dikirim: SJ2610-0005',
      message:
          'Barang sedang dikirim via GoSend ke Toko Elektronik Sentosa. Menunggu konfirmasi POD.',
      timeAgo: '4 jam yang lalu',
      sourceModule: 'Siklus Penjualan',
      category: 'Logistik',
      refCode: 'SJ2610-0005',
      actionLabel: 'Pantau Surat Jalan',
      actionHint:
          'Pantau status pengantaran dan konfirmasi Proof of Delivery (POD).',
      type: NotifType.deliveryPod,
      isRead: true,
    ),
    AppNotification(
      id: 'NTF-006',
      title: 'Opname Selesai: OPN-6AD57FE438B97',
      message:
          'Sesi opname selesai: 1 Item surplus (Lampu LED 12W) berhasil disesuaikan di database.',
      timeAgo: 'Kemarin',
      sourceModule: 'Stok Opname',
      category: 'Tugas WMS',
      refCode: 'OPN-6AD57FE438B97',
      actionLabel: 'Lihat Riwayat Opname',
      actionHint:
          'Tinjau berita acara audit dan selisih surplus/susut pada menu Stok Opname.',
      type: NotifType.opnameResult,
      isRead: true,
    ),
  ].obs;

  @override
  void onInit() {
    super.onInit();
    loadFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadFromIsar());
    }
  }

  /// Memuat daftar notifikasi gudang dari Isar lokal (offline-first).
  Future<void> loadFromIsar() async {
    if (!NotificationRepository.hasLocalData) return;
    final rows = await NotificationRepository.loadNotifications();
    notifications.assignAll(rows);
    debugPrint(
      '[NotifikasiController] loadFromIsar -> total=${rows.length}, '
      'unread=$unreadCount',
    );
  }

  /// Jumlah notifikasi belum terbaca untuk badge titik/angka di ikon lonceng
  int get unreadCount => notifications.where((n) => !n.isRead).length;

  /// Daftar notifikasi sesuai filter chip yang dipilih
  List<AppNotification> get filteredNotifications {
    final filter = activeFilter.value;
    if (filter == 'Semua') return notifications;
    if (filter == 'Belum Dibaca') {
      return notifications.where((n) => !n.isRead).toList();
    }
    return notifications.where((n) => n.category == filter).toList();
  }

  /// Pull-to-refresh notifikasi dari Supabase lalu muat ulang Isar.
  Future<void> refreshNotifications() async {
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    } else {
      await Future.delayed(const Duration(milliseconds: 300));
    }
    await loadFromIsar();
    notifications.refresh();
  }

  /// Tandai semua notifikasi sudah dibaca di Isar & Supabase.
  Future<void> markAllAsRead() async {
    if (unreadCount == 0) return;
    for (final n in notifications) {
      n.isRead = true;
    }
    notifications.refresh();
    if (NotificationRepository.hasLocalData) {
      await NotificationRepository.markAllAsRead();
    }
    Get.snackbar(
      'Notifikasi Dibersihkan',
      'Semua notifikasi ditandai sudah dibaca.',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }

  /// Buka pop-up detail sesuai isi notifikasi sekaligus hilangkan titik belum terbaca
  void openNotificationPopup(AppNotification notif) {
    final wasUnread = !notif.isRead;
    if (wasUnread) {
      notif.isRead = true;
      notifications.refresh();
      if (NotificationRepository.hasLocalData) {
        NotificationRepository.markAsRead(notif.id);
      }
    }

    final (icon, iconBg, iconFg) = _styleForType(notif.type);

    Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Builder(
          builder: (dialogCtx) {
            final theme = ThemeService.to;
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: notif.isAlert
                        ? const Color(0xFFF3CECE)
                        : theme.borderColor,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // UI Header Pop-up Notifikasi
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: iconBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(icon, color: iconFg, size: 22),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: notif.isAlert
                                      ? const Color(0xFFFBE0E0)
                                      : const Color(0xFFDFF5EC),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  notif.isAlert
                                      ? 'Peringatan Segera • ${notif.refCode}'
                                      : '${notif.sourceModule} • ${notif.refCode}',
                                  style: TextStyle(
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w700,
                                    color: notif.isAlert
                                        ? const Color(0xFFC5221F)
                                        : const Color(0xFF0D7A5F),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                notif.title,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: theme.textColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => Navigator.of(dialogCtx).pop(),
                          icon: Icon(Icons.close_rounded,
                              color: theme.secondaryTextColor),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // UI Isi Pesan Notifikasi & Waktu
                    Text(
                      notif.message,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.4,
                        color: theme.textColor,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Diterima ${notif.timeAgo}',
                      style: TextStyle(
                          fontSize: 11, color: theme.secondaryTextColor),
                    ),
                    const SizedBox(height: 12),

                    // UI Kotak Panduan Aksi (mendorong user langsung kerjakan task)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: theme.backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: theme.borderColor),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.bolt_rounded,
                              size: 17,
                              color: notif.isAlert
                                  ? const Color(0xFFD97706)
                                  : const Color(0xFF0E7C61)),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              notif.actionHint,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // UI Tombol Tutup & Tombol CTA Kerjakan Task Sesuai Isi Notifikasi
                    Row(
                      children: [
                        OutlinedButton(
                          onPressed: () => Navigator.of(dialogCtx).pop(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: theme.textColor,
                            side: BorderSide(color: theme.borderColor),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11)),
                          ),
                          child: const Text('Tutup',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.of(dialogCtx).pop();
                              executeNotificationAction(notif);
                            },
                            icon: const Icon(Icons.arrow_forward_rounded,
                                size: 17),
                            label: Text(
                              notif.actionLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 12.5, fontWeight: FontWeight.w700),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: notif.isAlert
                                  ? const Color(0xFFC5221F)
                                  : const Color(0xFF0E5C49),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(11)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.35),
    );
  }

  /// Arahkan langsung ke halaman relevan sesuai tipe notifikasi & `refCode`.
  Future<void> executeNotificationAction(AppNotification notif) async {
    switch (notif.type) {
      case NotifType.packing:
      case NotifType.deliveryPod:
        Get.offAllNamed(Routes.AKTIVITAS, arguments: {'cycleTab': 0});
      case NotifType.purchaseGrn:
        Get.offAllNamed(Routes.AKTIVITAS, arguments: {'cycleTab': 1});
      case NotifType.lowStockAlert:
        final opened = await StokProdukController.openDetailSafely(
          sku: notif.refCode,
        );
        if (!opened) Get.toNamed(Routes.STOK_PRODUK);
      case NotifType.transferTask:
        Get.toNamed(Routes.TUGAS_WMS);
      case NotifType.opnameResult:
        Get.toNamed(Routes.STOK_OPNAME);
    }
  }

  static (IconData, Color, Color) styleForType(NotifType type) =>
      _styleForType(type);

  static (IconData, Color, Color) _styleForType(NotifType type) {
    switch (type) {
      case NotifType.packing:
        return (
          Icons.inventory_2_outlined,
          const Color(0xFFE6F4EE),
          const Color(0xFF0E7C61),
        );
      case NotifType.purchaseGrn:
        return (
          Icons.description_outlined,
          const Color(0xFFE6F4EE),
          const Color(0xFF0E7C61),
        );
      case NotifType.lowStockAlert:
        return (
          Icons.warning_amber_rounded,
          const Color(0xFFFBE0E0),
          const Color(0xFFC5221F),
        );
      case NotifType.transferTask:
        return (
          Icons.swap_horiz_rounded,
          const Color(0xFFE6F4EE),
          const Color(0xFF0E7C61),
        );
      case NotifType.deliveryPod:
        return (
          Icons.local_shipping_outlined,
          const Color(0xFFE6F4EE),
          const Color(0xFF0E7C61),
        );
      case NotifType.opnameResult:
        return (
          Icons.assignment_turned_in_outlined,
          const Color(0xFFE6F4EE),
          const Color(0xFF0E7C61),
        );
    }
  }
}
