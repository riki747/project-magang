import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/custom_nav.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/laporan_stok_controller.dart';

/// ============================================================================
/// LAPORAN STOK VIEW - Sub-Modul Persediaan (StockMaster WMS)
/// ============================================================================
/// Memuat 2 tab analitik gudang:
/// - Tab 0 [Umur Persediaan]   : Ringkasan Total SKU/Kuantitas/Stok Mengendap
///                               (>90 hari, tanpa nilai Rupiah) & grid umur
///                               0-30, 31-60, 61-90, dan >90 hari.
/// - Tab 1 [Pergerakan Barang] : Ringkasan Saldo Awal/Akhir & mutasi masuk/keluar.
///
/// Menekan "Lihat Kartu Stok >" membuka Bottom Sheet **Buku Mutasi Kronologis**
/// berisi info produk & rak, ringkasan periode, histori transaksi kronologis,
/// saldo berjalan, dan nama petugas audit.
/// ============================================================================
class LaporanStokView extends GetView<LaporanStokController> {
  const LaporanStokView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final tab = controller.activeTab.value;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Laporan & Kartu Stok + Tombol Ekspor
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Laporan & Kartu Stok',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              tooltip: 'Ekspor Laporan',
              icon: Icon(Icons.download_rounded, color: theme.primaryColor),
              onPressed: controller.exportReportPreview,
            ),
          ],
        ),
        body: Column(
          children: [
            // UI 2-Tab Bar: Umur Persediaan | Pergerakan Barang
            Container(
              color: theme.headerColor,
              child: Row(
                children: [
                  _TabHeaderBtn(
                    label: 'Umur Persediaan',
                    active: tab == 0,
                    onTap: () {
                      debugPrint('[LaporanStokView][BUTTON] Pindah tab -> Umur Persediaan');
                      controller.activeTab.value = 0;
                    },
                  ),
                  _TabHeaderBtn(
                    label: 'Pergerakan Barang',
                    active: tab == 1,
                    onTap: () {
                      debugPrint('[LaporanStokView][BUTTON] Pindah tab -> Pergerakan Barang');
                      controller.activeTab.value = 1;
                    },
                  ),
                ],
              ),
            ),

            // UI Konten Tab Aktif
            Expanded(
              child: tab == 0
                  ? _UmurPersediaanTab(
                      onOpenKartuStok: (item) async {
                        final detail =
                            await controller.buildKartuStokFromAging(item);
                        if (context.mounted) {
                          _showKartuStokSheet(context, detail);
                        }
                      },
                    )
                  : _PergerakanBarangTab(
                      onOpenKartuStok: (item) async {
                        final detail =
                            await controller.buildKartuStokFromMovement(item);
                        if (context.mounted) {
                          _showKartuStokSheet(context, detail);
                        }
                      },
                    ),
            ),
          ],
        ),
        // UI Bottom Navigation Bar (Parent Tab index 2 = Persediaan)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 2),
      );
    });
  }

  /// UI Modal Bottom Sheet Buku Mutasi Kronologis (Kartu Stok Produk)
  void _showKartuStokSheet(BuildContext context, KartuStokDetailData data) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
        child: _KartuStokSheet(
          data: data,
          onClose: () => Navigator.of(sheetCtx).pop(),
        ),
      ),
    );
  }
}

class _TabHeaderBtn extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _TabHeaderBtn({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: active ? const Color(0xFF0E5C49) : theme.borderColor,
                width: active ? 2.5 : 1,
              ),
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: active ? FontWeight.w800 : FontWeight.w500,
              color:
                  active ? const Color(0xFF0E5C49) : theme.secondaryTextColor,
            ),
          ),
        ),
      ),
    );
  }
}

/// ============================================================================
/// TAB 0: UMUR PERSEDIAAN
/// ============================================================================
class _UmurPersediaanTab extends GetView<LaporanStokController> {
  final ValueChanged<UmurPersediaanItem> onOpenKartuStok;
  const _UmurPersediaanTab({required this.onOpenKartuStok});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final list = controller.filteredAgingItems;

