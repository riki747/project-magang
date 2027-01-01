import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/wms_ui.dart';
import '../../../aktivitas/siklus_penjualan/views/sales_stepper.dart';
import '../../../theme/theme_service.dart';
import '../controllers/tugas_wms_controller.dart';

/// ============================================================================
/// DETAIL TUGAS WMS VIEW - Sub-Modul Beranda (StockMaster WMS)
/// ============================================================================
/// Menampilkan dua kondisi tampilan otomatis sesuai status tugas:
/// 1. [Sedang Diproses] -> Tanggal target (DatePicker), tombol `Selesai!` &
///    `Batalkan Tugas`, panel `Scan Barcode` (`Konfirmasi Scanan`), tabel Item
///    Tugas dengan progres live, dan banner info `Tugas Dimulai`.
/// 2. [Selesai] -> Kemajuan 100%, tabel Item Tugas warna hijau, kartu
///    `INFORMASI TUGAS`, banner `Tugas Selesai`, dan bottom bar
///    `Cetak Label / Tugas` + `Kembali ke Daftar Tugas`.
///
/// Rencana Integrasi Database (Offline-First):
/// - Scan barcode mencari/validasi item di Isar `ProductItem` & `WmsTaskLine`
/// - Selesai memindahkan stok rak asal -> rak tujuan di `RackStock` +
///   `StockMovement` dan antre sinkronisasi Supabase (`warehouse_tasks`).
/// ============================================================================
class DetailTugasWmsView extends GetView<TugasWmsController> {
  const DetailTugasWmsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final task = controller.selectedTask.value ?? controller.tasks.first;
      final isDone = task.isCompleted;
      final isCancelled = task.isCancelled;
      final active = !isDone && !isCancelled;
      final busy =
          controller.isSubmitting.value || controller.isActionLoading.value;
      final unitLabel = task.items.isNotEmpty ? task.items.first.unit : 'Unit';

