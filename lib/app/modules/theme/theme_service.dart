import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// ============================================================================
/// THEME SERVICE - StockMaster WMS
/// ============================================================================
/// Mengatur tema aplikasi (Light/Dark) dan warna utama bertema Emerald Gudang.
/// Rencana Penyimpanan Lokal:
/// - Nanti dihubungkan ke Flutter Isar (collection: AppSettings / ThemePreference)
///   agar preferensi tema tetap tersimpan secara offline di perangkat.
/// ============================================================================
class ThemeService extends GetxService {
  static ThemeService get to => Get.isRegistered<ThemeService>()
      ? Get.find<ThemeService>()
      : Get.put(ThemeService(), permanent: true);

  // Palet Warna Utama StockMaster WMS (Emerald / Warehouse Green - Non-Biru)
  static const Color defaultPrimary = Color(0xFF0E7C61);
  static const Color darkEmerald = Color(0xFF084C3D);
  static const Color lightBg = Color(0xFFF6F9F8);
  static const Color darkText = Color(0xFF162B25);
  static const Color mutedText = Color(0xFF6B7C76);

  // Preset warna tema alternatif (tanpa palet biru proyek lama)
  static const List<Color> colorPresets = [
    Color(0xFF0E7C61), // Emerald Warehouse (Default)
    Color(0xFF0D9488), // Teal
    Color(0xFF10B981), // Mint Green
    Color(0xFF15803D), // Forest Green
    Color(0xFFEA580C), // Amber Orange
    Color(0xFF7C3AED), // Violet
  ];

  // TODO (Isar DB): Baca savedColor & savedMode dari collection AppSettings Isar
  final Rx<Color> _primaryColor = defaultPrimary.obs;
  final Rx<ThemeMode> _themeMode = ThemeMode.light.obs;

  Color get primaryColor => _primaryColor.value;
  ThemeMode get themeMode => _themeMode.value;

  bool get isDarkMode => _themeMode.value == ThemeMode.system
      ? WidgetsBinding.instance.platformDispatcher.platformBrightness ==
          Brightness.dark
      : _themeMode.value == ThemeMode.dark;

  // Getter warna adaptif untuk Light & Dark mode
  Color get backgroundColor => isDarkMode ? const Color(0xFF0D1714) : lightBg;
  Color get cardColor => isDarkMode ? const Color(0xFF162420) : Colors.white;
  Color get textColor => isDarkMode ? const Color(0xFFF1F5F3) : darkText;
  Color get secondaryTextColor =>
      isDarkMode ? const Color(0xFF9FB0AA) : mutedText;
  Color get borderColor =>
      isDarkMode ? const Color(0xFF263B35) : const Color(0xFFE1EAE6);
  Color get headerColor => isDarkMode ? const Color(0xFF162420) : Colors.white;

  void setPrimaryColor(Color color) {
    _primaryColor.value = color;
    // TODO (Isar DB): Simpan color.toARGB32() ke Isar offline
    Get.changeTheme(isDarkMode ? darkTheme : lightTheme);
  }

  void setThemeMode(ThemeMode mode) {
    _themeMode.value = mode;
    // TODO (Isar DB): Simpan mode.name ke Isar offline
    Get.changeThemeMode(mode);
    Get.changeTheme(isDarkMode ? darkTheme : lightTheme);
  }

  ThemeData get lightTheme => _buildTheme(Brightness.light);
  ThemeData get darkTheme => _buildTheme(Brightness.dark);

  ThemeData _buildTheme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final bg = dark ? const Color(0xFF0D1714) : lightBg;
    final surface = dark ? const Color(0xFF162420) : Colors.white;
    final onSurface = dark ? const Color(0xFFF1F5F3) : darkText;
    final border = dark ? const Color(0xFF263B35) : const Color(0xFFE1EAE6);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: bg,
      cardColor: surface,
      fontFamily: 'Roboto',
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        primary: primaryColor,
        brightness: brightness,
        surface: surface,
        onSurface: onSurface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: false,
      ),
      dividerTheme: DividerThemeData(color: border, thickness: 1),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: border),
        ),
      ),
    );
  }
}
