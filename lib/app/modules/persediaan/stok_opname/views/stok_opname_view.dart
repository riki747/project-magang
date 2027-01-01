import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/custom_nav.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/stok_opname_controller.dart';

/// ============================================================================
/// STOK OPNAME VIEW - Sub-Modul Persediaan (StockMaster WMS)
/// ============================================================================
/// Memuat:
/// 1. Form "Hitung Stok Langsung" -> memicu sesi baru ke [SesiOpnameView].
/// 2. Daftar "Riwayat Opname Stok":
///    - Status `Selesai`    -> tombol `Detail` membuka modal blur Berita Acara
///    - Status `Menghitung` -> tombol `Lanjutkan >` kembali ke [SesiOpnameView]
///
/// Rencana Integrasi Database (Isar Offline + Supabase Online):
/// - Membaca histori `StockOpnameSession` dari Isar secara reaktif dan sync
///   `stock_opnames` ke Supabase saat online.
/// ============================================================================
class StokOpnameView extends GetView<StokOpnameController> {
  const StokOpnameView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final sessionList = controller.sessions;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Stok Opname
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Stok Opname',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: theme.textColor,
                ),
              ),
              Text(
                'Sesuaikan stok fisik dengan sistem',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w400,
                  color: theme.secondaryTextColor,
                ),
              ),
            ],
          ),
        ),
        body: RefreshIndicator(
          color: const Color(0xFF0E7C61),
          onRefresh: controller.refreshSessions,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          children: [
            // UI Card Konfigurasi Sesi Baru: Hitung Stok Langsung
            WmsCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Text(
                          'Hitung Stok Langsung',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Konfigurasikan lokasi target dan filter untuk memulai penghitungan stok secara riil',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: theme.secondaryTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // UI Input Pemilih Tanggal Opname via Kalender DatePicker (tanpa ketik)
                  // Nilai tanggal disimpan ke Isar `StockOpnameSession.date` & Supabase `stock_opnames`
                  _OpnameLabel('Tanggal Opname'),
                  const SizedBox(height: 6),
                  InkWell(
                    onTap: () => controller.pickDate(context),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      height: 42,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: theme.borderColor),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.calendar_today_outlined,
                              size: 17, color: theme.secondaryTextColor),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              controller.formattedSelectedDate,
                              style: TextStyle(
                                fontSize: 13,
                                color: theme.textColor,
                              ),
                            ),
                          ),
                          Icon(Icons.keyboard_arrow_down_rounded,
                              color: theme.secondaryTextColor),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // UI Dropdown Lokasi Target, Filter Kategori & Filter Merek
                  _OpnameDropdownField(
                    label: 'Lokasi Target',
                    value: controller.selectedLocation.value,
                    options: StokOpnameController.locationOptions,
                    onChanged: (v) => controller.selectedLocation.value = v,
                  ),
                  const SizedBox(height: 12),
                  _OpnameDropdownField(
                    label: 'Filter Kategori',
                    value: controller.selectedCategory.value,
                    options: StokOpnameController.categoryOptions,
                    onChanged: (v) => controller.selectedCategory.value = v,
                  ),
                  const SizedBox(height: 12),
                  _OpnameDropdownField(
                    label: 'Filter Merek',
                    value: controller.selectedBrand.value,
                    options: StokOpnameController.brandOptions,
                    onChanged: (v) => controller.selectedBrand.value = v,
                  ),
                  const SizedBox(height: 16),

                  // UI Tombol Mulai Sesi Perhitungan -> SesiOpnameView
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: controller.startNewSession,
                      icon: const Icon(Icons.play_circle_filled_rounded,
                          size: 19),
                      label: const Text(
                        'Mulai Sesi Perhitungan',
                        style: TextStyle(
                            fontSize: 13.5, fontWeight: FontWeight.w700),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E5C49),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(11)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // UI Container Riwayat Opname Stok
            WmsCard(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.hourglass_empty_rounded,
                          size: 18, color: Color(0xFF0E5C49)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Riwayat Opname Stok',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                      ),
                      WmsStatusPill(
                        label: '${sessionList.length} Sesi',
                        bg: theme.backgroundColor,
                        fg: theme.secondaryTextColor,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // UI Daftar Kartu Riwayat Opname (Isar `stock_opnames`)
                  ...sessionList.map((s) {
                    final done = s.isCompleted;
                    final netDiff = s.totalNetDiff;
                    final summaryColor = !done
                        ? theme.secondaryTextColor
                        : netDiff > 0
                            ? const Color(0xFF0D7A5F)
                            : netDiff < 0
                                ? const Color(0xFFC5221F)
                                : theme.secondaryTextColor;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: WmsCard(
                        padding: const EdgeInsets.all(13),
                        color: theme.cardColor,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    s.code,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: theme.textColor,
                                    ),
                                  ),
                                ),
                                WmsStatusPill(
                                  label: done ? 'Selesai' : 'Menghitung',
                                  bg: done
                                      ? const Color(0xFFDFF5EC)
                                      : const Color(0xFFDBEAFE),
                                  fg: done
                                      ? const Color(0xFF0D7A5F)
                                      : const Color(0xFF1D4ED8),
                                  icon: done
                                      ? Icons.check_rounded
                                      : Icons.hourglass_bottom_rounded,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(Icons.calendar_today_outlined,
                                    size: 13, color: theme.secondaryTextColor),
                                const SizedBox(width: 4),
                                Text(s.date,
                                    style: TextStyle(
                                        fontSize: 11.5,
                                        color: theme.secondaryTextColor)),
                                Text('  •  ',
                                    style: TextStyle(
                                        color: theme.secondaryTextColor)),
                                Icon(Icons.person_outline_rounded,
                                    size: 14, color: theme.secondaryTextColor),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(
                                    s.officer,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        fontSize: 11.5,
                                        color: theme.secondaryTextColor),
                                  ),
                                ),
                                WmsStatusPill(
                                  label: s.location,
                                  bg: const Color(0xFFFEF3C7),
                                  fg: const Color(0xFFB45309),
                                  icon: Icons.storefront_outlined,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: theme.backgroundColor,
                                    borderRadius: BorderRadius.circular(8),
                                    border:
                                        Border.all(color: theme.borderColor),
                                  ),
                                  child: Text(
                                    '${s.totalChecked} Barang',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: theme.textColor,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    '•  ${s.summaryStatusText}',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w700,
                                      color: summaryColor,
                                    ),
                                  ),
                                ),
                                OutlinedButton(
                                  onPressed: () {
                                    if (done) {
                                      _showDetailOpnameDialog(s);
                                    } else {
                                      controller.continueSession(s);
                                    }
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: theme.textColor,
                                    side: BorderSide(color: theme.borderColor),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(9)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (done) ...[
                                        const Icon(Icons.search_rounded,
                                            size: 14),
                                        const SizedBox(width: 4),
                                        const Text('Detail',
                                            style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700)),
                                      ] else ...[
                                        const Text('Lanjutkan',
                                            style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700)),
                                        const SizedBox(width: 2),
                                        const Icon(Icons.chevron_right_rounded,
                                            size: 15),
                                      ],
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
        ),
        bottomNavigationBar: const CustomBottomNav(currentIndex: 2),
      );
    });
  }

  /// UI Modal Get.dialog dengan latar blur (Detail Berita Acara Opname)
  void _showDetailOpnameDialog(OpnameSession session) {
    Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Builder(
          builder: (dialogCtx) {
            final theme = ThemeService.to;
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 18),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // UI Header Modal Detail Opname
                      Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE6F4EE),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.assignment_turned_in_outlined,
                              color: Color(0xFF0E7C61),
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Detail Opname',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                    color: theme.textColor,
                                  ),
                                ),
                                Text(
                                  session.code,
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    color: theme.secondaryTextColor,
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
                      const SizedBox(height: 14),

                      // UI 3 Kotak KPI Audit (Diperiksa, Susut, Surplus)
                      Row(
                        children: [
                          _AuditKpiTile(
                            count: '${session.totalChecked}',
                            label: 'Item Diperiksa',
                            bg: const Color(0xFFEFF6FF),
                            fg: const Color(0xFF1D4ED8),
                          ),
                          const SizedBox(width: 8),
                          _AuditKpiTile(
                            count: '${session.shrinkageItemsCount}',
                            label: 'Item Susut',
                            bg: const Color(0xFFFEF2F2),
                            fg: const Color(0xFFDC2626),
                          ),
                          const SizedBox(width: 8),
                          _AuditKpiTile(
                            count: '${session.surplusItemsCount}',
                            label: 'Item Surplus',
                            bg: const Color(0xFFECFDF5),
                            fg: const Color(0xFF059669),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      // UI Tabel Daftar Hasil Audit
                      Text(
                        'Daftar Hasil Audit',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: theme.borderColor),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: theme.backgroundColor,
                                borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(11)),
                              ),
                              child: Row(
                                children: [
                                  _TableHead('#', flex: 1),
                                  _TableHead('PRODUK', flex: 5),
                                  _TableHead('SISTEM',
                                      flex: 2, align: TextAlign.center),
                                  _TableHead('FISIK',
                                      flex: 2, align: TextAlign.center),
                                  _TableHead('SELISIH',
                                      flex: 4, align: TextAlign.right),
                                ],
                              ),
                            ),
                            ...List.generate(session.items.length, (i) {
                              final item = session.items[i];
                              final diff = item.diff;
                              final diffText = diff > 0
                                  ? '+$diff (Surplus)'
                                  : diff < 0
                                      ? '$diff (Susut)'
                                      : '0 (Sesuai)';
                              final diffColor = diff > 0
                                  ? const Color(0xFF059669)
                                  : diff < 0
                                      ? const Color(0xFFDC2626)
                                      : theme.secondaryTextColor;
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 9),
                                decoration: BoxDecoration(
                                  border: Border(
                                      top: BorderSide(color: theme.borderColor)),
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text('${i + 1}',
                                          style: TextStyle(
                                              fontSize: 11.5,
                                              color: theme.textColor)),
                                    ),
                                    Expanded(
                                      flex: 5,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(item.productName,
                                              style: TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w700,
                                                  color: theme.textColor)),
                                          Text('SKU: ${item.sku}',
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  color: theme
                                                      .secondaryTextColor)),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text('${item.systemQty}',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: theme.textColor)),
                                    ),
                                    Expanded(
                                      flex: 2,
                                      child: Text('${item.physicalQty}',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: theme.textColor)),
                                    ),
                                    Expanded(
                                      flex: 4,
                                      child: Text(diffText,
                                          textAlign: TextAlign.right,
                                          style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: diffColor)),
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // UI Card Metadata Berita Acara Opname
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: theme.backgroundColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: _AuditMeta(
                                      'Tanggal Selesai', session.completedAt),
                                ),
                                Expanded(
                                  child:
                                      _AuditMeta('Pemeriksa', session.officer),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            _AuditMeta('Lokasi Audit', session.location),
                            const SizedBox(height: 8),
                            _AuditMeta(
                              'Catatan',
                              session.note.isEmpty ? '-' : session.note,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // UI Tombol Bawah Modal Detail Opname
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => Navigator.of(dialogCtx).pop(),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: theme.textColor,
                                side: BorderSide(color: theme.borderColor),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('Tutup',
                                  style: TextStyle(fontWeight: FontWeight.w700)),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                Navigator.of(dialogCtx).pop();
                                Get.snackbar(
                                  'Cetak PDF (BA)',
                                  'Demo UI: Mengunduh Berita Acara ${session.code}.',
                                  snackPosition: SnackPosition.BOTTOM,
                                  margin: const EdgeInsets.all(16),
                                );
                              },
                              icon: const Icon(Icons.print_outlined, size: 16),
                              label: const Text('Cetak PDF (BA)',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0E5C49),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.35),
    );
  }
}

