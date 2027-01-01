import 'package:isar_community/isar.dart';

part 'ops_collections.g.dart';

/// ============================================================================
/// KOLEKSI ISAR - MODUL 4 & 5: OPNAME, BATCH UMUR, KARTU STOK, TUGAS WMS & NOTIF
/// ============================================================================

@collection
class StockBatchLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.stock_batches.id

  @Index()
  late String productId; // UUID -> public.products.id
  late String warehouseId;
  late String rackId;
  String? grnId;
  late DateTime receivedAt;
  int qtyRemaining = 0;

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@embedded
class OpnameItemEmbed {
  late String productId; // UUID -> public.products.id
  int qtySistem = 0;
  int qtyFisik = 0;
  int selisih = 0;
  // sesuai | surplus | susut
  String statusItem = 'sesuai';
}

@collection
class StockOpnameLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.stock_opnames.id

  @Index(unique: true, replace: true)
  late String noOpname;
  late DateTime tanggalOpname;
  late String warehouseId;
  String filterKategori = 'Semua Kategori';
  String filterMerek = 'Semua Merek';
  String? officerId;
  int totalItemDiperiksa = 0;
  int totalItemSusut = 0;
  int totalItemSurplus = 0;
  String catatan = '';
  // menghitung | selesai
  String status = 'menghitung';
  DateTime? completedAt;
  List<OpnameItemEmbed> items = [];

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

/// Kartu Stok (Immutable Append-Only Audit Ledger)
@collection
class InventoryLogLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.inventory_logs.id

  @Index()
  late String productId; // UUID -> public.products.id
  late String warehouseId;
  String? rackId;
  String? officerId;
  // Masuk | Keluar | Penyesuaian
  late String mutationCategory;
  // masuk_grn | koreksi_grn | keluar_sj | opname_surplus | opname_susut |
  // penyesuaian_manual | transfer_masuk | transfer_keluar | retur_pelanggan
  late String tipeMutasi;
  late String refDocNo;
  int qtySebelum = 0;
  int qtyPerubahan = 0;
  int qtySaldoAkhir = 0;
  String catatan = '';
  late DateTime createdAt;

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@embedded
class WmsTaskItemEmbed {
  late String productId; // UUID -> public.products.id
  String? rackAsalId;
  late String rackTujuanId;
  int qtyDiminta = 1;
  int qtyDiproses = 0;
  String satuan = 'Unit';
}

@collection
class WmsTaskLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.wms_tasks.id

  @Index(unique: true, replace: true)
  late String noTugas;
  // penyimpanan | transfer
  String tipeTugas = 'transfer';
  String docTypeLabel = 'Transfer Stok';
  late String warehouseId;
  String? createdById;
  String? assignedToId;
  String prioritas = 'Normal'; // Rendah | Normal | Tinggi
  late DateTime targetDate;
  int kemajuanPersen = 0;
  // menunggu | sedang_diproses | selesai | dibatalkan
  String status = 'menunggu';
  DateTime? startedAt;
  DateTime? finishedAt;
  List<WmsTaskItemEmbed> items = [];

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@collection
class NotificationLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.notifications.id

  String? warehouseId;
  String? recipientUserId;
  late String title;
  late String message;
  late String sourceModule;
  // Peringatan / Alert | Logistik | Tugas WMS
  late String category;
  String refCode = '';
  String actionLabel = 'Lihat Detail';
  String actionHint = '';
  // packing | purchase_grn | low_stock_alert | transfer_task | delivery_pod | opname_result
  late String notifType;
  bool isAlert = false;
  bool isRead = false;
  late DateTime createdAt;

  String syncStatus = 'synced';
  late DateTime updatedAt;
}
