import 'dart:io';

import 'package:application_magang/app/data/remote/supabase_service.dart';
import 'package:application_magang/app/widgets/fullscreen_image_viewer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SupabaseService.resolveImageMeta', () {
    test('mengenali ekstensi dan contentType gambar umum', () {
      expect(
        SupabaseService.resolveImageMeta('/tmp/a.png'),
        (ext: 'png', mime: 'image/png'),
      );
      expect(
        SupabaseService.resolveImageMeta('/tmp/a.WEBP'),
        (ext: 'webp', mime: 'image/webp'),
      );
      expect(
        SupabaseService.resolveImageMeta('/tmp/a.gif'),
        (ext: 'gif', mime: 'image/gif'),
      );
      expect(
        SupabaseService.resolveImageMeta('/tmp/a.jpg'),
        (ext: 'jpg', mime: 'image/jpeg'),
      );
      expect(
        SupabaseService.resolveImageMeta('/tmp/noext'),
        (ext: 'jpg', mime: 'image/jpeg'),
      );
    });
  });

  group('resolveDisplayImagePath', () {
    test('mendahulukan file lokal bila masih ada di perangkat', () {
      final tempDir = Directory.systemTemp.createTempSync('wms_img_test_');
      try {
        final localFile = File('${tempDir.path}/pod.jpg')
          ..writeAsBytesSync([1, 2, 3]);
        final result = resolveDisplayImagePath(
          localPath: localFile.path,
          remoteUrl: 'https://example.supabase.co/storage/v1/object/public/pod-evidences/do1.jpg?v=1',
        );
        expect(result, localFile.path);
      } finally {
        tempDir.deleteSync(recursive: true);
      }
    });

    test('fallback ke URL Supabase bila file lokal sudah tidak tersedia', () {
      const remote =
          'https://example.supabase.co/storage/v1/object/public/pod-evidences/do1.jpg?v=1';
      expect(
        resolveDisplayImagePath(
          localPath: '/path/tidak/ada/pod.jpg',
          remoteUrl: remote,
        ),
        remote,
      );
      expect(resolveDisplayImagePath(localPath: '', remoteUrl: remote), remote);
      expect(resolveDisplayImagePath(localPath: null, remoteUrl: remote), remote);
    });

    test('mengembalikan path lokal bila URL remote kosong', () {
      expect(
        resolveDisplayImagePath(
          localPath: '/path/lokal/offline.jpg',
          remoteUrl: null,
        ),
        '/path/lokal/offline.jpg',
      );
    });
  });
}
