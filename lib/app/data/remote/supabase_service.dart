import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// ============================================================================
/// SUPABASE SERVICE - Koneksi Online PostgreSQL & Auth (StockMaster WMS)
/// ============================================================================
/// Kredensial dibaca dari `--dart-define-from-file=supabase/env.json`:
///   flutter run --dart-define-from-file=supabase/env.json
/// Atau lewat F5 / Run di VS Code (sudah diset di `.vscode/launch.json`).
///
/// Jika URL/key belum dimuat (mis. menekan Run biasa tanpa env.json),
/// `isConfigured` bernilai `false` dan halaman Login/Profil menampilkan
/// peringatan yang jelas agar tidak salah mengira data sudah tersinkron.
/// ============================================================================
class SupabaseService extends GetxService {
  static SupabaseService get to => Get.find<SupabaseService>();

  static const _url = String.fromEnvironment('SUPABASE_URL');
  static const _anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  final isConfigured = false.obs;
  final initError = ''.obs;

  bool get hasEnvKeys => _url.trim().isNotEmpty && _anonKey.trim().isNotEmpty;

  /// Host Supabase untuk pengecekan reachability internet nyata (DNS lookup)
  String? get host {
    if (_url.trim().isEmpty) return null;
    final parsed = Uri.tryParse(_url.trim());
    return (parsed != null && parsed.host.isNotEmpty) ? parsed.host : null;
  }

  SupabaseClient? get client =>
      isConfigured.value ? Supabase.instance.client : null;

  /// Benar hanya jika Supabase aktif DAN pengguna sudah login (punya sesi JWT)
  bool get hasActiveSession => client?.auth.currentSession != null;

  Future<SupabaseService> init() async {
    if (!hasEnvKeys) {
      initError.value =
          'env.json belum dimuat. Jalankan dengan --dart-define-from-file=supabase/env.json';
      debugPrint('[SupabaseService] ${initError.value}');
      isConfigured.value = false;
      return this;
    }

    try {
      await Supabase.initialize(
        url: _url.trim(),
        publishableKey: _anonKey.trim(),
      );
      initError.value = '';
      isConfigured.value = true;
      debugPrint('[SupabaseService] Siap terhubung ke Supabase host: $host');
    } catch (e) {
      initError.value = 'Gagal inisialisasi Supabase: $e';
      debugPrint('[SupabaseService] ${initError.value}');
      isConfigured.value = false;
    }
    return this;
  }

  /// Menentukan ekstensi dan MIME type gambar berdasarkan path file lokal.
  static ({String ext, String mime}) resolveImageMeta(String filePath) {
    final lower = filePath.trim().toLowerCase();
    if (lower.endsWith('.png')) return (ext: 'png', mime: 'image/png');
    if (lower.endsWith('.webp')) return (ext: 'webp', mime: 'image/webp');
    if (lower.endsWith('.gif')) return (ext: 'gif', mime: 'image/gif');
    return (ext: 'jpg', mime: 'image/jpeg');
  }

  /// Helper terpusat upload file gambar lokal ke bucket Supabase Storage
  /// (`product-images`, `avatars`, `pod-evidences`) dengan `upsert: true`,
  /// `contentType` sesuai ekstensi file, dan query cache-buster `?v=<timestamp>`.
  Future<({String url, int bytesLen})?> uploadLocalImage({
    required String bucketName,
    required String objectPath,
    required String localFilePath,
  }) async {
    final c = client;
    if (c == null) return null;

    final trimmedLocal = localFilePath.trim();
    if (trimmedLocal.isEmpty) return null;

    final file = File(trimmedLocal);
    if (!file.existsSync()) {
      debugPrint(
        '[SupabaseService][STORAGE][WARN] File lokal tidak ditemukan '
        '($bucketName/$objectPath): $trimmedLocal',
      );
      return null;
    }

    final bytes = await file.readAsBytes();
    final meta = resolveImageMeta(trimmedLocal);
    final trimmedObj = objectPath.trim();
    final hasExt = RegExp(r'\.(jpe?g|png|webp|gif)$', caseSensitive: false)
        .hasMatch(trimmedObj);
    final finalPath = hasExt ? trimmedObj : '$trimmedObj.${meta.ext}';

    await c.storage.from(bucketName).uploadBinary(
          finalPath,
          bytes,
          fileOptions: FileOptions(contentType: meta.mime, upsert: true),
        );
    final rawUrl = c.storage.from(bucketName).getPublicUrl(finalPath);
    if (rawUrl.isEmpty) return null;

    final separator = rawUrl.contains('?') ? '&' : '?';
    final cacheBustedUrl =
        '$rawUrl${separator}v=${DateTime.now().millisecondsSinceEpoch}';
    return (url: cacheBustedUrl, bytesLen: bytes.length);
  }
}