      return RefreshIndicator(
        color: const Color(0xFF0E7C61),
        onRefresh: controller.refreshReports,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            Text(
              'Lacak masa simpan barang dan identifikasi stok mengendap',
              style: TextStyle(fontSize: 12, color: theme.secondaryTextColor),
            ),
            const SizedBox(height: 10),

            // UI 3 Kartu KPI Umur Persediaan (Total SKU, Kuantitas, Stok Mengendap >90 Hari - tanpa Rupiah)
            Row(
              children: [
                _ReportKpiCard(
                  label: 'Total SKU',
                  labelColor: const Color(0xFF1D4ED8),
                  value: '${controller.agingTotalSku}',
                  caption: 'Item elektronik',
                ),
                const SizedBox(width: 8),
                _ReportKpiCard(
                  label: 'Total Kuantitas',
                  labelColor: const Color(0xFF0E7C61),
                  value: '${controller.agingTotalQty}',
                  caption: 'Unit tersimpan',
                ),
                const SizedBox(width: 8),
                _ReportKpiCard(
                  label: 'Stok Mengendap',
                  labelColor: const Color(0xFFC5221F),
                  value: '${controller.agingStagnantSkuCount} SKU',
                  caption: '> 90 Hari',
                ),
              ],
            ),
          const SizedBox(height: 12),

          // UI Search & Filter Lokasi / Kategori (aman untuk layar HP sempit)
          Row(
            children: [
              Expanded(
                flex: 4,
                child: WmsSearchBox(
                  hint: 'Cari produk / SKU...',
                  onChanged: (v) => controller.agingSearch.value = v,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                flex: 3,
                child: _CompactDropdown(
                  value: controller.agingLocation.value,
                  items: LaporanStokController.locationOptions,
                  onChanged: (v) {
                    if (v != null) controller.agingLocation.value = v;
                  },
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                flex: 3,
                child: _CompactDropdown(
                  value: controller.agingCategory.value,
                  items: LaporanStokController.categoryOptions,
                  onChanged: (v) {
                    if (v != null) controller.agingCategory.value = v;
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // UI Daftar Kartu Umur Persediaan per Produk
          ...list.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () => onOpenKartuStok(item),
                  borderRadius: BorderRadius.circular(14),
                  child: WmsCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                      color: theme.textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${item.sku} • ${item.category}',
                                    style: TextStyle(
                                        fontSize: 11.5,
                                        color: theme.secondaryTextColor),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'Total: ${item.totalQtyLabel}',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: theme.textColor,
                                  ),
                                ),
                                Text(
                                  item.totalValueLabel,
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF0E7C61),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // UI Grid 2x2 Rentang Umur Barang (0-30, 31-60, 61-90, >90 Hari)
                        Row(
                          children: [
                            _AgeBox(
                              title: '0-30 HARI',
                              bucket: item.age0to30,
                              highlightGreen: true,
                            ),
                            const SizedBox(width: 8),
                            _AgeBox(
                              title: '31-60 HARI',
                              bucket: item.age31to60,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _AgeBox(
                              title: '61-90 HARI',
                              bucket: item.age61to90,
                            ),
                            const SizedBox(width: 8),
                            _AgeBox(
                              title: '> 90 HARI (MENGENDAP)',
                              bucket: item.ageOver90,
                              dangerStyle: true,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // UI Footer Kartu: Terakhir Update & Tautan Lihat Kartu Stok
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.calendar_today_outlined,
                                    size: 13, color: theme.secondaryTextColor),
                                const SizedBox(width: 5),
                                Text(
                                  'Terakhir update: ${item.lastUpdate}',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: theme.secondaryTextColor),
                                ),
                              ],
                            ),
                            const Row(
                              children: [
                                Text(
                                  'Lihat Kartu Stok',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF0E7C61),
                                  ),
                                ),
                                Icon(Icons.chevron_right_rounded,
                                    size: 16, color: Color(0xFF0E7C61)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
    });
  }
}

/// ============================================================================
/// TAB 1: PERGERAKAN BARANG
/// ============================================================================
class _PergerakanBarangTab extends GetView<LaporanStokController> {
  final ValueChanged<PergerakanItem> onOpenKartuStok;
  const _PergerakanBarangTab({required this.onOpenKartuStok});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final list = controller.filteredMovementItems;

      return RefreshIndicator(
        color: const Color(0xFF0E7C61),
        onRefresh: controller.refreshReports,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          children: [
            Text(
              'Pergerakan stok per SKU: saldo awal, mutasi masuk, keluar, dan saldo akhir',
              style: TextStyle(fontSize: 12, color: theme.secondaryTextColor),
            ),
            const SizedBox(height: 10),

            // UI 3 Kartu KPI Pergerakan Barang
            Row(
              children: [
                _ReportKpiCard(
                  label: 'Total SKU',
                  labelColor: const Color(0xFF1D4ED8),
                  value: '${controller.movementTotalSku}',
                  caption: 'Item terdaftar',
                ),
                const SizedBox(width: 8),
                _ReportKpiCard(
                  label: 'Saldo Awal',
                  labelColor: const Color(0xFF0E7C61),
                  value: '${controller.movementTotalStart} Unit',
                  caption: 'Awal periode',
                ),
                const SizedBox(width: 8),
                _ReportKpiCard(
                  label: 'Saldo Akhir',
                  labelColor: const Color(0xFF0E7C61),
                  value: '${controller.movementTotalEnd} Unit',
                  caption: 'Akhir periode',
                ),
              ],
            ),
          const SizedBox(height: 12),

          // UI Search, Periode & Tombol Filter (aman di layar sempit)
          Row(
            children: [
              Expanded(
                flex: 5,
                child: WmsSearchBox(
                  hint: 'Cari produk / SKU...',
                  onChanged: (v) => controller.moveSearch.value = v,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                flex: 4,
                child: _CompactDropdown(
                  value: controller.movePeriod.value,
                  items: LaporanStokController.periodOptions,
                  onChanged: (v) {
                    if (v != null) controller.movePeriod.value = v;
                  },
                ),
              ),
              const SizedBox(width: 6),
              Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.borderColor),
                ),
                child: Row(
                  children: [
                    Icon(Icons.filter_list_rounded,
                        size: 16, color: theme.textColor),
                    const SizedBox(width: 4),
                    Text('Filter',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: theme.textColor)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // UI Daftar Kartu Pergerakan Barang per SKU
          ...list.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: InkWell(
                  onTap: () => onOpenKartuStok(item),
                  borderRadius: BorderRadius.circular(14),
                  child: WmsCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w800,
                                      color: theme.textColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${item.sku} • Unit: ${item.unit}',
                                    style: TextStyle(
                                        fontSize: 11.5,
                                        color: theme.secondaryTextColor),
                                  ),
                                ],
                              ),
                            ),
                            WmsStatusPill(
                              label: item.unit,
                              bg: theme.backgroundColor,
                              fg: theme.secondaryTextColor,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        // UI Bar Saldo Awal <-> Saldo Akhir
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 7),
                          decoration: BoxDecoration(
                            color: theme.backgroundColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Saldo Awal: ${item.startBalance}',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: theme.textColor)),
                              Text('Saldo Akhir: ${item.endBalance}',
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: theme.textColor)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),

                        // UI 2 Kotak Rincian Barang Masuk (Hijau) & Barang Keluar (Merah)
                        Row(
                          children: [
                            Expanded(
                              child: _InOutBox(
                                title: 'BARANG MASUK',
                                bg: theme.isDarkMode
                                    ? const Color(0xFF172D26)
                                    : const Color(0xFFE6F4EE),
                                accent: const Color(0xFF0E7C61),
                                rows: [
                                  ('Beli', item.inBuy),
                                  ('Retur Jual', item.inReturnSell),
                                  ('Transfer', item.inTransfer),
                                  ('Penyesuaian', item.inAdjust),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _InOutBox(
                                title: 'BARANG KELUAR',
                                bg: theme.isDarkMode
                                    ? const Color(0xFF2B1818)
                                    : const Color(0xFFFDF2F2),
                                accent: const Color(0xFFC5221F),
                                rows: [
                                  ('Retur Beli', item.outReturnBuy),
                                  ('Jual', item.outSell),
                                  ('Transfer', item.outTransfer),
                                  ('Penyesuaian', item.outAdjust),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.history_rounded,
                                    size: 14, color: theme.secondaryTextColor),
                                const SizedBox(width: 5),
                                Text(
                                  'Mutasi terakhir: ${item.lastMutation}',
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: theme.secondaryTextColor),
                                ),
                              ],
                            ),
                            const Row(
                              children: [
                                Text(
                                  'Lihat Kartu Stok',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF0E7C61),
                                  ),
                                ),
                                Icon(Icons.chevron_right_rounded,
                                    size: 16, color: Color(0xFF0E7C61)),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              )),
        ],
      ),
    );
    });
  }
}

/// ============================================================================
/// BOTTOM SHEET DETAIL KARTU STOK (BUKU MUTASI KRONOLOGIS AUDIT)
/// ============================================================================
class _KartuStokSheet extends StatelessWidget {
  final KartuStokDetailData data;
  final VoidCallback onClose;

