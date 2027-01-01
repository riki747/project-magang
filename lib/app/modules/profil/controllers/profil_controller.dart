import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../data/sync/sync_engine.dart';
import '../../../routes/app_pages.dart';
import '../../../widgets/fullscreen_image_viewer.dart';
import '../../../widgets/password_strength_panel.dart';
import '../../home/controllers/home_controller.dart';

/// ============================================================================
/// PROFIL CONTROLLER - Parent Tab 3 (StockMaster WMS)
/// ============================================================================
/// Tahap 1 Integrasi DB:
/// - Memuat nama petugas, email, kode karyawan, gudang default, tanggal
///   bergabung & login terakhir dari `AuthSessionLocal` / `OfficerProfileLocal`.
/// - Menyinkronkan status koneksi, jumlah antrean outbox (`SyncQueueLocal`),
///   dan waktu sinkron terakhir secara reaktif dengan [SyncEngine].
/// - Tombol `Sinkronkan Sekarang` / `Sinkronkan` memicu `SyncEngine.syncAndPull()`.
/// ============================================================================
class ProfilController extends GetxController {
  final _picker = ImagePicker();
  final officerName = 'Rhiki Sulistiyo'.obs;
  final officerEmail = 'rhiki@stockmaster.com'.obs;
  final officerRole = 'Petugas Gudang'.obs;
  final employeeCode = '#GDG-2026-01'.obs;
  final warehouseName = 'Gudang Utama'.obs;
  final joinedAtLabel = '12 Agu 2026'.obs;
  final lastLoginLabel = 'Baru saja (Aktif)'.obs;
  final profilePhotoPath = ''.obs;
  // Counter versi untuk memaksa refresh widget avatar saat foto diganti/dihapus
  final profilePhotoVersion = 0.obs;

  final expandedSecurityIdx = (-1).obs;

  late final TextEditingController nameC;
  late final TextEditingController emailC;

  final currentPassC = TextEditingController();
  final newPassC = TextEditingController();
  final confirmPassC = TextEditingController();
  final hideCurrentPass = true.obs;
  final hideNewPass = true.obs;
  final hideConfirmPass = true.obs;
  final passwordState = PasswordStrengthState();

