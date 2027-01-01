import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/data/local/isar_service.dart';
import 'app/data/remote/supabase_service.dart';
import 'app/data/sync/sync_engine.dart';
import 'app/modules/notifikasi/controllers/notifikasi_controller.dart';
import 'app/modules/theme/theme_service.dart';
import 'app/routes/app_pages.dart';

/// ============================================================================
/// ENTRY POINT - StockMaster WMS (Aplikasi Mobile Modul Gudang Elektronik)
/// ============================================================================
/// Inisialisasi Offline-First:
/// 1. [IsarService]     : Buka DB lokal Isar (25 koleksi: 20 sync + 5 lokal-only).
/// 2. [SupabaseService] : Inisialisasi Supabase via `--dart-define` (aman offline).
/// 3. [SyncEngine]      : Mesin outbox push & delta pull (`connectivity_plus`).
/// 4. [ThemeService] & [NotifikasiController] : Layanan global permanen.
/// ============================================================================
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Get.putAsync<IsarService>(() => IsarService().init(), permanent: true);
  await Get.putAsync<SupabaseService>(
    () => SupabaseService().init(),
    permanent: true,
  );
  await Get.putAsync<SyncEngine>(() => SyncEngine().init(), permanent: true);
  Get.put(ThemeService(), permanent: true);
  Get.put(NotifikasiController(), permanent: true);

  runApp(
    GetMaterialApp(
      title: 'StockMaster WMS',
      debugShowCheckedModeBanner: false,
      theme: ThemeService.to.lightTheme,
      darkTheme: ThemeService.to.darkTheme,
      themeMode: ThemeService.to.themeMode,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
