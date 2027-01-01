import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../widgets/custom_nav.dart';
import '../../../widgets/fullscreen_image_viewer.dart';
import '../../../widgets/password_strength_panel.dart';
import '../../../widgets/wms_ui.dart';
import '../../theme/theme_service.dart';
import '../controllers/profil_controller.dart';

/// ============================================================================
/// PROFIL VIEW - Parent Tab 3 (StockMaster WMS)
/// ============================================================================
/// Halaman Profil Saya dibuat scrollable dan selaras tema Emerald Green WMS:
/// 1. Hero Banner Profil Petugas (Avatar inisial dinamis, email, role, gudang)
/// 2. Pengaturan Akun & Keamanan (Perbarui Profil & Ubah Kata Sandi dengan
///    indikator kekuatan & checklist 4 syarat)
/// 3. Info Akun (#GDG-2026-01, Bergabung, Login Terakhir)
/// 4. Menu Gudang & Aplikasi (Sinkronisasi Offline & Panduan/Tema)
/// 5. Tombol Keluar dari Akun -> [Routes.LOGIN]
/// ============================================================================
class ProfilView extends GetView<ProfilController> {
  const ProfilView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final pending = controller.pendingQueueCount.value;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Profil Saya + Ikon Notifikasi tersinkron global
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          title: Text(
            'Profil Saya',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 8),
              child: WmsNotifBellButton(iconSize: 26),
            ),
          ],
        ),
        // UI Scrollable Body Profil Saya
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            // UI Hero Banner Identitas Petugas Gudang
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF138162), Color(0xFF094A39)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF0E7C61).withValues(alpha: 0.24),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  // UI Avatar Petugas + Ikon Kamera/Edit untuk Ambil / Upload Foto Profil
                  Stack(
                    children: [
                      InkWell(
                        customBorder: const CircleBorder(),
                        onTap: controller.profilePhotoPath.value.isEmpty
                            ? _showProfilePhotoPickerDialog
                            : () => showFullscreenImageViewer(
                                  imagePath: controller.profilePhotoPath.value,
                                  title: 'Foto Profil',
                                ),
                        child: Container(
                          width: 66,
                          height: 66,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0xFF1B8A6B),
                            border: Border.all(color: Colors.white, width: 2.2),
                          ),
                          clipBehavior: Clip.antiAlias,
                          alignment: Alignment.center,
                          child: controller.profilePhotoPath.value.isNotEmpty
                              ? WmsImageDisplay(
                                  key: ValueKey(
                                    '${controller.profilePhotoPath.value}#${controller.profilePhotoVersion.value}',
                                  ),
                                  path: controller.profilePhotoPath.value,
                                  width: 66,
                                  height: 66,
                                  fit: BoxFit.cover,
                                  // Fallback ke inisial jika file lokal hilang atau URL gagal dimuat
                                  fallbackWidget: Text(
                                    controller.initials,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 21,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                )
                              : Text(
                                  controller.initials,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 21,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                        ),
                      ),
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: InkWell(
                          onTap: _showProfilePhotoPickerDialog,
                          customBorder: const CircleBorder(),
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(
                                  color: const Color(0xFF0E7C61), width: 1.5),
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              size: 13,
                              color: Color(0xFF0E7C61),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.officerName.value,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          controller.officerEmail.value,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.85),
                            fontSize: 12.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            _FrostedTag(controller.officerRole.value),
                            _FrostedTag(controller.warehouseName.value),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // UI Section Pengaturan Akun & Keamanan
            const WmsSectionTitle(
              title: 'Pengaturan Akun & Keamanan',
              subtitle: 'Kelola informasi pribadi dan proteksi akun Anda',
              accentColor: Color(0xFF0E5C49),
            ),
            const SizedBox(height: 12),

            // 0: UI Card Accordion Perbarui Profil (Nama Lengkap, Email & Simpan)
            _SecurityAccordionCard(
              index: 0,
              icon: Icons.person_outline_rounded,
              iconBg: const Color(0xFFE6F4EE),
              iconColor: const Color(0xFF0E7C61),
              title: 'Perbarui Profil',
              subtitle: 'Perbarui informasi profil akun Anda',
              expandedChild: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ProfileInputField(
                    label: 'Nama Lengkap',
                    controller: controller.nameC,
                    icon: Icons.badge_outlined,
                    hint: 'Masukkan nama lengkap',
                  ),
                  const SizedBox(height: 12),
                  _ProfileInputField(
                    label: 'Alamat Email',
                    controller: controller.emailC,
                    icon: Icons.mail_outline_rounded,
                    hint: 'Masukkan email akun',
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: controller.saveProfile,
                      icon: const Icon(Icons.check_rounded, size: 18),
                      label: const Text(
                        'Simpan',
                        style: TextStyle(
                            fontSize: 13.5, fontWeight: FontWeight.w700),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E5C49),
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
            ),

            // 1: UI Card Accordion Ubah Kata Sandi (+ Indikator Kekuatan & 4 Checklist)
            _SecurityAccordionCard(
              index: 1,
              icon: Icons.lock_outline_rounded,
              iconBg: const Color(0xFFFEF3C7),
              iconColor: const Color(0xFFD97706),
              title: 'Ubah Kata Sandi',
              subtitle: 'Perbarui kata sandi akun Anda',
              expandedChild: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(() => _ProfileInputField(
                        label: 'Kata Sandi Saat Ini',
                        controller: controller.currentPassC,
                        icon: Icons.vpn_key_outlined,
                        hint: 'Masukkan kata sandi lama',
                        obscureText: controller.hideCurrentPass.value,
                        onToggleObscure: () => controller.hideCurrentPass
                            .value = !controller.hideCurrentPass.value,
                      )),
                  const SizedBox(height: 12),
                  Obx(() => _ProfileInputField(
                        label: 'Kata Sandi Baru',
                        controller: controller.newPassC,
                        icon: Icons.lock_reset_rounded,
                        hint: 'Masukkan kata sandi baru',
                        obscureText: controller.hideNewPass.value,
                        onToggleObscure: () => controller.hideNewPass.value =
                            !controller.hideNewPass.value,
                      )),
                  const SizedBox(height: 8),
                  // UI Progress Bar Kekuatan Password (Sangat Lemah / Lemah / Cukup / Kuat)
                  WmsPasswordStrengthBar(state: controller.passwordState),
                  const SizedBox(height: 12),
                  Obx(() => _ProfileInputField(
                        label: 'Konfirmasi Kata Sandi Baru',
                        controller: controller.confirmPassC,
                        icon: Icons.lock_outline_rounded,
                        hint: 'Ulangi kata sandi baru',
                        obscureText: controller.hideConfirmPass.value,
                        onToggleObscure: () => controller.hideConfirmPass
                            .value = !controller.hideConfirmPass.value,
                      )),
                  const SizedBox(height: 10),
                  // UI Checklist 4 Syarat Kata Sandi (Min 8 char, Besar/Kecil, Angka, Simbol)
                  WmsPasswordRequirements(state: controller.passwordState),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: controller.updatePassword,
                      icon: const Icon(Icons.verified_user_outlined, size: 17),
                      label: const Text(
                        'Perbarui Kata Sandi',
                        style: TextStyle(
                            fontSize: 13.5, fontWeight: FontWeight.w700),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E5C49),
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
            ),

            const SizedBox(height: 6),

            // UI Card Info Akun (ID Pengguna, Bergabung, Login Terakhir)
            WmsCard(
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.info_outline_rounded,
                          size: 19, color: Color(0xFF0E7C61)),
                      const SizedBox(width: 8),
                      Text(
                        'Info Akun',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _InfoRow(
                    label: 'ID Pengguna',
                    value: controller.employeeCode.value,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    label: 'Gudang Default',
                    value: controller.warehouseName.value,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    label: 'Bergabung',
                    value: controller.joinedAtLabel.value,
                  ),
                  const SizedBox(height: 8),
                  _InfoRow(
                    label: 'Login Terakhir',
                    value: controller.lastLoginLabel.value,
                    valueColor: const Color(0xFF0E7C61),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // UI Section Menu Gudang & Aplikasi
            const WmsSectionTitle(
              title: 'Menu Gudang & Aplikasi',
              subtitle: 'Pengaturan perangkat operasional & sinkronisasi',
              accentColor: Color(0xFF0E5C49),
            ),
            const SizedBox(height: 12),

            // UI Container Grouped Menu Sinkronisasi Offline & Panduan/Tema
            WmsCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  _AppMenuTile(
                    icon: Icons.cloud_sync_outlined,
                    iconBg: const Color(0xFFE0F2FE),
                    iconColor: const Color(0xFF0284C7),
                    title: 'Sinkronisasi Offline',
                    subtitle: controller.isOnlineSync.value
                        ? (pending == 0
                            ? 'Online • Terakhir ${controller.lastSyncTime.value} • 0 antrean'
                            : 'Online • $pending antrean menunggu sync')
                        : 'Offline (Isar) • $pending transaksi lokal',
                    trailingBadge: WmsStatusPill(
                      label: pending == 0 ? 'Aman' : 'Tertunda',
                      bg: pending == 0
                          ? const Color(0xFF0E8A68)
                          : const Color(0xFFD97706),
                      fg: Colors.white,
                    ),
                    onTap: controller.openSyncPage,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: controller.isSyncingNow.value
                            ? null
                            : controller.syncLocalQueueNow,
                        icon: controller.isSyncingNow.value
                            ? const SizedBox(
                                width: 15,
                                height: 15,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xFF0E7C61),
                                ),
                              )
                            : const Icon(Icons.sync_rounded, size: 17),
                        label: Text(
                          controller.isSyncingNow.value
                              ? 'Menyinkronkan...'
                              : 'Sinkronkan Sekarang',
                          style: const TextStyle(
                              fontSize: 12.5, fontWeight: FontWeight.w700),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF0E5C49),
                          side: const BorderSide(color: Color(0xFF0E5C49)),
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                  ),
                  Divider(height: 1, color: theme.borderColor),
                  _AppMenuTile(
                    icon: Icons.help_outline_rounded,
                    iconBg: const Color(0xFFFEF3C7),
                    iconColor: const Color(0xFFD97706),
                    title: 'Panduan & Tampilan Aplikasi',
                    subtitle: 'Tema Gelap/Terang • Versi 1.0.0',
                    onTap: _showAboutAndThemeDialog,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // UI Tombol Keluar dari Akun (menuju halaman Login)
            InkWell(
              onTap: controller.logout,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: theme.isDarkMode
                      ? const Color(0xFF2A1818)
                      : const Color(0xFFFDF2F2),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: theme.isDarkMode
                        ? const Color(0xFF5C2B2B)
                        : const Color(0xFFF4CECE),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout_rounded,
                        size: 18, color: Color(0xFFC5221F)),
                    SizedBox(width: 8),
                    Text(
                      'Keluar dari Akun',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFFC5221F),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // UI Footer Versi Prototipe
            Text(
              'Prototipe WMS Mobile • v1.0.0',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11.5,
                color: theme.secondaryTextColor,
              ),
            ),
          ],
        ),
        // UI Bottom Navigation Bar (Parent Tab index 3 = Profil)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 3),
      );
    });
  }

  /// UI Modal Blur Pilih Sumber Foto Profil (Kamera / Galeri / Hapus)
  void _showProfilePhotoPickerDialog() {
    debugPrint('[ProfilView][BUTTON] Buka modal pilih foto profil');
    Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Builder(
          builder: (dialogCtx) {
            final theme = ThemeService.to;
            final hasPhoto = controller.profilePhotoPath.value.isNotEmpty;
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Foto Profil',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () => Navigator.of(dialogCtx).pop(),
                          icon: Icon(Icons.close_rounded,
                              color: theme.secondaryTextColor),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFE6F4EE),
                        child: Icon(Icons.camera_alt_outlined,
                            color: Color(0xFF0E7C61)),
                      ),
                      title: Text('Ambil Foto dari Kamera',
                          style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: theme.textColor)),
                      onTap: () {
                        Navigator.of(dialogCtx).pop();
                        controller.pickProfilePhoto(ImageSource.camera);
                      },
                    ),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const CircleAvatar(
                        backgroundColor: Color(0xFFE0F2FE),
                        child: Icon(Icons.photo_library_outlined,
                            color: Color(0xFF0284C7)),
                      ),
                      title: Text('Pilih dari Galeri',
                          style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: theme.textColor)),
                      onTap: () {
                        Navigator.of(dialogCtx).pop();
                        controller.pickProfilePhoto(ImageSource.gallery);
                      },
                    ),
                    if (hasPhoto)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const CircleAvatar(
                          backgroundColor: Color(0xFFFDECEC),
                          child: Icon(Icons.delete_outline_rounded,
                              color: Color(0xFFC5221F)),
                        ),
                        title: const Text('Hapus Foto Profil',
                            style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFC5221F))),
                        onTap: () {
                          Navigator.of(dialogCtx).pop();
                          controller.removeProfilePhoto();
                        },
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

  /// UI Modal Blur Panduan & Toggle Mode Gelap/Terang
  void _showAboutAndThemeDialog() {
    debugPrint('[ProfilView][BUTTON] Buka modal Panduan & Tampilan');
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
                ),
                child: Obx(() => Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Panduan & Tampilan',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              visualDensity: VisualDensity.compact,
                              onPressed: () => Navigator.of(dialogCtx).pop(),
                              icon: Icon(Icons.close_rounded,
                                  color: theme.secondaryTextColor),
                            ),
                          ],
                        ),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          activeTrackColor: const Color(0xFF0E8A68),
                          title: Text('Mode Gelap (Dark Mode)',
                              style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: theme.textColor)),
                          value: theme.isDarkMode,
                          onChanged: (dark) {
                            debugPrint('[ProfilView][BUTTON] Toggle Dark Mode -> $dark');
                            theme.setThemeMode(
                                dark ? ThemeMode.dark : ThemeMode.light);
                          },
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'StockMaster WMS dirancang offline-first memakai Flutter Isar di memori HP dan sinkronisasi otomatis ke Supabase saat jaringan aktif.',
                          style: TextStyle(
                              fontSize: 12, color: theme.secondaryTextColor),
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => Navigator.of(dialogCtx).pop(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0E5C49),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(11)),
                            ),
                            child: const Text('Tutup'),
                          ),
                        ),
                      ],
                    )),
              ),
            );
          },
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.35),
    );
  }
}