  const _KartuStokSheet({required this.data, required this.onClose});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      constraints:
          BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.86),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 10),
            Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                  color: theme.borderColor,
                  borderRadius: BorderRadius.circular(4)),
            ),

            // UI Header Kartu Stok
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 14, 10),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Kartu Stok Produk',
                            style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor)),
                        Text('Buku Mutasi Kronologis • Audit Gudang',
                            style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor)),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: onClose,
                    icon: Icon(Icons.close_rounded, color: theme.textColor),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: theme.borderColor),

            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // UI Informasi Produk & Nomor Rak Penyimpanan
                    WmsCard(
                      color: theme.backgroundColor,
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(data.name,
                                    style: TextStyle(
                                        fontSize: 14.5,
                                        fontWeight: FontWeight.w800,
                                        color: theme.textColor)),
                                const SizedBox(height: 2),
                                Text('${data.sku} • ${data.category}',
                                    style: TextStyle(
                                        fontSize: 11.5,
                                        color: theme.secondaryTextColor)),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.shelves,
                                        size: 13, color: Color(0xFF0E7C61)),
                                    const SizedBox(width: 4),
                                    Text(data.rack,
                                        style: TextStyle(
                                            fontSize: 11.5,
                                            fontWeight: FontWeight.w600,
                                            color: theme.textColor)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          WmsStatusPill(
                            label: '${data.endBalance} ${data.unit}',
                            bg: const Color(0xFF0E5C49),
                            fg: Colors.white,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // UI Ringkasan Periode: Saldo Awal, Masuk (+), Keluar (-), Saldo Akhir
                    Row(
                      children: [
                        _PeriodBox('Saldo Awal', '${data.startBalance}',
                            theme.textColor),
                        const SizedBox(width: 6),
                        _PeriodBox('Masuk (+)', '+${data.totalIn}',
                            const Color(0xFF0E7C61)),
                        const SizedBox(width: 6),
                        _PeriodBox('Keluar (-)', '-${data.totalOut}',
                            const Color(0xFFC5221F)),
                        const SizedBox(width: 6),
                        _PeriodBox('Saldo Akhir', '${data.endBalance}',
                            const Color(0xFF0E5C49)),
                      ],
                    ),
                    const SizedBox(height: 16),

                    const WmsSectionTitle(
                      title: 'Histori Transaksi Kronologis',
                      accentColor: Color(0xFF0E5C49),
                    ),
                    const SizedBox(height: 10),

                    // UI Daftar Mutasi Baris demi Baris (Tanggal, Dokumen, Kuantitas, Saldo Berjalan, Petugas)
                    ...data.entries.map((e) {
                      final isIn = e.delta >= 0;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: WmsCard(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(e.dateTime,
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: theme.secondaryTextColor)),
                                  WmsStatusPill(
                                    label:
                                        '${isIn ? '+' : ''}${e.delta} ${data.unit}',
                                    bg: isIn
                                        ? const Color(0xFFDFF5EC)
                                        : const Color(0xFFFBE0E0),
                                    fg: isIn
                                        ? const Color(0xFF0D7A5F)
                                        : const Color(0xFFC5221F),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text('${e.docNumber} • ${e.mutationType}',
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                      color: theme.textColor)),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                      'Saldo Berjalan: ${e.runningBalance} ${data.unit}',
                                      style: TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                          color: theme.textColor)),
                                  Text('Petugas: ${e.officer}',
                                      style: TextStyle(
                                          fontSize: 11,
                                          color: theme.secondaryTextColor)),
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
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(18, 6, 18, 14),
              child: SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: onClose,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0E5C49),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Tutup',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PeriodBox extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;
  const _PeriodBox(this.label, this.value, this.valueColor);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Expanded(
      child: WmsCard(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
        child: Column(
          children: [
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    TextStyle(fontSize: 10, color: theme.secondaryTextColor)),
            const SizedBox(height: 3),
            Text(value,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: valueColor)),
          ],
        ),
      ),
    );
  }
}

