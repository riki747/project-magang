import 'package:isar_community/isar.dart';

part 'master_collections.g.dart';

/// ============================================================================
/// KOLEKSI ISAR - MODUL 1: MASTER DATA & INVENTORI (SYNC KE SUPABASE)
/// ============================================================================
/// Konvensi wajib offline-first:
/// - `isarId`     : PK internal Isar (auto-increment lokal perangkat saja).
/// - `id`         : UUID v4 (String) yang sama persis dengan PK UUID PostgreSQL.
/// - `syncStatus` : 'synced' | 'pending_create' | 'pending_update' | 'pending_delete'
/// - `updatedAt`  : UTC DateTime untuk delta pull & resolusi konflik LWW.
/// - `deletedAt`  : Terpasang pada ke-4 master (`warehouses`, `racks`,
///                  `categories`, `products`) untuk menjaga integritas histori.
/// ============================================================================

@collection
class WarehouseLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.warehouses.id

  @Index(unique: true, replace: true)
  late String kodeGudang;
  late String namaGudang;
  late String lokasiCabang;
  String? alamat;
  int maxSkuCapacity = 100;
  bool isActive = true;

  String syncStatus = 'synced';
  late DateTime updatedAt;
  DateTime? deletedAt; // Soft-delete (Read-Only di Role Gudang)
}

@collection
class RackLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.racks.id

  @Index()
  late String warehouseId; // UUID -> public.warehouses.id

  @Index(unique: true, replace: true)
  late String kodeRak;
  late String namaRak;
  String locationType = 'Gudang'; // 'Gudang' | 'Cabang'
  int maxSku = 50;
  String deskripsi = '';
  bool isActive = true;

  String syncStatus = 'synced';
  late DateTime updatedAt;
  DateTime? deletedAt; // Soft-delete di belakang layar (Delete Guard di UI)
}

@collection
class CategoryLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.categories.id

  @Index(unique: true, replace: true)
  late String kodeKategori;
  late String namaKategori;
  String tipe = 'Barang'; // 'Barang' | 'Jasa'
  String locationScope = 'Semua Lokasi';
  String deskripsi = '';
  bool isActive = true;

  String syncStatus = 'synced';
  late DateTime updatedAt;
  DateTime? deletedAt; // Soft-delete di belakang layar (Delete Guard di UI)
}

@collection
class SupplierLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.suppliers.id

  @Index(unique: true, replace: true)
  late String kodePemasok;
  late String namaPemasok;
  late String kategoriUtama;
  String alamatWilayah = '';
  String leadTime = '1-3 Hari';
  bool isActive = true;

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@collection
class OfficerProfileLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.warehouse_officers.id

  String? authUserId; // UUID -> auth.users.id
  late String employeeCode;
  late String namaLengkap;
  @Index(unique: true, replace: true)
  late String email;
  String role = 'gudang';
  String? warehouseId; // UUID -> public.warehouses.id
  String? localPhotoPath; // Path lokal HP sebelum upload ke bucket `avatars`
  String? avatarUrl; // URL publik/signed Supabase Storage
  String status = 'Aktif';
  DateTime? joinedAt;
  DateTime? lastLoginAt;

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@collection
class ProductLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.products.id

  @Index(unique: true, replace: true)
  late String sku;
  @Index()
  String? barcode;
  late String namaProduk;

  @Index()
  late String categoryId; // UUID -> public.categories.id
  String? supplierId; // UUID -> public.suppliers.id
  String? defaultRackId; // UUID -> public.racks.id

  String merek = 'Standar';
  // Satuan elektronik terkunci: Unit | Pcs | Set | Pack | Box | Dus | Roll | Meter
  String satuan = 'Pcs';
  String taxType = 'Pajak Eksklusif';
  int taxPercent = 11;
  String typeLabel = 'Standar';
  int minStok = 10;

  // Tetap disimpan di DB untuk arsitektur multi-role ERP, disembunyikan di UI Gudang
  double hargaBeli = 0;
  double hargaJual = 0;

  int posMinQty = 1;
  int posMaxQty = 50;
  int b2bMinQty = 5;
  int b2bMaxQty = 500;
  String deskripsi = '';
  String? localPhotoPath; // Path kamera/galeri lokal sebelum sync Storage
  String? photoUrl; // URL bucket `product-images`
  bool isActive = true;

  String syncStatus = 'synced';
  late DateTime updatedAt;
  DateTime? deletedAt; // Soft-delete -> tampil di Tong Sampah Produk
}

@collection
class InventoryLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.inventory.id

  @Index()
  late String productId; // UUID -> public.products.id
  @Index()
  late String warehouseId; // UUID -> public.warehouses.id
  @Index()
  late String rackId; // UUID -> public.racks.id

  int qtyStok = 0;
  int maxCapacity = 1000;

  String syncStatus = 'synced';
  late DateTime updatedAt;
}
