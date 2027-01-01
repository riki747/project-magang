import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/custom_nav.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/rak_controller.dart';

/// ============================================================================
/// RAK VIEW (KELOLA RAK) - Sub-Modul Rak & Lokasi (StockMaster WMS)
/// ============================================================================
/// Berisi:
/// - Search Bar + Tombol "+ Tambah" (membuka Modal Blur Create/Edit Rak)
/// - Filter Chips Lokasi (Semua, Gudang Utama, Cabang Selatan)
/// - Daftar Kartu Rak (ikon zona, lokasi, kapasitas SKU, kode rak, status Aktif
///   yang bisa di-toggle, Edit -> Modal Blur, dan Hapus dengan Delete Guard)
/// ============================================================================
class RakView extends GetView<RakController> {
  const RakView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final list = controller.filteredRacks;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Kelola Rak
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Kelola Rak',
            style: TextStyle(
              fontSize: 17.5,
              fontWeight: FontWeight.w700,
              color: theme.textColor,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: Icon(Icons.refresh_rounded, color: theme.primaryColor),
              onPressed: () async {
                debugPrint('[RakView][BUTTON] Refresh AppBar ditekan');
                await controller.refreshRacks();
                Get.snackbar(
                  'Diperbarui',
                  'Daftar rak penyimpanan disegarkan.',
                  snackPosition: SnackPosition.TOP,
                  margin: const EdgeInsets.all(16),
                  duration: const Duration(seconds: 1),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // UI Search Bar, Tombol "+ Tambah" & Filter Chips Lokasi
            Container(
              color: theme.headerColor,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: WmsSearchBox(
                          hint: 'Cari nama rak atau kode...',
                          onChanged: (v) => controller.searchQuery.value = v,
                        ),
                      ),
                      const SizedBox(width: 10),
                      // UI Tombol "+ Tambah" -> Modal Blur Tambah Rak Baru
                      ElevatedButton.icon(
                        onPressed: () => _showRackFormDialog(),
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text('Tambah',
                            style: TextStyle(
                                fontSize: 13, fontWeight: FontWeight.w700)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0E5C49),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // UI Filter Chips Lokasi (Semua, Gudang Utama, Cabang Selatan)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _LocFilterChip(
                          label: 'Semua (${controller.racks.length})',
                          active:
                              controller.selectedLocationFilter.value == 'Semua',
                          onTap: () =>
                              controller.selectedLocationFilter.value = 'Semua',
                        ),
                        const SizedBox(width: 8),
                        _LocFilterChip(
                          label: 'Gudang Utama',
                          active: controller.selectedLocationFilter.value ==
                              'Gudang Utama',
                          onTap: () => controller.selectedLocationFilter.value =
                              'Gudang Utama',
                        ),
                        const SizedBox(width: 8),
                        _LocFilterChip(
                          label: 'Cabang Selatan',
                          active: controller.selectedLocationFilter.value ==
                              'Cabang Selatan',
                          onTap: () => controller.selectedLocationFilter.value =
                              'Cabang Selatan',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // UI Daftar Container Kartu Rak
            Expanded(
              child: list.isEmpty
                  ? Center(
                      child: Text(
                        'Data rak tidak ditemukan.',
                        style: TextStyle(color: theme.secondaryTextColor),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                      itemCount: list.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (_, i) => _RakCard(
                        item: list[i],
                        onEdit: () => _showRackFormDialog(editing: list[i]),
                        onDeleteTap: () {
                          debugPrint('[RakView][BUTTON] Klik hapus rak ${list[i].code} (canDelete=${controller.canDelete(list[i])})');
                          if (controller.canDelete(list[i])) {
                            controller.deleteRack(list[i]);
                          } else {
                            _showRackDeleteGuardDialog(list[i]);
                          }
                        },
                      ),
                    ),
            ),
          ],
        ),
        // UI Bottom Navigation Bar (Parent Tab index 2 = Persediaan)
        bottomNavigationBar: const CustomBottomNav(currentIndex: 2),
      );
    });
  }

  /// UI Modal Blur Create / Edit Rak (Get.dialog + BackdropFilter + ImageFilter.blur)
  void _showRackFormDialog({RakItem? editing}) {
    debugPrint('[RakView][BUTTON] Buka modal ${editing != null ? "Edit Rak ${editing.code}" : "Tambah Rak Baru"}');
    Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: _RackFormDialogCard(editing: editing),
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.25),
    );
  }

  /// UI Modal Blur Delete Guard Rak (hanya boleh dihapus jika usedSku == 0)
  void _showRackDeleteGuardDialog(RakItem item) {
    final theme = ThemeService.to;
    Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Builder(
          builder: (dialogCtx) => Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(horizontal: 22),
            child: Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 26,
                    backgroundColor: Color(0xFFFEF3C7),
                    child: Icon(Icons.gpp_maybe_outlined,
                        size: 28, color: Color(0xFFD97706)),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Rak Tidak Dapat Dihapus',
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      color: theme.textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${item.name} masih menyimpan ${item.usedSku} SKU. Kosongkan seluruh SKU di rak ini terlebih dahulu sebelum menghapus.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: theme.secondaryTextColor,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(dialogCtx).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E5C49),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Mengerti',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.25),
    );
  }
}

