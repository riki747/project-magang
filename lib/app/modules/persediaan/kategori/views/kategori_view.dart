import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../widgets/custom_nav.dart';
import '../../../../widgets/wms_ui.dart';
import '../../../theme/theme_service.dart';
import '../controllers/kategori_controller.dart';

/// ============================================================================
/// KATEGORI VIEW (KATEGORI PRODUK) - Sub-Modul Kategori (StockMaster WMS)
/// ============================================================================
/// Berisi:
/// - Search Bar + Tombol "+ Tambah" (Modal Blur Tambah/Edit Kategori)
/// - Filter Chips (Semua, Barang, Jasa, Aktif, Nonaktif)
/// - Daftar Kartu Kategori: ikon otomatis per tipe/nama, badge Barang/Jasa,
///   jumlah produk/layanan & lokasi, switch Aktif, Edit, dan Delete Guard
/// ============================================================================
class KategoriView extends GetView<KategoriController> {
  const KategoriView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final theme = ThemeService.to;
      final list = controller.filteredCategories;

      return Scaffold(
        backgroundColor: theme.backgroundColor,
        // UI Header AppBar Kategori Produk
        appBar: AppBar(
          backgroundColor: theme.headerColor,
          leading: IconButton(
            icon: Icon(Icons.chevron_left_rounded,
                size: 28, color: theme.textColor),
            onPressed: () => Get.back(),
          ),
          title: Text(
            'Kategori Produk',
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
                debugPrint('[KategoriView][BUTTON] Refresh AppBar ditekan');
                await controller.refreshCategories();
                Get.snackbar(
                  'Diperbarui',
                  'Daftar kategori disegarkan.',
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
            // UI Search Bar + Tombol "+ Tambah" & Filter Chips
            Container(
              color: theme.headerColor,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: WmsSearchBox(
                          hint: 'Cari nama atau kode kategori...',
                          onChanged: (v) => controller.searchQuery.value = v,
                        ),
                      ),
                      const SizedBox(width: 10),
                      // UI Tombol "+ Tambah" -> Modal Blur Tambah/Edit Kategori
                      ElevatedButton.icon(
                        onPressed: () => _showCategoryDialog(),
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

                  // UI Filter Chips: Semua, Barang, Jasa, Aktif, Nonaktif
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        'Semua',
                        'Barang',
                        'Jasa',
                        'Aktif',
                        'Nonaktif',
                      ].map((f) {
                        final active = controller.activeFilter.value == f;
                        final label = f == 'Semua'
                            ? 'Semua (${controller.categories.length})'
                            : f;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: InkWell(
                            onTap: () => controller.activeFilter.value = f,
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              height: 34,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: active
                                    ? const Color(0xFF0E5C49)
                                    : theme.cardColor,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: active
                                      ? const Color(0xFF0E5C49)
                                      : theme.borderColor,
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
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),

            // UI Daftar Container Kartu Kategori
            Expanded(
              child: list.isEmpty
                  ? Center(
                      child: Text(
                        'Kategori tidak ditemukan.',
                        style: TextStyle(color: theme.secondaryTextColor),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                      itemCount: list.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (_, i) => _KategoriCard(
                        item: list[i],
                        onEdit: () => _showCategoryDialog(editing: list[i]),
                        onDeleteTap: () {
                          debugPrint('[KategoriView][BUTTON] Klik hapus kategori ${list[i].code} (canDelete=${controller.canDelete(list[i])})');
                          if (controller.canDelete(list[i])) {
                            controller.deleteCategory(list[i]);
                          } else {
                            _showDeleteGuardDialog(list[i]);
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

  /// UI Modal Blur Tambah / Edit Kategori (Get.dialog + BackdropFilter)
  void _showCategoryDialog({KategoriItem? editing}) {
    debugPrint('[KategoriView][BUTTON] Buka modal ${editing != null ? "Edit Kategori ${editing.code}" : "Tambah Kategori"}');
    Get.dialog(
      BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 20),
          child: _CategoryFormDialogCard(editing: editing),
        ),
      ),
      barrierColor: Colors.black.withValues(alpha: 0.25),
    );
  }

  /// UI Modal Blur Delete Guard Kategori (boleh dihapus hanya jika itemCount == 0)
  void _showDeleteGuardDialog(KategoriItem item) {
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
                    'Kategori Tidak Dapat Dihapus',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16.5,
                      fontWeight: FontWeight.w800,
                      color: theme.textColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${item.name} masih memiliki ${item.itemCount} ${item.isService ? 'Layanan' : 'Produk'} aktif. Pindahkan atau hapus item terkait terlebih dahulu sebelum menghapus kategori ini.',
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

/// UI Container Kartu Kategori Produk & Jasa
class _KategoriCard extends GetView<KategoriController> {
  final KategoriItem item;
  final VoidCallback onEdit;
  final VoidCallback onDeleteTap;

  const _KategoriCard({
    required this.item,
    required this.onEdit,
    required this.onDeleteTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final canDelete = controller.canDelete(item);
    final isService = item.isService;

    return WmsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // UI Ikon Kategori (Otomatis menyesuaikan Barang / Jasa / Jenis Elektronik)
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isService
                      ? const Color(0xFFFEF3C7)
                      : const Color(0xFFE6F4EE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  item.autoIcon,
                  size: 22,
                  color: isService
                      ? const Color(0xFFD97706)
                      : const Color(0xFF0E7C61),
                ),
              ),
              const SizedBox(width: 12),

              // UI Nama, Tipe Pill (Barang/Jasa) & Deskripsi Kategori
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
                        const SizedBox(width: 8),
                        WmsStatusPill(
                          label: item.type,
                          bg: isService
                              ? const Color(0xFFFEF3C7)
                              : const Color(0xFFDFF5EC),
                          fg: isService
                              ? const Color(0xFFB45309)
                              : const Color(0xFF0D7A5F),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      item.description,
                      style: TextStyle(
                          fontSize: 12, color: theme.secondaryTextColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // UI Info Jumlah Produk/Layanan & Cakupan Lokasi
          Text(
            '${item.itemCount} ${isService ? 'Layanan' : 'Produk'}  •  ${item.locationScope}',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: theme.secondaryTextColor,
            ),
          ),
          Divider(height: 20, color: theme.borderColor),

          // UI Baris Bawah: Switch Aktif, Tombol Edit & Tombol Hapus (Delete Guard)
          Row(
            children: [
              Transform.scale(
                scale: 0.82,
                alignment: Alignment.centerLeft,
                child: Switch(
                  value: item.isActive,
                  activeThumbColor: Colors.white,
                  activeTrackColor: const Color(0xFF0E7C61),
                  onChanged: (v) => controller.toggleActive(item, v),
                ),
              ),
              Text(
                item.isActive ? 'Aktif' : 'Nonaktif',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: item.isActive
                      ? theme.textColor
                      : theme.secondaryTextColor,
                ),
              ),
              const Spacer(),
              // UI Tombol Edit Kategori
              InkWell(
                onTap: onEdit,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFF0E5C49)),
                  ),
                  child: Icon(Icons.edit_outlined,
                      size: 17, color: theme.textColor),
                ),
              ),
              const SizedBox(width: 8),
              // UI Tombol Hapus (Merah jika itemCount == 0, Abu-abu + Guard jika > 0)
              InkWell(
                onTap: onDeleteTap,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: canDelete
                        ? const Color(0xFFFDF2F2)
                        : theme.backgroundColor,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: canDelete
                          ? const Color(0xFFF3CECE)
                          : theme.borderColor,
                    ),
                  ),
                  child: Icon(
                    Icons.delete_outline_rounded,
                    size: 18,
                    color: canDelete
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
/// WIDGET MODAL CARD: TAMBAH / EDIT KATEGORI (Di dalam Get.dialog + Blur)
/// ============================================================================
class _CategoryFormDialogCard extends StatefulWidget {
  final KategoriItem? editing;
  const _CategoryFormDialogCard({this.editing});

  @override
  State<_CategoryFormDialogCard> createState() =>
      _CategoryFormDialogCardState();
}

class _CategoryFormDialogCardState extends State<_CategoryFormDialogCard> {
  late final TextEditingController _nameC;
  late final TextEditingController _descC;
  late String _type; // 'Barang' | 'Jasa'
  late String _location;
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    final e = widget.editing;
    _nameC = TextEditingController(text: e?.name ?? '');
    _descC = TextEditingController(text: e?.description ?? '');
    _type = e?.type ?? 'Barang';
    _location = (e == null || e.locationScope == 'Semua Lokasi')
        ? KategoriController.locationOptions.first
        : e.locationScope;
    _isActive = e?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameC.dispose();
    _descC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    final ctrl = Get.find<KategoriController>();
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
                    isEdit ? 'Edit Kategori' : 'Tambah / Edit Kategori',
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
            const SizedBox(height: 10),

            Text('Nama Kategori *',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: theme.textColor)),
            const SizedBox(height: 6),
            TextField(
              controller: _nameC,
              style: TextStyle(fontSize: 13, color: theme.textColor),
              decoration: InputDecoration(
                hintText: 'Contoh: Audio & Multimedia',
                hintStyle:
                    TextStyle(fontSize: 12.5, color: theme.secondaryTextColor),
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
            const SizedBox(height: 12),

            // UI Pilihan Tipe Kategori: Barang (Goods) vs Jasa (Service)
            Text('Tipe Kategori *',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: theme.textColor)),
            const SizedBox(height: 6),
            Row(
              children: [
                _TypeOptionCard(
                  label: 'Barang (Goods)',
                  icon: Icons.inventory_2_outlined,
                  active: _type == 'Barang',
                  activeColor: const Color(0xFF0E7C61),
                  onTap: () => setState(() => _type = 'Barang'),
                ),
                const SizedBox(width: 10),
                _TypeOptionCard(
                  label: 'Jasa (Service)',
                  icon: Icons.room_service_outlined,
                  active: _type == 'Jasa',
                  activeColor: const Color(0xFFD97706),
                  onTap: () => setState(() => _type = 'Jasa'),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // UI Dropdown Berlaku untuk Lokasi
            Text('Berlaku untuk Lokasi',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: theme.textColor)),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.borderColor),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _location,
                  isExpanded: true,
                  items: KategoriController.locationOptions
                      .map((loc) => DropdownMenuItem(
                            value: loc,
                            child: Row(
                              children: [
                                const Icon(Icons.warehouse_outlined,
                                    size: 16, color: Color(0xFF0E7C61)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(loc,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontSize: 12.5,
                                          color: theme.textColor)),
                                ),
                              ],
                            ),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _location = v);
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),

            Text('Keterangan / Deskripsi',
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: theme.textColor)),
            const SizedBox(height: 6),
            TextField(
              controller: _descC,
              maxLines: 2,
              style: TextStyle(fontSize: 13, color: theme.textColor),
              decoration: InputDecoration(
                hintText: 'Deskripsi singkat kategori...',
                hintStyle:
                    TextStyle(fontSize: 12.5, color: theme.secondaryTextColor),
                contentPadding: const EdgeInsets.all(12),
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
            const SizedBox(height: 12),

            // UI Kotak Switch Status Kategori Aktif
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: theme.borderColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Status Kategori Aktif',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: theme.textColor)),
                  Switch(
                    value: _isActive,
                    activeThumbColor: Colors.white,
                    activeTrackColor: const Color(0xFF0E7C61),
                    onChanged: (v) => setState(() => _isActive = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0E5C49),
                      side: const BorderSide(color: Color(0xFF0E5C49)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Batal',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      debugPrint('[KategoriView][BUTTON] Klik ${isEdit ? "Simpan Perubahan" : "Simpan Kategori"}');
                      ctrl.saveCategory(
                        editing: widget.editing,
                        name: _nameC.text,
                        type: _type,
                        locationOption: _location,
                        description: _descC.text,
                        isActive: _isActive,
                      );
                      Navigator.of(context).pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0E5C49),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Text(
                      isEdit ? 'Simpan Perubahan' : 'Simpan Kategori',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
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

class _TypeOptionCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  final Color activeColor;
  final VoidCallback onTap;

  const _TypeOptionCard({
    required this.label,
    required this.icon,
    required this.active,
    required this.activeColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = ThemeService.to;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: active
                ? activeColor.withValues(alpha: 0.1)
                : theme.cardColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: active ? activeColor : theme.borderColor,
              width: active ? 1.4 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 16,
                  color: active ? activeColor : theme.secondaryTextColor),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: active ? activeColor : theme.textColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
