import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../routes/app_pages.dart';
import '../../../../widgets/custom_nav.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/tugas_wms_controller.dart';

/// ============================================================================
/// TUGAS WMS VIEW - Sub-Modul Beranda (StockMaster WMS)
/// ============================================================================
/// Role Gudang hanya mengeksekusi tugas dari Admin/Manager (tanpa tombol buat
/// tugas baru). Menyediakan filter status/tipe dan pintasan ke detail tugas:
/// - Bar filter status (`Semua Status`, `Menunggu`, `Sedang Diproses`, `Selesai`)
///   & filter tipe (`Semua Tipe`, `Transfer`, `Penyimpanan`), tombol `Filter` & `Ulang`
/// - Kartu tugas menampilkan kode tugas, badge tipe, prioritas, gudang, petugas,
///   ringkasan item, serta aksi:
///   - Status `Menunggu` / `Sedang Diproses` -> tombol `Proses Tugas >`
///   - Status `Selesai` / `Dibatalkan`     -> tombol `Detail`
///   (keduanya menuju [DetailTugasWmsView]).
/// ============================================================================
class TugasWmsView extends GetView<TugasWmsController> {
  const TugasWmsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final list = controller.filteredTasks;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Tugas WMS + Tombol Kembali & Pintasan Beranda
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
                'Tugas WMS',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: theme.textColor,
                ),
              ),
              Text(
                'Kelola tugas penyimpanan & transfer stok',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: theme.secondaryTextColor,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'Kembali ke Beranda',
              icon: Icon(Icons.home_outlined, color: theme.textColor),
              onPressed: () => Get.offAllNamed(Routes.HOME),
            ),
          ],
        ),
        body: Column(
          children: [
            // UI Bar Filter Status, Tipe, Filter & Reset Ulang
            Container(
              color: theme.headerColor,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _FilterDropdownChip(
                      value: controller.statusFilter.value,
                      options: TugasWmsController.statusOptions,
                      onChanged: (v) => controller.statusFilter.value = v,
                    ),
                    const SizedBox(width: 8),
                    _FilterDropdownChip(
                      value: controller.typeFilter.value,
                      options: TugasWmsController.typeOptions,
                      onChanged: (v) => controller.typeFilter.value = v,
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton.icon(
                      // Data sudah reaktif, tombol ini memberi umpan balik UI saat demo
                      onPressed: () => controller.tasks.refresh(),
                      icon: const Icon(Icons.filter_alt_outlined, size: 15),
                      label: const Text('Filter',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w700)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E5C49),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 9),
                        minimumSize: Size.zero,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton.icon(
                      onPressed: controller.resetFilters,
                      icon: Icon(Icons.refresh_rounded,
                          size: 15, color: theme.textColor),
                      label: Text('Ulang',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: theme.textColor)),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: theme.borderColor),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 9),
                        minimumSize: Size.zero,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // UI Daftar Kartu Tugas WMS + Pull-to-Refresh (Isar/Supabase `warehouse_tasks`)
            Expanded(
              child: RefreshIndicator(
                color: const Color(0xFF0E7C61),
                onRefresh: controller.refreshTasks,
                child: list.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: [
                          SizedBox(
                            height: 280,
                            child: Center(
                              child: Text(
                                'Tidak ada tugas WMS sesuai filter.',
                                style: TextStyle(
                                    fontSize: 13,
                                    color: theme.secondaryTextColor),
                              ),
                            ),
                          ),
                        ],
                      )
                    : ListView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                      itemCount: list.length,
                      itemBuilder: (_, i) {
                        final task = list[i];
                        final isDone = task.isCompleted;
                        final isCancelled = task.isCancelled;
                        final (statusBg, statusFg, statusIcon) = isDone
                            ? (
                                const Color(0xFFDFF5EC),
                                const Color(0xFF0D7A5F),
                                Icons.check_rounded,
                              )
                            : isCancelled
                                ? (
                                    const Color(0xFFFBE0E0),
                                    const Color(0xFFC5221F),
                                    Icons.close_rounded,
                                  )
                                : (
                                    const Color(0xFFFEF3C7),
                                    const Color(0xFFB45309),
                                    null,
                                  );

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          // UI Card Item Tugas WMS
                          child: WmsCard(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        task.code,
                                        style: TextStyle(
                                          fontSize: 14.5,
                                          fontWeight: FontWeight.w800,
                                          color: theme.textColor,
                                        ),
                                      ),
                                    ),
                                    WmsStatusPill(
                                      label: task.status,
                                      bg: statusBg,
                                      fg: statusFg,
                                      icon: statusIcon,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Wrap(
                                  spacing: 10,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    WmsStatusPill(
                                      label: task.type,
                                      bg: task.isTransfer
                                          ? const Color(0xFFDBEAFE)
                                          : const Color(0xFFDFF5EC),
                                      fg: task.isTransfer
                                          ? const Color(0xFF1D4ED8)
                                          : const Color(0xFF0D7A5F),
                                      icon: task.isTransfer
                                          ? Icons.swap_horiz_rounded
                                          : Icons.inventory_2_outlined,
                                    ),
                                    Text(
                                      'Prioritas: ${task.priority}',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: theme.secondaryTextColor,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 6,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          _TaskInfoRow(
                                              'Gudang:', task.warehouse),
                                          const SizedBox(height: 2),
                                          _TaskInfoRow('Ditugaskan kepada:',
                                              task.assignedTo),
                                          const SizedBox(height: 2),
                                          Text(
                                            'Dibuat: ${task.createdAt}',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: theme.secondaryTextColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      flex: 5,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Daftar Barang:',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: theme.secondaryTextColor,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            task.itemsSummary,
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                              color: theme.textColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Align(
                                  alignment: Alignment.centerRight,
                                  // UI Tombol Aksi Tugas -> DetailTugasWmsView
                                  child: (!isDone && !isCancelled)
                                      ? ElevatedButton.icon(
                                          onPressed: () =>
                                              controller.openTaskDetail(task),
                                          icon: const Icon(
                                              Icons.check_circle_outline,
                                              size: 15),
                                          label: const Text(
                                            'Proses Tugas  >',
                                            style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700),
                                          ),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xFF0E5C49),
                                            foregroundColor: Colors.white,
                                            elevation: 0,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 14, vertical: 8),
                                            minimumSize: Size.zero,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                          ),
                                        )
                                      : OutlinedButton.icon(
                                          onPressed: () =>
                                              controller.openTaskDetail(task),
                                          icon: const Icon(
                                              Icons.search_rounded,
                                              size: 15),
                                          label: const Text(
                                            'Detail',
                                            style: TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w700),
                                          ),
                                          style: OutlinedButton.styleFrom(
                                            foregroundColor: theme.textColor,
                                            side: BorderSide(
                                                color: theme.borderColor),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 14, vertical: 7),
                                            minimumSize: Size.zero,
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10)),
                                          ),
                                        ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: const CustomBottomNav(currentIndex: 0),
      );
    });
  }
}

class _FilterDropdownChip extends StatelessWidget {
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  const _FilterDropdownChip({
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Container(
      height: 36,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: theme.borderColor),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          icon: Icon(Icons.keyboard_arrow_down_rounded,
              size: 18, color: theme.textColor),
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: theme.textColor,
          ),
          items: options
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}

class _TaskInfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _TaskInfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return RichText(
      text: TextSpan(
        style: TextStyle(fontSize: 11.5, color: theme.secondaryTextColor),
        children: [
          TextSpan(text: '$label '),
          TextSpan(
            text: value,
            style:
                TextStyle(fontWeight: FontWeight.w700, color: theme.textColor),
          ),
        ],
      ),
    );
  }
}
