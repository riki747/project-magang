import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// ============================================================================
/// FULLSCREEN IMAGE VIEWER & REUSABLE IMAGE DISPLAY (StockMaster WMS)
/// ============================================================================
/// Mendukung dua sumber gambar sekaligus:
/// 1. URL jaringan (`http://` atau `https://`) — misalnya kolom `photo_url`
///    yang diisi dari Supabase Dashboard / Storage.
/// 2. Path file lokal perangkat — misalnya hasil jepretan kamera / galeri
///    yang disimpan sementara di Isar (`localPhotoPath`).
/// ============================================================================

/// Mengecek apakah path gambar berupa URL jaringan HTTP/HTTPS.
bool isNetworkImagePath(String path) {
  final trimmed = path.trim().toLowerCase();
  return trimmed.startsWith('http://') || trimmed.startsWith('https://');
}

/// Menentukan path gambar untuk UI: prioritaskan file lokal jika masih ada
/// di penyimpanan HP, lalu fallback ke URL publik Supabase jika file lokal hilang.
String resolveDisplayImagePath({String? localPath, String? remoteUrl}) {
  final local = localPath?.trim() ?? '';
  if (local.isNotEmpty && File(local).existsSync()) return local;
  final remote = remoteUrl?.trim() ?? '';
  if (remote.isNotEmpty) return remote;
  return local;
}

/// Widget gambar serbaguna untuk kartu daftar, header detail, avatar, dan form.
/// Otomatis memilih `Image.network` atau `Image.file`, serta menampilkan
/// [fallbackWidget] atau ikon fallback bila path kosong / gagal dimuat.
class WmsImageDisplay extends StatelessWidget {
  final String path;
  final BoxFit fit;
  final double? width;
  final double? height;
  final IconData fallbackIcon;
  final double fallbackIconSize;
  final Color? fallbackColor;
  final Widget? fallbackWidget;

  const WmsImageDisplay({
    super.key,
    required this.path,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.fallbackIcon = Icons.inventory_2_outlined,
    this.fallbackIconSize = 24,
    this.fallbackColor,
    this.fallbackWidget,
  });

  /// Membangun fallback saat gambar kosong atau gagal dimuat.
  Widget _buildFallback() =>
      fallbackWidget ??
      Center(
        child: Icon(
          fallbackIcon,
          size: fallbackIconSize,
          color: fallbackColor ?? const Color(0xFF6B7C76),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final trimmed = path.trim();
    if (trimmed.isEmpty) return _buildFallback();

    if (isNetworkImagePath(trimmed)) {
      return Image.network(
        trimmed,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const Center(
            child: SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Color(0xFF0E7C61),
              ),
            ),
          );
        },
        errorBuilder: (_, error, _) {
          debugPrint('[WmsImageDisplay][ERROR] Gagal memuat URL ($trimmed): $error');
          return _buildFallback();
        },
      );
    }

    final file = File(trimmed);
    if (!file.existsSync()) {
      debugPrint('[WmsImageDisplay][WARN] File lokal tidak ditemukan: $trimmed');
      return _buildFallback();
    }

    return Image.file(
      file,
      width: width,
      height: height,
      fit: fit,
      errorBuilder: (_, error, _) {
        debugPrint('[WmsImageDisplay][ERROR] Gagal memuat file ($trimmed): $error');
        return _buildFallback();
      },
    );
  }
}

/// Menampilkan foto secara layar utuh dengan dukungan pinch-to-zoom
/// ([InteractiveViewer]). Dipakai bersama oleh POD, Produk, dan Profil.
void showFullscreenImageViewer({
  required String imagePath,
  required String title,
}) {
  if (imagePath.trim().isEmpty) {
    debugPrint('[FullscreenImageViewer][SKIP] Path gambar kosong untuk: $title');
    return;
  }

  debugPrint('[FullscreenImageViewer][OPEN] Membuka preview "$title": $imagePath');
  Get.dialog(
    Builder(
      builder: (ctx) => Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          leading: IconButton(
            icon: const Icon(Icons.close_rounded, color: Colors.white),
            onPressed: () {
              debugPrint('[FullscreenImageViewer][BUTTON] Tutup preview "$title"');
              Navigator.of(ctx).pop();
            },
          ),
          title: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: InteractiveViewer(
            minScale: 0.8,
            maxScale: 4.0,
            child: WmsImageDisplay(
              path: imagePath,
              fit: BoxFit.contain,
              width: double.infinity,
              fallbackIcon: Icons.broken_image_outlined,
              fallbackIconSize: 56,
              fallbackColor: Colors.white54,
            ),
          ),
        ),
      ),
    ),
    useSafeArea: false,
    barrierColor: Colors.black,
  );
}
