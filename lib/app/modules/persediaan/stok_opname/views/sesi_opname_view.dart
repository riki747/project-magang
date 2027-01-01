import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/stok_opname_controller.dart';

/// ============================================================================
/// SESI PERHITUNGAN STOK VIEW - Sub-Modul Stok Opname (StockMaster WMS)
/// ============================================================================
/// Halaman input stok fisik real-time terhadap stok sistem:
/// - Menampilkan lokasi target di AppBar & chip filter aktif (tanggal, kategori, merek)
/// - Setiap item menyediakan stepper `- [Qty Fisik] +` dan badge selisih live:
///   `↑ Surplus +N` (biru), `↓ Susut -N` (merah), atau `✓ Sesuai` (hijau).
/// - Sticky bottom bar menampilkan total item terhitung + selisih total serta
///   tombol `Selesaikan & Sesuaikan`.
/// ============================================================================
class SesiOpnameView extends GetView<StokOpnameController> {
  const SesiOpnameView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final session =
          controller.activeSession.value ?? controller.sessions.first;
      final items = controller.filteredSessionItems;
      final netDiff = session.totalNetDiff;
      final netText = netDiff > 0
          ? 'Selisih: +$netDiff Pcs (Surplus)'
          : netDiff < 0
              ? 'Selisih: $netDiff Pcs (Susut)'
              : 'Semua Sesuai';

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Sesi Perhitungan Stok + Pill Lokasi Target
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
                'Sesi Perhitungan Stok',
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                  color: theme.textColor,
                ),
              ),
              Text(
                'Sesuaikan stok fisik dengan sistem',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: theme.secondaryTextColor,
                ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: WmsStatusPill(
                  label: session.location,
                  bg: const Color(0xFFDFF5EC),
                  fg: const Color(0xFF0D7A5F),
                  icon: Icons.storefront_outlined,
                ),
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            // UI Search Bar & 3 Pill Parameter Sesi Aktif
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WmsSearchBox(
                    hint: 'Cari nama produk, SKU, atau merek...',
                    onChanged: (v) => controller.countSearch.value = v,
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _FilterTagPill(
                            Icons.calendar_today_outlined, session.date),
                        const SizedBox(width: 8),
                        _FilterTagPill(Icons.inventory_2_outlined,
                            session.categoryFilter),
                        const SizedBox(width: 8),
                        _FilterTagPill(
                            Icons.sell_outlined, session.brandFilter),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // UI Daftar Produk yang Dihitung (Isar `stock_opname_items`)
            Expanded(
              child: items.isEmpty
                  ? Center(
                      child: Text(
                        'Tidak ada produk sesuai filter.',
                        style: TextStyle(
                            fontSize: 13, color: theme.secondaryTextColor),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                      itemCount: items.length,
                      itemBuilder: (_, i) {
                        final item = items[i];
                        final diff = item.diff;

                        final (badgeLabel, badgeBg, badgeFg, badgeIcon) =
                            diff > 0
                                ? (
                                    'Surplus +$diff',
                                    const Color(0xFFDBEAFE),
                                    const Color(0xFF1D4ED8),
                                    Icons.arrow_upward_rounded,
                                  )
                                : diff < 0
                                    ? (
                                        'Susut $diff',
                                        const Color(0xFFFBE0E0),
                                        const Color(0xFFC5221F),
                                        Icons.arrow_downward_rounded,
                                      )
                                    : (
                                        'Sesuai',
                                        const Color(0xFF0E8A68),
                                        Colors.white,
                                        Icons.check_circle_outline_rounded,
                                      );

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          // UI Card Item Perhitungan Stok Opname
                          child: WmsCard(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE6F4EE),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Icon(
                                        Icons.inventory_2_outlined,
                                        color: Color(0xFF0E7C61),
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.productName,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w800,
                                              color: theme.textColor,
                                            ),
                                          ),
                                          Text(
                                            item.sku,
                                            style: TextStyle(
                                              fontSize: 11.5,
                                              color: theme.secondaryTextColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // UI Pill Selisih Real-Time (Surplus / Susut / Sesuai)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: badgeBg,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(badgeIcon,
                                              size: 12.5, color: badgeFg),
                                          const SizedBox(width: 4),
                                          Text(
                                            badgeLabel,
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w700,
                                              color: badgeFg,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Icon(Icons.storefront_outlined,
                                        size: 13,
                                        color: theme.secondaryTextColor),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        '${item.location}  •  ${item.category}  •  ${item.brand}',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: theme.secondaryTextColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Text(
                                      'STOK SISTEM: ',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        color: theme.secondaryTextColor,
                                      ),
                                    ),
                                    Text(
                                      '${item.systemQty} ${item.unit}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: theme.textColor,
                                      ),
                                    ),
                                    const Spacer(),
                                    Text(
                                      'STOK FISIK:',
                                      style: TextStyle(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                        color: theme.secondaryTextColor,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    _QtyStepperBtn(
                                      icon: Icons.remove_rounded,
                                      onTap: (session.isCompleted ||
                                              controller.isSubmitting.value)
                                          ? () {}
                                          : () =>
                                              controller.updateItemPhysicalQty(
                                                  item, item.physicalQty - 1),
                                    ),
                                    const SizedBox(width: 5),
                                    Container(
                                      constraints:
                                          const BoxConstraints(minWidth: 56),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE6F4EE),
                                        borderRadius: BorderRadius.circular(8),
                                        border: Border.all(
                                            color: const Color(0xFF9CD4BF)),
                                      ),
                                      child: Text(
                                        '${item.physicalQty} ${item.unit}',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF0E5C49),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 5),
                                    _QtyStepperBtn(
                                      icon: Icons.add_rounded,
                                      onTap: (session.isCompleted ||
                                              controller.isSubmitting.value)
                                          ? () {}
                                          : () =>
                                              controller.updateItemPhysicalQty(
                                                  item, item.physicalQty + 1),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),

        // UI Sticky Bottom Bar: Ringkasan Terhitung & Tombol Selesaikan & Sesuaikan
        bottomNavigationBar: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
            decoration: BoxDecoration(
              color: theme.cardColor,
              border: Border(top: BorderSide(color: theme.borderColor)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${session.totalChecked} item terhitung',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor,
                        ),
                      ),
                      Text(
                        netText,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: netDiff > 0
                              ? const Color(0xFF0D7A5F)
                              : netDiff < 0
                                  ? const Color(0xFFC5221F)
                                  : theme.secondaryTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: (controller.isSubmitting.value ||
                          session.isCompleted)
                      ? null
                      : controller.completeActiveSession,
                  icon: controller.isSubmitting.value
                      ? const SizedBox(
                          width: 15,
                          height: 15,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Icon(
                          session.isCompleted
                              ? Icons.verified_rounded
                              : Icons.check_rounded,
                          size: 17,
                        ),
                  label: Text(
                    controller.isSubmitting.value
                        ? 'Menyimpan...'
                        : session.isCompleted
                            ? 'Sudah Selesai'
                            : 'Selesaikan & Sesuaikan',
                    style: const TextStyle(
                        fontSize: 12.5, fontWeight: FontWeight.w700),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0E5C49),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(11)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _FilterTagPill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FilterTagPill(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: theme.borderColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: theme.secondaryTextColor),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(fontSize: 11.5, color: theme.textColor)),
        ],
      ),
    );
  }
}

class _QtyStepperBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyStepperBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.borderColor),
        ),
        child: Icon(icon, size: 16, color: theme.textColor),
      ),
    );
  }
}
