import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../widgets/custom_nav.dart';
import '../../../widgets/wms_ui.dart';
import '../../theme/theme_service.dart';
import '../controllers/aktivitas_controller.dart';
import '../siklus_pembelian/controllers/siklus_pembelian_controller.dart';
import '../siklus_penjualan/controllers/siklus_penjualan_controller.dart';
import '../siklus_penjualan/views/sales_stepper.dart';

/// ============================================================================
/// AKTIVITAS VIEW - Parent Tab 1 (StockMaster WMS)
/// ============================================================================
/// Memuat 2 tab utama siklus operasional gudang:
/// 1. [Siklus Penjualan]: Faktur Menunggu Packing, Daftar Pengepakan, Surat Jalan
/// 2. [Siklus Pembelian]: Daftar PR (+ Buat PR) & 1 daftar Penerimaan Barang
///    (GRN) terpadu dengan filter chip status `Semua`, `Diterima`, `Dikoreksi`
///    (tanpa sub-tab Faktur Pembelian yang merupakan ranah Role Finance).
/// ============================================================================
class AktivitasView extends GetView<AktivitasController> {
  const AktivitasView({super.key});

  @override
  Widget build(BuildContext context) {
    final salesCtrl = Get.find<SiklusPenjualanController>();
    final purchaseCtrl = Get.find<SiklusPembelianController>();
    return Obx(() {
      final theme = ThemeService.to;
      final isSalesCycle = controller.mainCycleTab.value == 0;

      return SalesLoadingOverlay(
        isLoading: salesCtrl.isActionLoading.value ||
            purchaseCtrl.isActionLoading.value,
        child: Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Aktivitas Gudang
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          title: Text(
            'Aktivitas Gudang',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
          actions: const [
            // UI Lonceng Notifikasi Gudang (selaras dengan Home: iconSize 26 & badge angka)
            Padding(
              padding: EdgeInsets.only(right: 8),
              child: WmsNotifBellButton(iconSize: 26),
            ),
          ],
        ),
        body: Column(
          children: [
            // UI Segmented Switch Tab Utama: Siklus Penjualan <-> Siklus Pembelian
            Container(
              color: theme.headerColor,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: theme.isDarkMode
                      ? const Color(0xFF1F302B)
                      : const Color(0xFFE7EFEC),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _MainCycleTabBtn(
                      label: 'Siklus Penjualan',
                      active: isSalesCycle,
                      onTap: () => controller.mainCycleTab.value = 0,
                    ),
                    _MainCycleTabBtn(
                      label: 'Siklus Pembelian',
                      active: !isSalesCycle,
                      onTap: () => controller.mainCycleTab.value = 1,
                    ),
                  ],
                ),
              ),
            ),
            // UI Konten Tab Aktif (Siklus Penjualan / Siklus Pembelian)
            Expanded(
              child: isSalesCycle
                  ? const _SiklusPenjualanBody()
                  : const _SiklusPembelianBody(),
            ),
          ],
        ),
        // UI Bottom Navigation Bar (Parent Tab index 1 = Aktivitas)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 1),
        ),
      );
    });
  }
}

/// UI Tombol Tab Utama (Siklus Penjualan / Siklus Pembelian)
class _MainCycleTabBtn extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _MainCycleTabBtn({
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
        borderRadius: BorderRadius.circular(9),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? const Color(0xFF0E5C49) : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: active ? Colors.white : theme.secondaryTextColor,
            ),
          ),
        ),
      ),
    );
  }
}

/// ============================================================================
/// KONTEN TAB 0: SIKLUS PENJUALAN (Packing & Surat Jalan)
/// ============================================================================
class _SiklusPenjualanBody extends GetView<AktivitasController> {
  const _SiklusPenjualanBody();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final q = controller.salesSearch.value.toLowerCase();
      final statusFilter = controller.salesStatusFilter.value;