/// UI Chip transparan di Hero Banner Profil
class _FrostedTag extends StatelessWidget {
  final String text;
  const _FrostedTag(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// UI Card Accordion Pengaturan Keamanan & Akun
class _SecurityAccordionCard extends GetView<ProfilController> {
  final int index;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget expandedChild;

  const _SecurityAccordionCard({
    required this.index,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.expandedChild,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Obx(() {
      final expanded = controller.expandedSecurityIdx.value == index;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: WmsCard(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => controller.toggleSecurityCard(index),
                borderRadius: BorderRadius.circular(14),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      _IconSquare(icon: icon, bg: iconBg, fg: iconColor),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              subtitle,
                              style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        expanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        color: theme.secondaryTextColor,
                      ),
                    ],
                  ),
                ),
              ),
              if (expanded)
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Divider(height: 1, color: theme.borderColor),
                      const SizedBox(height: 12),
                      expandedChild,
                    ],
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }
}

/// UI Field Input standar form Akun & Kata Sandi di Profil
class _ProfileInputField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;
  final String hint;
  final TextInputType keyboardType;
  final bool obscureText;
  final VoidCallback? onToggleObscure;

  const _ProfileInputField({
    required this.label,
    required this.controller,
    required this.icon,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.onToggleObscure,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: theme.textColor,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: TextStyle(fontSize: 13, color: theme.textColor),
          decoration: InputDecoration(
            isDense: true,
            hintText: hint,
            hintStyle: TextStyle(
                fontSize: 12.5, color: theme.secondaryTextColor),
            prefixIcon:
                Icon(icon, size: 18, color: theme.secondaryTextColor),
            suffixIcon: onToggleObscure == null
                ? null
                : IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: onToggleObscure,
                    icon: Icon(
                      obscureText
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 18,
                      color: theme.secondaryTextColor,
                    ),
                  ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: BorderSide(color: theme.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: BorderSide(color: theme.borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(11),
              borderSide: const BorderSide(color: Color(0xFF0E7C61)),
            ),
          ),
        ),
      ],
    );
  }
}

/// UI Baris Key-Value pada Kartu Info Akun
class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(fontSize: 12.5, color: theme.secondaryTextColor)),
        Text(
          value,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w800,
            color: valueColor ?? theme.textColor,
          ),
        ),
      ],
    );
  }
}

/// UI Baris Menu pada Grouped Card Menu Gudang & Aplikasi
class _AppMenuTile extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget? trailingBadge;
  final VoidCallback onTap;

  const _AppMenuTile({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.trailingBadge,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            _IconSquare(icon: icon, bg: iconBg, fg: iconColor),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: theme.textColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: theme.secondaryTextColor,
                    ),
                  ),
                ],
              ),
            ),
            if (trailingBadge != null) ...[
              trailingBadge!,
              const SizedBox(width: 6),
            ],
            Icon(Icons.chevron_right_rounded,
                size: 20, color: theme.secondaryTextColor),
          ],
        ),
      ),
    );
  }
}

/// UI Kotak Ikon Persegi Lembut (reusable untuk tile Profil)
class _IconSquare extends StatelessWidget {
  final IconData icon;
  final Color bg;
  final Color fg;

  const _IconSquare({
    required this.icon,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 20, color: fg),
    );
  }
}