  final isOnlineSync = true.obs;
  final isSyncingNow = false.obs;
  final lastSyncTime = '10:30 WIB'.obs;
  final lastSyncError = ''.obs;
  final pendingQueueCount = 0.obs;

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
    'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
  ];

  @override
  void onInit() {
    super.onInit();
    nameC = TextEditingController(text: officerName.value);
    emailC = TextEditingController(text: officerEmail.value);
    passwordState.bindControllers(newPassC, confirmPassC);
    _bindSyncEngine();
    loadProfileFromCache();
  }

  void _bindSyncEngine() {
    if (!Get.isRegistered<SyncEngine>()) return;
    final sync = SyncEngine.to;
    isOnlineSync.value = sync.isOnline.value;
    pendingQueueCount.value = sync.pendingCount.value;
    lastSyncError.value = sync.lastSyncError.value;
    if (sync.lastSyncAt.value != null) {
      lastSyncTime.value = _formatClock(sync.lastSyncAt.value!.toLocal());
    }
    ever<bool>(sync.isOnline, (v) => isOnlineSync.value = v);
    ever<int>(sync.pendingCount, (v) => pendingQueueCount.value = v);
    ever<bool>(sync.isSyncing, (v) => isSyncingNow.value = v);
    ever<String>(sync.lastSyncError, (v) => lastSyncError.value = v);
    ever<DateTime?>(sync.lastSyncAt, (d) {
      if (d != null) lastSyncTime.value = _formatClock(d.toLocal());
    });
    // Perbarui foto profil secara reaktif saat SyncEngine selesai pull/upload latar belakang
    ever<int>(sync.dataVersion, (_) => _refreshAvatarFromCache());
  }

  /// Menyegarkan path foto profil dari Isar tanpa menimpa teks form yang sedang diedit.
  Future<void> _refreshAvatarFromCache() async {
    final cached = await AuthRepository.loadCachedOfficer();
    if (cached == null) return;
    final resolved = resolveDisplayImagePath(
      localPath: cached.officer.localPhotoPath,
      remoteUrl: cached.officer.avatarUrl,
    );
    if (resolved != profilePhotoPath.value) {
      profilePhotoPath.value = resolved;
      profilePhotoVersion.value = DateTime.now().millisecondsSinceEpoch;
    }
  }

  /// Memuat identitas petugas terakhir dari cache Isar (`AuthSessionLocal`).
  Future<void> loadProfileFromCache() async {
    final cached = await AuthRepository.loadCachedOfficer();
    if (cached == null) {
      debugPrint('[ProfilController] loadProfileFromCache -> belum ada cache petugas');
      return;
    }
    final o = cached.officer;
    debugPrint(
      '[ProfilController] loadProfileFromCache -> ${o.namaLengkap} (${o.employeeCode}) '
      'gudang=${cached.warehouseName}',
    );
    officerName.value = o.namaLengkap;
    officerEmail.value = o.email;
    employeeCode.value = o.employeeCode;
    warehouseName.value = cached.warehouseName;
    officerRole.value =
        o.role == 'gudang' ? 'Petugas Gudang' : o.role.capitalizeFirst ?? o.role;
    nameC.text = o.namaLengkap;
    emailC.text = o.email;
    profilePhotoPath.value = resolveDisplayImagePath(
      localPath: o.localPhotoPath,
      remoteUrl: o.avatarUrl,
    );
    profilePhotoVersion.value = DateTime.now().millisecondsSinceEpoch;
    if (o.joinedAt != null) {
      final d = o.joinedAt!.toLocal();
      joinedAtLabel.value =
          '${d.day.toString().padLeft(2, '0')} ${_months[d.month - 1]} ${d.year}';
    }
    if (o.lastLoginAt != null) {
      lastLoginLabel.value =
          '${_formatClock(o.lastLoginAt!.toLocal())} (Aktif)';
    }
  }

  String _formatClock(DateTime d) =>
      '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')} WIB';

  @override
  void onClose() {
    nameC.dispose();
    emailC.dispose();
    currentPassC.dispose();
    newPassC.dispose();
    confirmPassC.dispose();
    super.onClose();
  }

  String get initials {
    final parts = officerName.value.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'WMS';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  /// Menghapus cache gambar Flutter agar foto profil baru langsung tampil.
  Future<void> _evictCachedAvatar(String path) async {
    final trimmed = path.trim();
    if (trimmed.isEmpty) return;
    try {
      if (isNetworkImagePath(trimmed)) {
        await NetworkImage(trimmed).evict();
      } else {
        await FileImage(File(trimmed)).evict();
      }
    } catch (_) {}
  }

  /// Mengambil foto profil petugas, menyimpannya ke Isar (offline-first),
  /// lalu meng-upload ke bucket `avatars` saat online / lewat antrean SyncEngine.
  Future<void> pickProfilePhoto(ImageSource source) async {
    debugPrint('[ProfilController][BUTTON] Pilih foto profil dari: ${source.name}');
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 800,
      );
      if (file == null) {
        debugPrint('[ProfilController] Pemilihan foto profil dibatalkan');
        return;
      }
      await _evictCachedAvatar(profilePhotoPath.value);
      await _evictCachedAvatar(file.path);
      profilePhotoPath.value = file.path;
      profilePhotoVersion.value = DateTime.now().millisecondsSinceEpoch;

      final pushed =
          await AuthRepository.updateOfficerAvatar(localPhotoPath: file.path);
      await _refreshAvatarFromCache();
      _toast(
        'Foto Profil Diperbarui',
        pushed
            ? 'Foto profil tersimpan & tersinkron ke Supabase.'
            : 'Foto disimpan lokal dan akan di-upload otomatis saat online.',
      );
    } catch (e) {
      debugPrint('[ProfilController][ERROR] Gagal memilih foto profil: $e');
      _toast(
        'Gagal Membuka ${source == ImageSource.camera ? "Kamera" : "Galeri"}',
        'Pastikan izin kamera/media aktif di perangkat.',
        isError: true,
      );
    }
  }

  /// Menghapus foto profil di Isar & Supabase lalu mengembalikan avatar ke inisial.
  Future<void> removeProfilePhoto() async {
    debugPrint('[ProfilController][BUTTON] Hapus foto profil');
    await _evictCachedAvatar(profilePhotoPath.value);
    profilePhotoPath.value = '';
    profilePhotoVersion.value = DateTime.now().millisecondsSinceEpoch;
    await AuthRepository.updateOfficerAvatar(localPhotoPath: null);
    _toast('Foto Profil Dihapus', 'Avatar kembali menggunakan inisial.');
  }

  /// Membuka/menutup kartu accordion pengaturan akun atau ubah kata sandi.
  void toggleSecurityCard(int index) {
    final next = expandedSecurityIdx.value == index ? -1 : index;
    debugPrint('[ProfilController][BUTTON] Toggle accordion keamanan idx=$index -> $next');
    expandedSecurityIdx.value = next;
  }

  /// Menyimpan perubahan nama & email petugas ke Isar lalu sinkron ke Supabase.
  Future<void> saveProfile() async {
    final nextName = nameC.text.trim();
    final nextEmail = emailC.text.trim();
    debugPrint('[ProfilController][BUTTON] Simpan Profil: nama="$nextName", email="$nextEmail"');
    if (nextName.isEmpty || nextEmail.isEmpty) {
      _toast('Data Tidak Lengkap', 'Nama lengkap dan email wajib diisi.',
          isError: true);
      return;
    }

    officerName.value = nextName;
    officerEmail.value = nextEmail;
    await AuthRepository.updateOfficerProfile(name: nextName, email: nextEmail);
    _toast('Profil Diperbarui', 'Informasi akun berhasil disimpan.');
  }

  /// Memvalidasi dan memperbarui kata sandi akun di Supabase Auth.
  Future<void> updatePassword() async {
    debugPrint('[ProfilController][BUTTON] Perbarui Kata Sandi');
    if (currentPassC.text.trim().isEmpty) {
      _toast('Kata Sandi Lama Kosong', 'Masukkan kata sandi saat ini.',
          isError: true);
      return;
    }
    if (!passwordState.meetsAllRequiredRules) {
      _toast(
        'Kata Sandi Belum Memenuhi Syarat',
        'Pastikan panjang min. 8 karakter, ada huruf besar/kecil, angka, dan karakter khusus.',
        isError: true,
      );
      return;
    }
    if (!passwordState.isPasswordMatch.value) {
      _toast(
        'Konfirmasi Tidak Cocok',
        'Konfirmasi kata sandi baru harus sama.',
        isError: true,
      );
      return;
    }

    final res = await AuthRepository.updatePassword(newPassC.text);
    if (!res.ok) {
      _toast('Gagal Memperbarui Kata Sandi', res.error ?? 'Coba lagi.',
          isError: true);
      return;
    }
    currentPassC.clear();
    newPassC.clear();
    confirmPassC.clear();
    expandedSecurityIdx.value = -1;
    _toast('Kata Sandi Diperbarui', 'Kata sandi akun berhasil diperbarui.');
  }

  /// Switch manual di SinkronisasiView:
  /// - Saat Supabase aktif: toggle `manualOfflineMode` (paksa offline / kembali auto-deteksi internet).
  /// - Saat `flutter test` tanpa env: simulasi UI 2 antrean tertunda.
  void toggleOnlineSyncMode(bool online) {
    debugPrint('[ProfilController][BUTTON] Switch mode koneksi -> online=$online');
    isOnlineSync.value = online;
    if (Get.isRegistered<SyncEngine>() && AuthRepository.isSupabaseConfigured) {
      SyncEngine.to.setManualOffline(!online);
    } else {
      pendingQueueCount.value = online ? 0 : 2;
    }
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().isOnline.value = online;
    }
  }

  /// Menjalankan push antrean outbox + delta pull dari Supabase secara manual.
  Future<void> syncLocalQueueNow() async {
    debugPrint('[ProfilController][BUTTON] Sinkronkan Sekarang ditekan (pending=${pendingQueueCount.value})');
    if (!isOnlineSync.value) {
      if (Get.isRegistered<SyncEngine>() && AuthRepository.isSupabaseConfigured) {
        await SyncEngine.to.setManualOffline(false);
      } else {
        isOnlineSync.value = true;
      }
      if (Get.isRegistered<HomeController>()) {
        Get.find<HomeController>().isOnline.value = isOnlineSync.value;
      }
    }

    if (Get.isRegistered<SyncEngine>() && AuthRepository.isSupabaseConfigured) {
      await SyncEngine.to.syncAndPull();
      await loadProfileFromCache();
      final err = lastSyncError.value;
      _toast(
        pendingQueueCount.value == 0
            ? 'Sinkronisasi Selesai'
            : 'Sebagian Belum Terkirim',
        pendingQueueCount.value == 0
            ? 'Semua data lokal telah tersinkron dengan Supabase.'
            : (err.isNotEmpty
                ? err
                : '${pendingQueueCount.value} transaksi masih menunggu internet.'),
        isError: pendingQueueCount.value > 0,
      );
      return;
    }

    // Fallback mode demo UI / widget test
    pendingQueueCount.value = 0;
    lastSyncTime.value = _formatClock(DateTime.now());
    if (Get.isRegistered<HomeController>()) {
      Get.find<HomeController>().lastSyncTime.value = lastSyncTime.value;
    }
    _toast('Sinkronisasi Berhasil', 'Semua data lokal telah tersinkron.');
  }

  /// Membuka halaman rincian Sinkronisasi Offline.
  void openSyncPage() {
    debugPrint('[ProfilController][BUTTON] Buka halaman Sinkronisasi Offline');
    Get.toNamed(Routes.SINKRONISASI_OFFLINE);
  }

  /// Keluar dari akun dan kembali ke halaman Login.
  Future<void> logout() async {
    debugPrint('[ProfilController][BUTTON] Keluar dari Akun (logout)');
    await AuthRepository.signOut();
    Get.offAllNamed(Routes.LOGIN);
  }

  /// Menampilkan snackbar ke user sekaligus mencetak log pesan ke terminal.
  void _toast(String title, String message, {bool isError = false}) {
    debugPrint('[ProfilController][${isError ? "ERROR" : "POPUP"}] $title: $message');
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: isError ? const Color(0xFFFDECEC) : null,
      colorText: isError ? const Color(0xFFB3261E) : null,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
    );
  }
}
