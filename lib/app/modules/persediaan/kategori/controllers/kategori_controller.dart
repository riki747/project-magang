import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/master_repository.dart';
import '../../../../data/sync/sync_engine.dart';

class KategoriItem {
  final String id;
  final String code;
  String name;
  String type; // 'Barang' | 'Jasa'
  String locationScope;
  String description;
  int itemCount;
  bool isActive;

  KategoriItem({
    required this.id,
    required this.code,
    required this.name,
    required this.type,
    required this.locationScope,
    required this.description,
    this.itemCount = 0,
    this.isActive = true,
  });

  bool get isService => type == 'Jasa';

  IconData get autoIcon {
    if (isService) return Icons.build_outlined;
    final lower = name.toLowerCase();
    if (lower.contains('audio') || lower.contains('speaker')) {
      return Icons.speaker_rounded;
    }
    if (lower.contains('periferal') || lower.contains('komputer')) {
      return Icons.keyboard_rounded;
    }
    if (lower.contains('kabel') || lower.contains('konektor')) {
      return Icons.cable_rounded;
    }
    if (lower.contains('kelistrikan') || lower.contains('lampu')) {
      return Icons.bolt_rounded;
    }
    if (lower.contains('gadget') || lower.contains('aksesoris')) {
      return Icons.battery_charging_full_rounded;
    }
    return Icons.inventory_2_outlined;
  }
}

/// ============================================================================
/// KATEGORI CONTROLLER - CRUD + Delete Guard + Soft-Delete (`deleted_at` di DB)
/// ============================================================================
class KategoriController extends GetxController {
  final searchQuery = ''.obs;
  final activeFilter = 'Semua'.obs;

  static const locationOptions = [
    'Semua Lokasi (Gudang & Cabang)',
    'Gudang Utama',
    'Cabang Selatan',
  ];

  final categories = <KategoriItem>[
    KategoriItem(
      id: '33333333-3333-4333-8333-000000000001',
      code: 'KAT-ELK-01',
      name: 'Audio & Multimedia',
      type: 'Barang',
      locationScope: 'Semua Lokasi',
      description: 'Speaker bluetooth, headset, dan perangkat audio portabel',
      itemCount: 1,
      isActive: true,
    ),
    KategoriItem(
      id: '33333333-3333-4333-8333-000000000002',
      code: 'KAT-ELK-02',
      name: 'Periferal & Komputer',
      type: 'Barang',
      locationScope: 'Gudang Utama',
      description: 'Keyboard mekanikal, mouse wireless, dan aksesoris PC',
      itemCount: 2,
      isActive: true,
    ),
    KategoriItem(
      id: '33333333-3333-4333-8333-000000000003',
      code: 'KAT-ELK-03',
      name: 'Kabel & Konektor',
      type: 'Barang',
      locationScope: 'Semua Lokasi',
      description: 'Kabel HDMI, kabel LAN Cat6, dan konektor jaringan',
      itemCount: 2,
      isActive: true,
    ),
    KategoriItem(
      id: '33333333-3333-4333-8333-000000000004',
      code: 'KAT-ELK-04',
      name: 'Kelistrikan & Lampu',
      type: 'Barang',
      locationScope: 'Semua Lokasi',
      description: 'Lampu LED, baterai alkaline, dan stop kontak pengaman',
      itemCount: 3,
      isActive: true,
    ),
    KategoriItem(
      id: '33333333-3333-4333-8333-000000000005',
      code: 'KAT-ELK-05',
      name: 'Aksesoris Gadget',
      type: 'Barang',
      locationScope: 'Cabang Selatan',
      description: 'Adaptor charger cepat, powerbank, dan pelindung perangkat',
      itemCount: 2,
      isActive: true,
    ),
    KategoriItem(
      id: '33333333-3333-4333-8333-000000000006',
      code: 'KAT-JSA-01',
      name: 'Jasa Perakitan & Packing',
      type: 'Jasa',
      locationScope: 'Gudang Utama',
      description: 'Layanan perakitan unit, uji fungsi, dan packing ekstra',
      itemCount: 0,
      isActive: true,
    ),
  ].obs;