      // Filter sederhana untuk demo UI pencarian & dropdown status
      final packings = controller.packingList.where((p) {
        final matchQ = q.isEmpty ||
            p.code.toLowerCase().contains(q) ||
            p.invoice.toLowerCase().contains(q);
        final matchS =
            statusFilter == 'Semua Status' || p.status == statusFilter;
        return matchQ && matchS;
      }).toList();

      final deliveries = controller.salesDeliveries.where((d) {
        final matchQ = q.isEmpty ||
            d.code.toLowerCase().contains(q) ||
            d.invoice.toLowerCase().contains(q);
        final matchS =
            statusFilter == 'Semua Status' || d.status == statusFilter;
        return matchQ && matchS;
      }).toList();

      return RefreshIndicator(
        color: const Color(0xFF0E7C61),
        onRefresh: controller.refreshSalesCycle,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          children: [
            // UI Search Bar & Dropdown Filter Status Siklus Penjualan
          Row(
            children: [
              Expanded(
                child: WmsSearchBox(
                  hint: 'Cari no. packing, faktur...',
                  onChanged: (v) => controller.salesSearch.value = v,
                ),
              ),
              const SizedBox(width: 10),
              // UI Container Dropdown Status
              Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.borderColor),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: statusFilter,
                    icon: Icon(Icons.keyboard_arrow_down_rounded,
                        size: 18, color: theme.textColor),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: theme.textColor,
                    ),
                    items: AktivitasController.statusFilterOptions
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) controller.salesStatusFilter.value = v;
                    },
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),

          // UI Section Faktur Menunggu Packing (Isar `sales_invoices`)
          const WmsSectionTitle(
            title: 'FAKTUR MENUNGGU PACKING',
            subtitle: 'Pilih faktur untuk memulai proses pengepakan.',
            accentColor: Color(0xFFD97706),
          ),
          const SizedBox(height: 10),
          ...controller.pendingPackingInvoices.map((inv) {
            final checked = controller.selectedInvoices.contains(inv.code);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              // UI Card Faktur Menunggu Packing (highlight amber untuk walk-in)
              child: WmsCard(
                color: inv.isWalkIn
                    ? (theme.isDarkMode
                        ? const Color(0xFF2B2216)
                        : const Color(0xFFFFF7EB))
                    : theme.cardColor,
                borderColor: inv.isWalkIn
                    ? (theme.isDarkMode
                        ? const Color(0xFF5C4321)
                        : const Color(0xFFF6DFBE))
                    : theme.borderColor,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: checked,
                          visualDensity: VisualDensity.compact,
                          activeColor: const Color(0xFFD97706),
                          onChanged: (_) =>
                              controller.toggleInvoiceSelect(inv.code),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                inv.code,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: theme.textColor,
                                ),
                              ),
                              Text(
                                inv.customer,
                                style: TextStyle(
                                    fontSize: 12, color: theme.textColor),
                              ),
                              Text(
                                inv.date,
                                style: TextStyle(
                                    fontSize: 11,
                                    color: theme.secondaryTextColor),
                              ),
                            ],
                          ),
                        ),
                        // UI Tombol Mulai Packing -> ProsesPengepakanView (Step 2)
                        ElevatedButton(
                          onPressed: () =>
                              Get.find<SiklusPenjualanController>()
                                  .startPacking(
                            invoice: inv.code,
                            customer: inv.customer,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD97706),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 9),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Mulai Packing',
                            style: TextStyle(
                                fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    if (inv.note.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const SizedBox(width: 12),
                          const Icon(Icons.info_outline_rounded,
                              size: 13, color: Color(0xFFB45309)),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              inv.note,
                              style: const TextStyle(
                                fontSize: 11,
                                fontStyle: FontStyle.italic,
                                color: Color(0xFFB45309),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 10),

          // UI Section Daftar Pengepakan (Isar/Supabase `packing_lists`)
          const WmsSectionTitle(
            title: 'DAFTAR PENGEPAKAN',
            accentColor: Color(0xFF0E5C49),
          ),
          const SizedBox(height: 10),
          ...packings.map((p) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                // UI Card Item Daftar Pengepakan
                child: WmsCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  p.code,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: theme.textColor,
                                  ),
                                ),
                                WmsStatusPill(
                                  label: p.status,
                                  bg: p.status == 'Menunggu'
                                      ? const Color(0xFFFEF3C7)
                                      : const Color(0xFFDFF5EC),
                                  fg: p.status == 'Menunggu'
                                      ? const Color(0xFFB45309)
                                      : const Color(0xFF0D7A5F),
                                ),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Faktur: ${p.invoice}',
                              style: TextStyle(
                                  fontSize: 11.5,
                                  color: theme.secondaryTextColor),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${p.officer}  •  ${p.koli}',
                              style: TextStyle(
                                  fontSize: 11.5,
                                  color: theme.secondaryTextColor),
                            ),
                            Text(
                              p.date,
                              style: TextStyle(
                                  fontSize: 11,
                                  color: theme.secondaryTextColor),
                            ),
                          ],
                        ),
                      ),
                      // UI Tombol Lihat Detail Packing -> DetailPengepakanView (Step 3)
                      _EyeActionBtn(
                        label: 'Lihat',
                        onTap: () => Get.find<SiklusPenjualanController>()
                            .openPackingDetail(
                          code: p.code,
                          invoice: p.invoice,
                          officer: p.officer,
                        ),
                      ),
                    ],
                  ),
                ),
              )),
          const SizedBox(height: 10),

          // UI Section Surat Jalan Penjualan (Isar/Supabase `delivery_orders`)
          const WmsSectionTitle(
            title: 'SURAT JALAN PENJUALAN',
            accentColor: Color(0xFF0E7C61),
          ),
          const SizedBox(height: 10),
          ...deliveries.map((sj) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                // UI Card Surat Jalan Penjualan
                child: WmsCard(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Wrap(
                              spacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  sj.code,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: theme.textColor,
                                  ),
                                ),
                                WmsStatusPill(
                                  label: sj.status,
                                  bg: sj.isConfirmed
                                      ? const Color(0xFFDFF5EC)
                                      : const Color(0xFFFEF3C7),
                                  fg: sj.isConfirmed
                                      ? const Color(0xFF0D7A5F)
                                      : const Color(0xFFB45309),
                                  icon: sj.isConfirmed
                                      ? Icons.check_box_rounded
                                      : null,
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(sj.invoice,
                                          style: TextStyle(
                                              fontSize: 11.5,
                                              color: theme.secondaryTextColor)),
                                      Text(sj.date,
                                          style: TextStyle(
                                              fontSize: 11,
                                              color: theme.secondaryTextColor)),
                                    ],
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(sj.courier,
                                          style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: theme.textColor)),
                                      Text(sj.receiver,
                                          style: TextStyle(
                                              fontSize: 11.5,
                                              color: theme.secondaryTextColor)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // UI Tombol Detail Surat Jalan -> DetailSuratJalanView (Step 4 POD)
                      _EyeActionBtn(
                        label: 'Detail',
                        onTap: () => Get.find<SiklusPenjualanController>()
                            .openDeliveryDetail(
                          sjCode: sj.code,
                          invoice: sj.invoice,
                          courier: sj.courier,
                          receiver: sj.receiver,
                        ),
                      ),
                    ],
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
/// KONTEN TAB 1: SIKLUS PEMBELIAN (PR & GRN Terpadu Khusus Role Gudang)
/// ============================================================================
/// Revisi Prototipe Demo:
/// - 2 sub-tab sebelumnya (`Penerimaan Gudang` & `Riwayat Penerimaan Faktur`)
///   disatukan menjadi 1 daftar GRN terpadu dengan chip status:
///   `Semua`, `Diterima`, dan `Dikoreksi`.
/// - Setiap kartu PR & GRN memiliki tombol `Detail >` menuju alur 4 langkah
///   ([BuatPrView] -> [DetailPrView] -> [BuatGrnView] -> [DetailGrnView]).
/// ============================================================================
class _SiklusPembelianBody extends StatelessWidget {
  const _SiklusPembelianBody();