/// UI Container Kartu Rak Penyimpanan
class _RakCard extends GetView<RakController> {
  final RakItem item;
  final VoidCallback onEdit;
  final VoidCallback onDeleteTap;

  const _RakCard({
    required this.item,
    required this.onEdit,
    required this.onDeleteTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final isGudang = item.locationType == 'Gudang';

    return WmsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // UI Ikon Kotak Zona Rak (Mint untuk Gudang, Amber untuk Cabang)
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: isGudang
                      ? const Color(0xFFE6F4EE)
                      : const Color(0xFFFEF3C7),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.grid_view_rounded,
                  size: 22,
                  color: isGudang
                      ? const Color(0xFF0E7C61)
                      : const Color(0xFFD97706),
                ),
              ),
              const SizedBox(width: 12),

              // UI Informasi Nama Rak, Lokasi, Kapasitas & Kode Rak
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.name,
                            style: TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: theme.textColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        // UI Badge Kode Rak
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: theme.backgroundColor,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: theme.borderColor),
                          ),
                          child: Text(
                            item.code,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: theme.secondaryTextColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _LocationTypeBadge(
                          type: item.locationType,
                          isGudang: isGudang,
                        ),
                        Text(
                          item.locationName,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: theme.textColor,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: theme.backgroundColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: theme.borderColor),
                          ),
                          child: Text(
                            '${item.usedSku} / ${item.maxSku} SKU',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color: theme.secondaryTextColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            item.description,
            style: TextStyle(fontSize: 12, color: theme.secondaryTextColor),
          ),
          Divider(height: 20, color: theme.borderColor),

          // UI Baris Bawah Kartu Rak: Toggle Status Aktif + Tombol Edit & Tong Sampah
          Row(
            children: [
              // Tap badge Aktif/Nonaktif untuk toggle status operasional rak
              InkWell(
                onTap: () => controller.toggleRackActive(item),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: item.isActive
                        ? const Color(0xFFDFF5EC)
                        : const Color(0xFFE5E7EB),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        radius: 3.5,
                        backgroundColor: item.isActive
                            ? const Color(0xFF10B981)
                            : Colors.grey,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        item.isActive ? 'Aktif' : 'Nonaktif',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: item.isActive
                              ? const Color(0xFF0D7A5F)
                              : Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              OutlinedButton.icon(
                onPressed: onEdit,
                icon: Icon(Icons.edit_outlined, size: 15, color: theme.textColor),
                label: Text(
                  'Edit',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: theme.textColor,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF0E5C49)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: onDeleteTap,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: controller.canDelete(item)
                        ? const Color(0xFFFBE0E0)
                        : theme.backgroundColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: controller.canDelete(item)
                          ? const Color(0xFFF3CECE)
                          : theme.borderColor,
                    ),
                  ),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: 18,
                    color: controller.canDelete(item)
                        ? const Color(0xFFC5221F)
                        : theme.secondaryTextColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ============================================================================
/// WIDGET MODAL CARD: TAMBAH / EDIT RAK (Di dalam Get.dialog + Blur)
/// ============================================================================
class _RackFormDialogCard extends StatefulWidget {
  final RakItem? editing;
  const _RackFormDialogCard({this.editing});

  @override
  State<_RackFormDialogCard> createState() => _RackFormDialogCardState();
}

class _RackFormDialogCardState extends State<_RackFormDialogCard> {
  late final TextEditingController _nameC;
  late final TextEditingController _codeC;
  late final TextEditingController _capC;
  late final TextEditingController _descC;
  late String _selectedLocation;

  @override
  void initState() {
    super.initState();
    final e = widget.editing;
    _nameC = TextEditingController(text: e?.name ?? '');
    _codeC = TextEditingController(text: e?.code ?? '');
    _capC = TextEditingController(text: e != null ? '${e.maxSku}' : '');
    _descC = TextEditingController(text: e?.description ?? '');
    _selectedLocation = e?.locationName ?? 'Gudang Utama';
  }

  @override
  void dispose() {
    _nameC.dispose();
    _codeC.dispose();
    _capC.dispose();
    _descC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final ctrl = Get.find<RakController>();
    final isEdit = widget.editing != null;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    isEdit ? 'Edit Rak' : 'Tambah Rak Baru',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: theme.textColor,
                    ),
                  ),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () => Navigator.of(context).pop(),
                  icon: Icon(Icons.close_rounded, color: theme.textColor),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // UI Input Nama Rak & Kode Rak
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 6,
                  child: _ModalField(
                    label: 'Nama Rak (Baris) *',
                    hint: 'Contoh: Rak A-03',
                    controller: _nameC,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ModalField(
                        label: 'Kode Rak',
                        hint: 'RAK-A03',
                        controller: _codeC,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Kosongkan untuk otomatis',
                        style: TextStyle(
                          fontSize: 10,
                          color: theme.secondaryTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // UI Dropdown Lokasi Penyimpanan (Gudang / Cabang)
            Text(
              'Lokasi Penyimpanan *',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: theme.textColor,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.borderColor),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedLocation,
                  isExpanded: true,
                  items: RakController.locationOptions
                      .map((loc) => DropdownMenuItem(
                            value: loc.name,
                            child: Row(
                              children: [
                                Icon(
                                  loc.type == 'Gudang'
                                      ? Icons.warehouse_outlined
                                      : Icons.storefront_outlined,
                                  size: 16,
                                  color: const Color(0xFF0E7C61),
                                ),
                                const SizedBox(width: 8),
                                Text(loc.name,
                                    style: TextStyle(
                                        fontSize: 13, color: theme.textColor)),
                                const SizedBox(width: 8),
                                WmsStatusPill(
                                  label: loc.type,
                                  bg: loc.type == 'Gudang'
                                      ? const Color(0xFFDFF5EC)
                                      : const Color(0xFFFEF3C7),
                                  fg: loc.type == 'Gudang'
                                      ? const Color(0xFF0D7A5F)
                                      : const Color(0xFFB45309),
                                ),
                              ],
                            ),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _selectedLocation = v);
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),

            // UI Input Kapasitas Maksimal (Opsional)
            _ModalField(
              label: 'Kapasitas Maksimal (Opsional)',
              hint: 'Contoh: 50',
              controller: _capC,
              keyboardType: TextInputType.number,
              suffixText: 'SKU',
            ),
            const SizedBox(height: 12),

            // UI Input Catatan / Deskripsi Rak
            _ModalField(
              label: 'Catatan / Deskripsi',
              hint: 'Catatan zona atau jenis barang di rak ini...',
              controller: _descC,
              maxLines: 2,
            ),
            const SizedBox(height: 16),

            // UI Tombol Batal & Simpan Rak
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0E5C49),
                    side: const BorderSide(color: Color(0xFF0E5C49)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 11),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: const Text('Batal',
                      style: TextStyle(fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    debugPrint('[RakView][BUTTON] Klik ${isEdit ? "Simpan Perubahan" : "Simpan Rak"}');
                    ctrl.saveRack(
                      editing: widget.editing,
                      name: _nameC.text,
                      code: _codeC.text,
                      locationName: _selectedLocation,
                      maxSku: int.tryParse(_capC.text) ?? 50,
                      description: _descC.text,
                    );
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0E5C49),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 11),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text(
                    isEdit ? 'Simpan Perubahan' : 'Simpan Rak',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ModalField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final int maxLines;
  final TextInputType keyboardType;
  final String? suffixText;

  const _ModalField({
    required this.label,
    required this.hint,
    required this.controller,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.suffixText,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
              fontSize: 12, fontWeight: FontWeight.w700, color: theme.textColor),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: TextStyle(fontSize: 13, color: theme.textColor),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(fontSize: 12.5, color: theme.secondaryTextColor),
            suffixText: suffixText,
            isDense: true,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: theme.borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: theme.borderColor),
            ),
          ),
        ),
      ],
    );
  }
}

class _LocFilterChip extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _LocFilterChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 34,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? const Color(0xFF0E5C49) : theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? const Color(0xFF0E5C49) : theme.borderColor,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: active ? Colors.white : theme.textColor,
          ),
        ),
      ),
    );
  }
}

class _LocationTypeBadge extends StatelessWidget {
  final String type;
  final bool isGudang;

  const _LocationTypeBadge({required this.type, required this.isGudang});

  @override
  Widget build(BuildContext context) {
    final bg = isGudang ? const Color(0xFFDFF5EC) : const Color(0xFFFEF3C7);
    final fg = isGudang ? const Color(0xFF0D7A5F) : const Color(0xFFB45309);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(6)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isGudang ? Icons.warehouse_outlined : Icons.storefront_outlined,
            size: 11,
            color: fg,
          ),
          const SizedBox(width: 4),
          Text(
            type,
            style: TextStyle(
                fontSize: 10.5, fontWeight: FontWeight.w700, color: fg),
          ),
        ],
      ),
    );
  }
}
