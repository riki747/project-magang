import 'package:isar_community/isar.dart';

part 'transaction_collections.g.dart';

/// ============================================================================
/// KOLEKSI ISAR - MODUL 2 & 3: SIKLUS PENJUALAN & PEMBELIAN (SYNC SUPABASE)
/// ============================================================================

@collection
class SalesInvoiceLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.invoices.id

  @Index(unique: true, replace: true)
  late String noInvoice;
  late String customerName;
  String customerAddress = '';
  late DateTime tanggalInvoice;
  bool isWalkIn = false;
  String catatan = '';
  // menunggu_packing | sudah_dipacking | dikirim | selesai
  String status = 'menunggu_packing';

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@collection
class InvoiceItemLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.invoice_items.id

  @Index()
  late String invoiceId; // UUID -> public.invoices.id
  @Index()
  late String productId; // UUID -> public.products.id

  int qtyDipesan = 1;
  // Unit | Pcs | Set | Pack | Box | Dus | Roll | Meter
  String satuan = 'Pcs';
  String catatan = '';

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@embedded
class PackingItemEmbed {
  late String productId; // UUID -> public.products.id
  String koliLabel = 'Koli-1';
  int qtyPacked = 1;
  String satuan = 'Pcs';
  String dimensiPLT = '';
  String catatan = '';
}

@collection
class PackingLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.packings.id

  @Index(unique: true, replace: true)
  late String noPacking;
  @Index()
  late String invoiceId; // UUID -> public.invoices.id
  String? officerId; // UUID -> public.warehouse_officers.id
  late DateTime tanggalPacking;
  int totalKoli = 1;
  String catatan = '';
  // draf | sudah_dipacking | dibatalkan
  String status = 'sudah_dipacking';
  List<PackingItemEmbed> items = [];

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@collection
class DeliveryOrderLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.delivery_orders.id

  @Index(unique: true, replace: true)
  late String noSj;
  @Index()
  late String packingId; // UUID -> public.packings.id
  late String warehouseId; // UUID -> public.warehouses.id
  String? officerId;
  late DateTime tanggalKirim;
  String jenisPengiriman = 'Ekspedisi / Kurir';
  String ekspedisi = '';
  String noResi = '';
  String namaSupir = '';
  String noPolisi = '';
  late String penerimaNama;
  String alamatKirim = '';
  String catatan = '';
  // dalam_pengiriman | dikonfirmasi_pod
  String status = 'dalam_pengiriman';

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@collection
class PodLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.proof_of_deliveries.id

  @Index(unique: true, replace: true)
  late String deliveryOrderId; // UUID -> public.delivery_orders.id
  late String namaPenerima;
  // baik | kurang | rusak
  String kondisiBarang = 'baik';
  String? localPhotoPath; // Path foto kamera lokal sebelum upload Storage
  String? fotoBuktiUrl; // URL bucket `pod-evidences`
  late DateTime tanggalPod;

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@embedded
class PrItemEmbed {
  late String productId; // UUID -> public.products.id
  int qtyDiminta = 1;
  int remainingQty = 1;
  String satuan = 'Pcs';
  String catatan = '';
}

@collection
class PurchaseRequestLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.purchase_requests.id

  @Index(unique: true, replace: true)
  late String noPr;
  String? noPoReferensi;
  late String warehouseId; // UUID -> public.warehouses.id
  String? supplierId; // UUID -> public.suppliers.id
  String? officerId;
  late DateTime tanggalPr;
  late DateTime tanggalPengiriman;
  String catatan = '';
  String? lampiranFile; // Opsional (nullable text, tanpa wajib upload Storage)
  // draf | menunggu_persetujuan | disetujui_po
  String status = 'menunggu_persetujuan';
  List<PrItemEmbed> items = [];

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@embedded
class GrnItemEmbed {
  late String productId; // UUID -> public.products.id
  int qtyPo = 0;
  int qtyAwal = 0;
  int qtyDiterima = 0;
  String satuan = 'Pcs';
  // baik | kurang | rusak_sebagian
  String kondisi = 'baik';
}

@collection
class GoodsReceiptLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.goods_receipt_notes.id

  @Index(unique: true, replace: true)
  late String noGrn;
  String? prId; // UUID -> public.purchase_requests.id
  late String noPo;
  late String noSuratJalan;
  late String supplierId; // UUID -> public.suppliers.id
  late String warehouseId; // UUID -> public.warehouses.id
  String? officerId;
  String kurir = 'Kurir Internal';
  late DateTime tanggalTerima;
  late DateTime receivedAt;
  // baik | kurang | rusak_sebagian
  String kondisi = 'baik';
  String catatan = '';
  // diterima | dikoreksi
  String status = 'diterima';
  List<GrnItemEmbed> items = [];

  String syncStatus = 'synced';
  late DateTime updatedAt;
}

@collection
class GrnCorrectionLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID -> public.grn_corrections.id

  @Index()
  late String grnId; // UUID -> public.goods_receipt_notes.id
  late String productId; // UUID -> public.products.id
  int qtySebelum = 0;
  int qtySesudah = 0;
  late String alasanKoreksi;
  String? officerId;
  late DateTime correctedAt;

  String syncStatus = 'synced';
  late DateTime updatedAt;
}
