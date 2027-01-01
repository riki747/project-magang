import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/wms_ui.dart';
import '../../theme/theme_service.dart';
import '../controllers/profil_controller.dart';

/// ============================================================================
/// SINKRONISASI DATA OFFLINE VIEW - Sub-Modul Profil (StockMaster WMS)
/// ============================================================================
/// Dibuka dari menu `Sinkronisasi Offline` di halaman Profil Saya.
/// Selaras dengan tema Emerald Green StockMaster WMS:
/// - Switch mode Koneksi Online (Supabase) <-> Mode Offline (Isar Lokal)
/// - Info jumlah antrean transaksi lokal yang tertunda + tombol `Sinkronkan`
/// - Panel `ANTREAN MUTASI LOKAL (PENDING)` menampilkan status semua tersinkron
///   atau daftar transaksi offline yang menunggu dikirim.
///
/// Rencana Integrasi Database (Isar Offline + Supabase Online):
/// - Membaca queue `SyncQueue` dari Flutter Isar (`isar.syncQueues.where()`)
/// - Mengirim batch ke Supabase saat switch Online aktif atau klik Sinkronkan.
/// ============================================================================
class SinkronisasiView extends GetView<ProfilController> {
  const SinkronisasiView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final online = controller.isOnlineSync.value;
      final pending = controller.pendingQueueCount.value;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Sinkronisasi Data Offline
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Sinkronisasi Data Offline',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          children: [
            // UI Card Status Koneksi Online/Offline & Tombol Sinkronkan
            WmsCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: online
                              ? const Color(0xFFE6F4EE)
                              : const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          online
                              ? Icons.wifi_rounded
                              : Icons.wifi_off_rounded,
                          color: online
                              ? const Color(0xFF0E8A68)
                              : const Color(0xFFD97706),
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              online ? 'Koneksi Online' : 'Mode Offline (Isar)',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Terakhir sinkron: ${controller.lastSyncTime.value}',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch.adaptive(
                        value: online,
                        activeTrackColor: const Color(0xFF0E8A68),
                        onChanged: controller.toggleOnlineSyncMode,
                      ),
                    ],
                  ),
                  Divider(height: 24, color: theme.borderColor),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Antrean Belum Terkirim',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '$pending Transaksi Lokal',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // UI Tombol Sinkronkan (Tema Emerald, bukan biru)
                      ElevatedButton.icon(
                        onPressed: controller.syncLocalQueueNow,
                        icon: const Icon(Icons.sync_rounded, size: 17),
                        label: const Text(
                          'Sinkronkan',
                          style: TextStyle(
                              fontSize: 12.5, fontWeight: FontWeight.w700),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0E5C49),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 11),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(11)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // UI Header Section Antrean Mutasi Lokal (Pending)
            Text(
              'ANTREAN MUTASI LOKAL (PENDING)',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: theme.secondaryTextColor,
                letterSpacing: 0.4,
              ),
            ),
            const SizedBox(height: 10),

            // UI Card Status Semua Data Telah Tersinkron / Daftar Antrean Offline
            WmsCard(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
              child: pending == 0
                  ? Column(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE6F4EE),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.cloud_done_rounded,
                            size: 30,
                            color: Color(0xFF0E8A68),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Semua Data Telah Tersinkron',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tidak ada transaksi lokal yang tertunda di memori HP.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.secondaryTextColor,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        const Icon(Icons.cloud_upload_outlined,
                            size: 36, color: Color(0xFFD97706)),
                        const SizedBox(height: 8),
                        Text(
                          '$pending Mutasi Menunggu Koneksi Online',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Aktifkan koneksi online lalu ketuk "Sinkronkan" untuk mengirim data Isar ke Supabase.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.secondaryTextColor,
                          ),
                        ),
                        if (controller.lastSyncError.value.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFDECEC),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Info: ${controller.lastSyncError.value}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFFB3261E),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      );
    });
  }
}