  @override
  Widget build(BuildContext context) {
    final purchaseCtrl = Get.find<SiklusPembelianController>();

    return Obx(() {
      final theme = ThemeService.to;
      final prs = purchaseCtrl.purchaseRequests;
      final grnItems = purchaseCtrl.filteredGrnList;
      final activeFilter = purchaseCtrl.grnStatusFilter.value;

      return RefreshIndicator(
        color: const Color(0xFF0E7C61),
        onRefresh: purchaseCtrl.refreshPurchaseData,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
          children: [
            // UI Header Permintaan Pembelian (PR) + Tombol "+ Buat PR"
          WmsSectionTitle(
            title: 'Permintaan Pembelian (PR)',
            accentColor: const Color(0xFF0E5C49),
            trailing: _CompactEmeraldBtn(
              label: 'Buat PR',
              onPressed: () => purchaseCtrl.startNewPr(),
            ),
          ),
          const SizedBox(height: 10),

          // UI Daftar Kartu PR (Isar/Supabase `purchase_requests`)
          if (prs.isEmpty)
            WmsCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 18),
                child: Text(
                  'Belum ada Permintaan Pembelian (PR). Tekan + Buat PR untuk mengajukan restok ke pemasok.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: theme.secondaryTextColor,
                  ),
                ),
              ),
            )
          else
            ...prs.map((pr) {
            final (pillBg, pillFg) = pr.isApproved
                ? (const Color(0xFFDFF5EC), const Color(0xFF0D7A5F))
                : pr.status == 'Menunggu Persetujuan'
                    ? (const Color(0xFFFEF3C7), const Color(0xFFB45309))
                    : (const Color(0xFFE5E7EB), const Color(0xFF4B5563));

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              // UI Card Item Permintaan Pembelian (PR)
              child: WmsCard(
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => purchaseCtrl.openPrDetail(pr),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              pr.code,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                color: theme.textColor,
                              ),
                            ),
                          ),
                          WmsStatusPill(
                            label: pr.status,
                            bg: pillBg,
                            fg: pillFg,
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.calendar_today_outlined,
                              size: 13, color: theme.secondaryTextColor),
                          const SizedBox(width: 5),
                          Text(
                            pr.date,
                            style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor),
                          ),
                          Text('  •  ',
                              style:
                                  TextStyle(color: theme.secondaryTextColor)),
                          Icon(Icons.person_outline_rounded,
                              size: 14, color: theme.secondaryTextColor),
                          const SizedBox(width: 3),
                          Flexible(
                            child: Text(
                              pr.requester,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 11.5,
                                  color: theme.secondaryTextColor),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.apartment_rounded,
                              size: 13.5, color: theme.secondaryTextColor),
                          const SizedBox(width: 5),
                          Text(
                            pr.warehouse,
                            style: TextStyle(
                                fontSize: 11.5,
                                color: theme.secondaryTextColor),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              pr.summaryLabel,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: theme.textColor,
                              ),
                            ),
                          ),
                          const _DetailLinkText(),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 10),

          // UI Header Penerimaan Barang (GRN): diproses dari PR yang sudah Disetujui (PO)
          const WmsSectionTitle(
            title: 'Penerimaan Barang (GRN)',
            subtitle: 'Diproses melalui dokumen PR yang sudah Disetujui (PO).',
            accentColor: Color(0xFF0E5C49),
          ),
          const SizedBox(height: 10),

          // UI Filter Chip Status GRN Terpadu: Semua | Diterima | Dikoreksi
          // (Pengganti 2 sub-tab agar demo dosen lebih jelas & bebas ranah Finance)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  SiklusPembelianController.grnFilterChips.map((chipLabel) {
                final isSelected = activeFilter == chipLabel;
                final display = chipLabel == 'Semua'
                    ? 'Semua (${purchaseCtrl.grnList.length})'
                    : chipLabel;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => purchaseCtrl.grnStatusFilter.value = chipLabel,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF0E5C49)
                            : theme.cardColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF0E5C49)
                              : theme.borderColor,
                        ),
                      ),
                      child: Text(
                        display,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? Colors.white
                              : theme.secondaryTextColor,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 10),

          // UI Kolom Pencarian GRN (No. GRN, PO, Pemasok)
          WmsSearchBox(
            hint: 'Cari No. GRN, PO, Pemasok...',
            onChanged: (v) => purchaseCtrl.grnSearch.value = v,
          ),
          const SizedBox(height: 12),

          // UI Daftar Kartu GRN Terpadu (Isar/Supabase `goods_receipts`)
          if (grnItems.isEmpty)
            WmsCard(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: Column(
                  children: [
                    Icon(Icons.inventory_2_outlined,
                        size: 32, color: theme.secondaryTextColor),
                    const SizedBox(height: 8),
                    Text(
                      'Tidak ada data penerimaan barang sesuai filter.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: theme.secondaryTextColor,
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...grnItems.map((grn) {
              final isCorrected = grn.isCorrected;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                // UI Card Item Penerimaan Barang (GRN)
                child: WmsCard(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => purchaseCtrl.openGrnDetail(grn),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                grn.code,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: theme.textColor,
                                ),
                              ),
                            ),
                            WmsStatusPill(
                              label: grn.condition != 'Baik'
                                  ? '${grn.status} • ${grn.condition}'
                                  : grn.status,
                              bg: isCorrected || grn.condition != 'Baik'
                                  ? const Color(0xFFFEF3C7)
                                  : const Color(0xFFDFF5EC),
                              fg: isCorrected || grn.condition != 'Baik'
                                  ? const Color(0xFFB45309)
                                  : const Color(0xFF0D7A5F),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'PO: ${grn.poCode}',
                          style: TextStyle(
                              fontSize: 11.5, color: theme.secondaryTextColor),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 3,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            _GrnMetaItem(Icons.calendar_today_outlined, grn.date),
                            Text('•',
                                style: TextStyle(
                                    color: theme.secondaryTextColor)),
                            _GrnMetaItem(Icons.apartment_rounded, grn.warehouse),
                            Text('•',
                                style: TextStyle(
                                    color: theme.secondaryTextColor)),
                            _GrnMetaItem(
                                Icons.person_outline_rounded, grn.receiver),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.inventory_2_outlined,
                                size: 13.5, color: theme.secondaryTextColor),
                            const SizedBox(width: 5),
                            Expanded(
                              child: Text(
                                'Pemasok: ${grn.supplier}',
                                style: TextStyle(
                                    fontSize: 11.5,
                                    color: theme.secondaryTextColor),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                grn.summaryLabel,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: theme.textColor,
                                ),
                              ),
                            ),
                            const _DetailLinkText(),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
        ],
        ),
      );
    });
  }
}