class _OpnameLabel extends StatelessWidget {
  final String text;
  const _OpnameLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w700,
        color: ThemeService.to.textColor,
      ),
    );
  }
}

class _OpnameDropdownField extends StatelessWidget {
  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const _OpnameDropdownField({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _OpnameLabel(label),
        const SizedBox(height: 6),
        Container(
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: theme.borderColor),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: Icon(Icons.keyboard_arrow_down_rounded,
                  color: theme.textColor),
              style: TextStyle(fontSize: 13, color: theme.textColor),
              items: options
                  .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                  .toList(),
              onChanged: (v) {
                if (v != null) onChanged(v);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _AuditKpiTile extends StatelessWidget {
  final String count;
  final String label;
  final Color bg;
  final Color fg;

  const _AuditKpiTile({
    required this.count,
    required this.label,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              count,
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w800, color: fg),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 10.5, fontWeight: FontWeight.w700, color: fg),
            ),
          ],
        ),
      ),
    );
  }
}

class _TableHead extends StatelessWidget {
  final String text;
  final int flex;
  final TextAlign align;
  const _TableHead(this.text, {this.flex = 1, this.align = TextAlign.left});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        textAlign: align,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: ThemeService.to.secondaryTextColor,
        ),
      ),
    );
  }
}

class _AuditMeta extends StatelessWidget {
  final String label;
  final String value;
  const _AuditMeta(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontSize: 10.5, color: theme.secondaryTextColor)),
        const SizedBox(height: 2),
        Text(value,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: theme.textColor)),
      ],
    );
  }
}