class _ReportKpiCard extends StatelessWidget {
  final String label;
  final Color labelColor;
  final String value;
  final String caption;

  const _ReportKpiCard({
    required this.label,
    required this.labelColor,
    required this.value,
    required this.caption,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Expanded(
      child: WmsCard(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: labelColor)),
            const SizedBox(height: 4),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(value,
                  style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: theme.textColor)),
            ),
            const SizedBox(height: 2),
            Text(caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    TextStyle(fontSize: 10, color: theme.secondaryTextColor)),
          ],
        ),
      ),
    );
  }
}

class _AgeBox extends StatelessWidget {
  final String title;
  final AgingBucket bucket;
  final bool highlightGreen;
  final bool dangerStyle;

  const _AgeBox({
    required this.title,
    required this.bucket,
    this.highlightGreen = false,
    this.dangerStyle = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final hasValue = bucket.qtyLabel != '-';
    final bg = dangerStyle
        ? (theme.isDarkMode ? const Color(0xFF2B1818) : const Color(0xFFFDF2F2))
        : (highlightGreen && hasValue
            ? (theme.isDarkMode
                ? const Color(0xFF172D26)
                : const Color(0xFFE6F4EE))
            : theme.backgroundColor);

    final titleColor = dangerStyle
        ? const Color(0xFFC5221F)
        : (highlightGreen && hasValue
            ? const Color(0xFF0E7C61)
            : theme.secondaryTextColor);

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: dangerStyle
                ? const Color(0xFFF3CECE)
                : (highlightGreen && hasValue
                    ? const Color(0xFFBCE3D4)
                    : theme.borderColor),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: titleColor)),
            const SizedBox(height: 3),
            Text('QTY: ${bucket.qtyLabel}',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: hasValue && highlightGreen
                        ? const Color(0xFF0E7C61)
                        : theme.secondaryTextColor)),
            Text('STATUS: ${bucket.statusLabel}',
                style: TextStyle(
                    fontSize: 10.5,
                    color: hasValue
                        ? theme.textColor
                        : theme.secondaryTextColor)),
          ],
        ),
      ),
    );
  }
}

class _InOutBox extends StatelessWidget {
  final String title;
  final Color bg;
  final Color accent;
  final List<(String, int)> rows;

  const _InOutBox({
    required this.title,
    required this.bg,
    required this.accent,
    required this.rows,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: 10.5, fontWeight: FontWeight.w800, color: accent)),
          const SizedBox(height: 6),
          ...rows.map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(r.$1,
                        style: TextStyle(
                            fontSize: 11, color: theme.secondaryTextColor)),
                    Text('${r.$2}',
                        style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: accent)),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _CompactDropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _CompactDropdown({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.borderColor),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down_rounded,
              size: 16, color: theme.textColor),
          style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: theme.textColor),
          items: items
              .map((e) => DropdownMenuItem(
                    value: e,
                    child: Text(e, overflow: TextOverflow.ellipsis),
                  ))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