/// UI Tombol Pill Hijau Tua "+ Buat PR"
class _CompactEmeraldBtn extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const _CompactEmeraldBtn({required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.add_rounded, size: 16),
      label: Text(
        label,
        style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF0E5C49),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

/// UI Tautan "Detail >" di kanan bawah kartu PR & GRN
class _DetailLinkText extends StatelessWidget {
  const _DetailLinkText();

  @override
  Widget build(BuildContext context) {
    final color = ThemeService.to.isDarkMode
        ? const Color(0xFF6EE7B7)
        : const Color(0xFF0E5C49);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Detail',
          style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w700, color: color),
        ),
        const SizedBox(width: 2),
        Icon(Icons.chevron_right_rounded, size: 16, color: color),
      ],
    );
  }
}

/// UI Potongan Metadata Ikon + Teks di kartu GRN
class _GrnMetaItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _GrnMetaItem(this.icon, this.text);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: theme.secondaryTextColor),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(fontSize: 11.5, color: theme.secondaryTextColor),
        ),
      ],
    );
  }
}

/// UI Tombol ikon mata + teks singkat (Lihat / Detail) di Siklus Penjualan
class _EyeActionBtn extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _EyeActionBtn({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.visibility_outlined,
                size: 20, color: theme.textColor),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: theme.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