  /// Inisialisasi controller: muat daftar kategori dari Isar dan pantau sync.
  @override
  void onInit() {
    super.onInit();
    loadFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadFromIsar());
    }
  }

  /// Memuat ulang seluruh kategori aktif beserta jumlah produk dari Isar.
  Future<void> loadFromIsar() async {
    final rows = await MasterRepository.getCategories();
    debugPrint('[KategoriController] loadFromIsar -> count=${rows.length}');
    if (rows.isEmpty) return;
    categories.assignAll(rows.map((e) => KategoriItem(
          id: e.category.id,
          code: e.category.kodeKategori,
          name: e.category.namaKategori,
          type: e.category.tipe,
          locationScope: e.category.locationScope,
          description: e.category.deskripsi,
          itemCount: e.itemCount,
          isActive: e.category.isActive,
        )));
  }

  /// Menyinkronkan data kategori dengan Supabase lalu memuat ulang dari Isar.
  Future<void> refreshCategories() async {
    debugPrint('[KategoriController][BUTTON] Refresh daftar kategori (sync + pull)');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    }
    await loadFromIsar();
  }

  List<KategoriItem> get filteredCategories {
    final q = searchQuery.value.toLowerCase();
    final filter = activeFilter.value;
    return categories.where((c) {
      final matchQ = q.isEmpty ||
          c.name.toLowerCase().contains(q) ||
          c.code.toLowerCase().contains(q);
      final matchF = switch (filter) {
        'Barang' => c.type == 'Barang',
        'Jasa' => c.type == 'Jasa',
        'Aktif' => c.isActive,
        'Nonaktif' => !c.isActive,
        _ => true,
      };
      return matchQ && matchF;
    }).toList();
  }

  /// Mengecek syarat Delete Guard: kategori hanya boleh dihapus jika `itemCount == 0`.
  bool canDelete(KategoriItem item) => item.itemCount == 0;

  /// Mengubah status aktif/nonaktif kategori lalu menyinkronkan ke Supabase.
  Future<void> toggleActive(KategoriItem item, bool value) async {
    debugPrint('[KategoriController][BUTTON] Toggle aktif ${item.code} -> $value');
    item.isActive = value;
    categories.refresh();
    await MasterRepository.saveCategory(
      id: item.id,
      kodeKategori: item.code,
      namaKategori: item.name,
      tipe: item.type,
      locationScope: item.locationScope,
      deskripsi: item.description,
      isActive: value,
    );
  }

  /// Menyimpan kategori baru atau hasil edit kategori ke Isar dan Supabase.
  Future<void> saveCategory({
    KategoriItem? editing,
    required String name,
    required String type,
    required String locationOption,
    required String description,
    required bool isActive,
  }) async {
    final cleanName = name.trim();
    debugPrint(
      '[KategoriController][BUTTON] Simpan Kategori '
      '(${editing != null ? "EDIT" : "CREATE"}): nama="$cleanName", tipe="$type"',
    );
    if (cleanName.isEmpty) {
      debugPrint('[KategoriController][POPUP] Form Belum Lengkap: Nama Kategori kosong');
      Get.snackbar('Form Belum Lengkap', 'Nama Kategori wajib diisi.',
          snackPosition: SnackPosition.TOP, margin: const EdgeInsets.all(16));
      return;
    }

    final shortLocation = locationOption.startsWith('Semua Lokasi')
        ? 'Semua Lokasi'
        : locationOption;
    final code = editing?.code ??
        'KAT-${(categories.length + 1).toString().padLeft(3, '0')}';
    final desc = description.trim().isEmpty
        ? 'Kategori $type StockMaster WMS'
        : description.trim();

    final saved = await MasterRepository.saveCategory(
      id: editing?.id,
      kodeKategori: code,
      namaKategori: cleanName,
      tipe: type,
      locationScope: shortLocation,
      deskripsi: desc,
      isActive: isActive,
    );
    if (saved != null) {
      await loadFromIsar();
      return;
    }

    // Fallback in-memory untuk demo UI / widget test
    if (editing != null) {
      editing.name = cleanName;
      editing.type = type;
      editing.locationScope = shortLocation;
      editing.description = desc;
      editing.isActive = isActive;
      categories.refresh();
      return;
    }
    categories.insert(
      0,
      KategoriItem(
        id: 'k_${DateTime.now().millisecondsSinceEpoch}',
        code: code,
        name: cleanName,
        type: type,
        locationScope: shortLocation,
        description: desc,
        isActive: isActive,
      ),
    );
  }

  /// Menghapus kategori secara soft-delete (`deleted_at`) bila lolos Delete Guard.
  Future<void> deleteCategory(KategoriItem item) async {
    if (!canDelete(item)) {
      debugPrint(
        '[KategoriController][BLOCKED] Delete Guard menolak hapus ${item.code} (itemCount=${item.itemCount})',
      );
      return;
    }
    debugPrint('[KategoriController][BUTTON] Hapus Kategori (soft-delete): ${item.code} id=${item.id}');
    await MasterRepository.softDeleteCategory(item.id);
    categories.remove(item);
    debugPrint('[KategoriController][POPUP] Kategori Dihapus: ${item.name}');
    Get.snackbar('Kategori Dihapus', '${item.name} berhasil dihapus.',
        snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(16));
  }
}