      return SalesLoadingOverlay(
        isLoading: controller.isActionLoading.value,
        child: Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Detail Tugas WMS
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Detail Tugas WMS',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w800,
              color: theme.textColor,
            ),
          ),
          actions: [
            if (isDone)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: OutlinedButton(
                  onPressed: () => Get.back(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.textColor,
                    side: BorderSide(color: theme.borderColor),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    minimumSize: Size.zero,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9)),
                  ),
                  child: const Text('Kembali',
                      style:
                          TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                ),
              ),
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            // UI Header Card Kode Tugas, Tipe & Tombol Kembali (saat aktif)
            WmsCard(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6F4EE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      task.isTransfer
                          ? Icons.swap_horiz_rounded
                          : Icons.inventory_2_outlined,
                      color: const Color(0xFF0E7C61),
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.code,
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Tugas ${task.type} • Dibuat ${task.createdAt}',
                          style: TextStyle(
                              fontSize: 11.5, color: theme.secondaryTextColor),
                        ),
                      ],
                    ),
                  ),
                  if (active)
                    OutlinedButton.icon(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.arrow_back_rounded,
                          size: 15, color: theme.textColor),
                      label: Text('Kembali',
                          style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: theme.textColor)),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: theme.borderColor),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 7),
                        minimumSize: Size.zero,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9)),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Grid 2x2 Status, Petugas, Prioritas & Kemajuan Progress
            Row(
              children: [
                Expanded(
                  child: _TaskMetricCard(
                    label: 'STATUS',
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 4,
                          backgroundColor: isDone
                              ? const Color(0xFF0E8A68)
                              : isCancelled
                                  ? const Color(0xFFC5221F)
                                  : const Color(0xFF7C3AED),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            task.status,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: isDone
                                  ? const Color(0xFF0D7A5F)
                                  : isCancelled
                                      ? const Color(0xFFC5221F)
                                      : const Color(0xFFB45309),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _TaskMetricCard(
                    label: 'DITUGASKAN KEPADA',
                    child: Text(
                      task.assignedTo,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: theme.textColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _TaskMetricCard(
                    label: 'PRIORITAS',
                    child: Text(
                      task.priority,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: theme.textColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _TaskMetricCard(
                    label: 'KEMAJUAN',
                    trailing: Text(
                      '${task.progressPercent}% (${task.totalProcessed} / ${task.totalRequested} $unitLabel)',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: theme.textColor,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: task.progressRatio,
                        minHeight: 6,
                        backgroundColor: theme.borderColor,
                        color: const Color(0xFF0E7C61),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // UI Baris Aksi Saat Tugas Berjalan: Kalender Target, Selesai!, Batalkan
            if (active) ...[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  // UI Tombol Pilih Tanggal via DatePicker (tanpa ketik manual)
                  InkWell(
                    onTap: () => controller.pickTaskDate(context, task),
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 9),
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: theme.borderColor),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.calendar_today_outlined,
                              size: 15, color: theme.secondaryTextColor),
                          const SizedBox(width: 6),
                          Text(
                            task.targetDateLabel,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: theme.textColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: busy ? null : () => controller.completeTask(task),
                    icon: const Icon(Icons.check_rounded, size: 17),
                    label: const Text('Selesai!',
                        style: TextStyle(
                            fontSize: 12.5, fontWeight: FontWeight.w700)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0E8A68),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: busy ? null : () => controller.cancelTask(task),
                    icon: const Icon(Icons.close_rounded,
                        size: 16, color: Color(0xFFC5221F)),
                    label: const Text(
                      'Batalkan Tugas',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFFC5221F),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // UI Panel Scan Barcode Verifikasi Item Tugas (mobile_scanner siap diintegrasi)
              WmsCard(
                padding: const EdgeInsets.all(14),
                borderColor: const Color(0xFF148365),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.qr_code_scanner_rounded,
                            size: 18, color: Color(0xFF0E7C61)),
                        const SizedBox(width: 6),
                        Text(
                          'Scan Barcode',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: theme.textColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        // UI Nama Item Tugas: statis non-klik jika 1 item (dekorasi panah muted tanpa dropdown)
                        // Aktif menjadi dropdown hanya jika 1 tugas memiliki > 1 item.
                        Expanded(
                          flex: 4,
                          child: Container(
                            height: 40,
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(
                              color: task.items.length <= 1
                                  ? theme.backgroundColor
                                  : theme.cardColor,
                              borderRadius: BorderRadius.circular(9),
                              border: Border.all(color: theme.borderColor),
                            ),
                            child: task.items.length <= 1
                                ? Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          task.items.first.productName,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: theme.textColor,
                                          ),
                                        ),
                                      ),
                                      // Dekorasi ikon v non-aktif (bukan dropdown klik)
                                      Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        size: 16,
                                        color: theme.secondaryTextColor
                                            .withValues(alpha: 0.45),
                                      ),
                                    ],
                                  )
                                : DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: controller
                                              .scanProductName.value.isEmpty
                                          ? task.items.first.productName
                                          : controller.scanProductName.value,
                                      isExpanded: true,
                                      style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: theme.textColor),
                                      items: task.items
                                          .map((e) => DropdownMenuItem(
                                                value: e.productName,
                                                child: Text(e.productName,
                                                    overflow:
                                                        TextOverflow.ellipsis),
                                              ))
                                          .toList(),
                                      onChanged: (v) {
                                        if (v != null) {
                                          controller.scanProductName.value = v;
                                          final picked = task.items
                                              .firstWhereOrNull(
                                                  (e) => e.productName == v);
                                          if (picked != null) {
                                            controller.scanBarcodeC.text =
                                                picked.barcode;
                                          }
                                        }
                                      },
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        // UI Kolom Kode Barcode Read-Only (tidak dapat diubah manual,
                        // diisi otomatis dari item / hasil scan kamera mobile_scanner)
                        Expanded(
                          flex: 5,
                          child: SizedBox(
                            height: 40,
                            child: TextField(
                              controller: controller.scanBarcodeC,
                              readOnly: true,
                              enableInteractiveSelection: false,
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: theme.secondaryTextColor),
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                fillColor: theme.backgroundColor,
                                suffixIcon: IconButton(
                                  tooltip: 'Buka Kamera Scanner',
                                  padding: EdgeInsets.zero,
                                  onPressed: controller.openCameraScanForTask,
                                  icon: const Icon(Icons.barcode_reader,
                                      size: 17, color: Color(0xFF0E7C61)),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(9),
                                  borderSide:
                                      BorderSide(color: theme.borderColor),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(9),
                                  borderSide:
                                      BorderSide(color: theme.borderColor),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(9),
                                  borderSide:
                                      BorderSide(color: theme.borderColor),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        // Input Qty Scan
                        SizedBox(
                          width: 52,
                          height: 40,
                          child: TextField(
                            controller: controller.scanQtyC,
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: theme.textColor),
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 10),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(9),
                                borderSide:
                                    BorderSide(color: theme.borderColor),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(9),
                                borderSide:
                                    BorderSide(color: theme.borderColor),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // UI Tombol Konfirmasi Scanan -> Buka Live Camera Scanner (tanpa upload gambar)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed:
                            busy ? null : controller.openCameraScanForTask,
                        icon: const Icon(Icons.qr_code_scanner_rounded,
                            size: 17),
                        label: const Text(
                          'Konfirmasi Scanan',
                          style: TextStyle(
                              fontSize: 13, fontWeight: FontWeight.w700),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0E5C49),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            // UI Card Tabel Item Tugas (Produk, Rak Asal, Rak Tujuan, Diminta, Diproses)
            WmsCard(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.inventory_2_outlined,
                          size: 17, color: Color(0xFF0E7C61)),
                      const SizedBox(width: 6),
                      Text(
                        'Item Tugas (${task.items.length} item)',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: theme.textColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      horizontalMargin: 8,
                      columnSpacing: 16,
                      headingRowHeight: 34,
                      dataRowMinHeight: 42,
                      dataRowMaxHeight: 52,
                      headingTextStyle: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: theme.secondaryTextColor,
                      ),
                      columns: const [
                        DataColumn(label: Text('#')),
                        DataColumn(label: Text('PRODUK')),
                        DataColumn(label: Text('RAK ASAL')),
                        DataColumn(label: Text('RAK TUJUAN')),
                        DataColumn(label: Text('DIMINTA')),
                        DataColumn(label: Text('DIPROSES')),
                      ],
                      rows: List.generate(task.items.length, (i) {
                        final item = task.items[i];
                        return DataRow(
                          cells: [
                            DataCell(Text('${i + 1}')),
                            DataCell(Text(
                              item.productName,
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: theme.textColor,
                              ),
                            )),
                            DataCell(Text(item.sourceRack)),
                            DataCell(Text(item.targetRack)),
                            DataCell(
                                Text('${item.requestedQty} ${item.unit}')),
                            DataCell(Text(
                              '${item.processedQty}',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: isDone
                                    ? const Color(0xFF0D7A5F)
                                    : const Color(0xFFD97706),
                              ),
                            )),
                          ],
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // UI Kartu Informasi Audit Tugas (muncul saat Selesai)
            if (isDone) ...[
              WmsCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'INFORMASI TUGAS',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: theme.secondaryTextColor,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                            child: _TaskDetailMeta('Dibuat Oleh', task.createdBy)),
                        Expanded(child: _TaskDetailMeta('Gudang', task.warehouse)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _TaskDetailMeta('Jenis Dokumen', task.docTypeLabel),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                            child: _TaskDetailMeta('Dimulai Pada', task.startedAt)),
                        Expanded(
                            child:
                                _TaskDetailMeta('Selesai Pada', task.completedAt)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _TaskDetailMeta('Diselesaikan Oleh', task.assignedTo),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            // UI Banner Status Tugas Dimulai / Tugas Selesai
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDone
                    ? (theme.isDarkMode
                        ? const Color(0xFF172D26)
                        : const Color(0xFFE6F4EE))
                    : (theme.isDarkMode
                        ? const Color(0xFF192433)
                        : const Color(0xFFEFF6FF)),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDone
                      ? const Color(0xFFBCE3D4)
                      : const Color(0xFFBFDBFE),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    isDone
                        ? Icons.check_circle_rounded
                        : Icons.play_circle_filled_rounded,
                    size: 20,
                    color: isDone
                        ? const Color(0xFF0E8A68)
                        : const Color(0xFF3B82F6),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isDone ? 'Tugas Selesai' : 'Tugas Dimulai',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: isDone
                                ? const Color(0xFF0B4A3B)
                                : const Color(0xFF1E3A8A),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          isDone
                              ? 'Tugas ${task.code} telah berhasil diselesaikan oleh ${task.assignedTo}.'
                              : 'Status tugas ${task.code} kini Diproses oleh ${task.assignedTo}.',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: isDone
                                ? const Color(0xFF0D7A5F)
                                : const Color(0xFF1D4ED8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        // UI Bottom Bar Khusus Status Selesai: Cetak Label & Kembali ke Daftar Tugas
        bottomNavigationBar: isDone
            ? SafeArea(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    border: Border(top: BorderSide(color: theme.borderColor)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Get.snackbar(
                            'Cetak Label / Tugas',
                            'Demo UI: Mencetak label tugas ${task.code}.',
                            snackPosition: SnackPosition.BOTTOM,
                            margin: const EdgeInsets.all(16),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: theme.textColor,
                            side: BorderSide(color: theme.borderColor),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11)),
                          ),
                          child: const Text('Cetak Label / Tugas',
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.w700)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => Get.back(),
                          icon: const Icon(Icons.check_rounded, size: 17),
                          label: const Text('Kembali ke Daftar Tugas',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 12, fontWeight: FontWeight.w700)),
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
              )
            : null,
        ),
      );
    });
  }
}

class _TaskMetricCard extends StatelessWidget {
  final String label;
  final Widget? trailing;
  final Widget child;

  const _TaskMetricCard({
    required this.label,
    this.trailing,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return WmsCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: theme.secondaryTextColor,
                ),
              ),
              if (trailing != null) Flexible(child: trailing!),
            ],
          ),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}

class _TaskDetailMeta extends StatelessWidget {
  final String label;
  final String value;
  const _TaskDetailMeta(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: TextStyle(fontSize: 11, color: theme.secondaryTextColor)),
        const SizedBox(height: 2),
        Text(value,
            style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: theme.textColor)),
      ],
    );
  }
}
