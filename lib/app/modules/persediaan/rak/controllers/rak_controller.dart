import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/repositories/master_repository.dart';
import '../../../../data/sync/sync_engine.dart';

class RakItem {
  final String id;
  String name;
  String code;
  String locationName;
  String locationType;
  int usedSku;
  int maxSku;
  String description;
  bool isActive;

  RakItem({
    required this.id,
    required this.name,
    required this.code,
    required this.locationName,
    required this.locationType,
    this.usedSku = 0,
    required this.maxSku,
    required this.description,
    this.isActive = true,
  });
}

/// ============================================================================
/// RAK CONTROLLER - CRUD + Delete Guard + Soft-Delete (`deleted_at` di DB)
/// ============================================================================
class RakController extends GetxController {
  final searchQuery = ''.obs;
  final selectedLocationFilter = 'Semua'.obs;

  static const locationOptions = [
    (name: 'Gudang Utama', type: 'Gudang'),
    (name: 'Cabang Selatan', type: 'Cabang'),
  ];

  final racks = <RakItem>[
    RakItem(
      id: '22222222-2222-4222-8222-000000000001',
      name: 'Rak A-01 (Periferal & Aksesoris)',
      code: 'RAK-A01',
      locationName: 'Gudang Utama',
      locationType: 'Gudang',
      usedSku: 2,
      maxSku: 50,
      description: 'Penyimpanan keyboard, mouse, dan periferal komputer',
    ),
    RakItem(
      id: '22222222-2222-4222-8222-000000000002',
      name: 'Rak A-02 (Audio & Gadget)',
      code: 'RAK-A02',
      locationName: 'Gudang Utama',
      locationType: 'Gudang',
      usedSku: 2,
      maxSku: 40,
      description: 'Zona speaker bluetooth, powerbank, dan charger',
    ),
    RakItem(
      id: '22222222-2222-4222-8222-000000000003',
      name: 'Rak B-01 (Kelistrikan & Lampu)',
      code: 'RAK-B01',
      locationName: 'Gudang Utama',
      locationType: 'Gudang',
      usedSku: 3,
      maxSku: 40,
      description: 'Area lampu LED, baterai, dan stop kontak',
    ),
    RakItem(
      id: '22222222-2222-4222-8222-000000000004',
      name: 'Rak C-01 (Kabel & Roll)',
      code: 'RAK-C01',
      locationName: 'Gudang Utama',
      locationType: 'Gudang',
      usedSku: 1,
      maxSku: 35,
      description: 'Penyimpanan kabel HDMI dan roll kabel LAN Cat6',
    ),
    RakItem(
      id: '22222222-2222-4222-8222-000000000005',
      name: 'Rak D-01 (Display Cabang)',
      code: 'RAK-D01',
      locationName: 'Cabang Selatan',
      locationType: 'Cabang',
      usedSku: 2,
      maxSku: 30,
      description: 'Rak etalase display cabang selatan',
    ),
    RakItem(
      id: '22222222-2222-4222-8222-000000000006',
      name: 'Rak D-02 (Aksesoris Cabang)',
      code: 'RAK-D02',
      locationName: 'Cabang Selatan',
      locationType: 'Cabang',
      usedSku: 1,
      maxSku: 25,
      description: 'Rak stok cadangan aksesoris cabang selatan',
    ),
  ].obs;

  /// Inisialisasi controller: muat daftar rak dari Isar dan pantau pembaruan sync.
  @override
  void onInit() {
    super.onInit();
    loadFromIsar();
    if (Get.isRegistered<SyncEngine>()) {
      ever<int>(SyncEngine.to.dataVersion, (_) => loadFromIsar());
    }
  }

  /// Memuat ulang seluruh rak aktif dari Isar ke observable `racks`.
  Future<void> loadFromIsar() async {
    final rows = await MasterRepository.getRacks();
    debugPrint('[RakController] loadFromIsar -> count=${rows.length}');
    if (rows.isEmpty) return;
    racks.assignAll(rows.map((e) => RakItem(
          id: e.rack.id,
          name: e.rack.namaRak,
          code: e.rack.kodeRak,
          locationName: e.warehouseName,
          locationType: e.rack.locationType,
          usedSku: e.usedSku,
          maxSku: e.rack.maxSku,
          description: e.rack.deskripsi,
          isActive: e.rack.isActive,
        )));
  }

  /// Menyinkronkan data rak dengan Supabase lalu memuat ulang dari Isar.
  Future<void> refreshRacks() async {
    debugPrint('[RakController][BUTTON] Refresh daftar rak (sync + pull)');
    if (Get.isRegistered<SyncEngine>() && SyncEngine.to.isOnline.value) {
      await SyncEngine.to.syncAndPull();
    }
    await loadFromIsar();
  }

  List<RakItem> get filteredRacks {
    final q = searchQuery.value.toLowerCase();
    final loc = selectedLocationFilter.value;
    return racks.where((r) {
      final matchQ = q.isEmpty ||
          r.name.toLowerCase().contains(q) ||
          r.code.toLowerCase().contains(q);
      final matchLoc = loc == 'Semua' || r.locationName == loc;
      return matchQ && matchLoc;
    }).toList();
  }

  /// Mengubah status aktif/nonaktif rak lalu menyinkronkan ke Supabase.
  Future<void> toggleRackActive(RakItem item) async {
    item.isActive = !item.isActive;
    debugPrint('[RakController][BUTTON] Toggle aktif rak ${item.code} -> ${item.isActive}');
    racks.refresh();
    await MasterRepository.saveRack(
      id: item.id,
      namaRak: item.name,
      kodeRak: item.code,
      warehouseName: item.locationName,
      locationType: item.locationType,
      maxSku: item.maxSku,
      deskripsi: item.description,
      isActive: item.isActive,
    );
  }

  /// Menyimpan rak baru atau perubahan edit rak ke Isar dan Supabase.
  Future<void> saveRack({
    RakItem? editing,
    required String name,
    required String code,
    required String locationName,
    required int maxSku,
    required String description,
  }) async {
    final cleanName = name.trim();
    debugPrint(
      '[RakController][BUTTON] Simpan Rak (${editing != null ? "EDIT" : "CREATE"}): '
      'nama="$cleanName", kode="$code", lokasi="$locationName"',
    );
    if (cleanName.isEmpty) {
      debugPrint('[RakController][POPUP] Form Belum Lengkap: Nama Rak kosong');
      Get.snackbar('Form Belum Lengkap', 'Nama Rak wajib diisi.',
          snackPosition: SnackPosition.TOP, margin: const EdgeInsets.all(16));
      return;
    }

    final locType = locationOptions
        .firstWhere((e) => e.name == locationName,
            orElse: () => locationOptions.first)
        .type;
    final finalCode = code.trim().isNotEmpty
        ? code.trim().toUpperCase()
        : 'RAK-${(racks.length + 1).toString().padLeft(3, '0')}';
    final finalMax = maxSku > 0 ? maxSku : (editing?.maxSku ?? 50);
    final finalDesc = description.trim().isEmpty
        ? 'Rak penyimpanan $locationName'
        : description.trim();

    final saved = await MasterRepository.saveRack(
      id: editing?.id,
      namaRak: cleanName,
      kodeRak: finalCode,
      warehouseName: locationName,
      locationType: locType,
      maxSku: finalMax,
      deskripsi: finalDesc,
      isActive: editing?.isActive ?? true,
    );

    if (saved != null) {
      await loadFromIsar();
      return;
    }

    // Fallback in-memory untuk demo UI / widget test
    if (editing != null) {
      editing.name = cleanName;
      editing.code = finalCode;
      editing.locationName = locationName;
      editing.locationType = locType;
      editing.maxSku = finalMax;
      editing.description = finalDesc;
      racks.refresh();
      return;
    }
    racks.insert(
      0,
      RakItem(
        id: 'r_${DateTime.now().millisecondsSinceEpoch}',
        name: cleanName,
        code: finalCode,
        locationName: locationName,
        locationType: locType,
        maxSku: finalMax,
        description: finalDesc,
      ),
    );
  }

  /// Mengecek syarat Delete Guard: rak hanya boleh dihapus jika `usedSku == 0`.
  bool canDelete(RakItem item) => item.usedSku == 0;

  /// Menghapus rak secara soft-delete (`deleted_at`) bila lolos Delete Guard.
  Future<void> deleteRack(RakItem item) async {
    if (!canDelete(item)) {
      debugPrint(
        '[RakController][BLOCKED] Delete Guard menolak hapus ${item.code} (usedSku=${item.usedSku})',
      );
      return;
    }
    debugPrint('[RakController][BUTTON] Hapus Rak (soft-delete): ${item.code} id=${item.id}');
    await MasterRepository.softDeleteRack(item.id);
    racks.remove(item);
    debugPrint('[RakController][POPUP] Rak Dihapus: ${item.name}');
    Get.snackbar('Rak Dihapus', '${item.name} berhasil dihapus.',
        snackPosition: SnackPosition.BOTTOM, margin: const EdgeInsets.all(16));
  }
}
