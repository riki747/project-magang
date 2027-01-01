import 'package:isar_community/isar.dart';

part 'local_only_collections.g.dart';

/// ============================================================================
/// KOLEKSI ISAR KHUSUS LOKAL PERANGKAT (TIDAK DISINKRONKAN KE SUPABASE)
/// ============================================================================
/// Berisi preferensi UI/tema, konfigurasi printer thermal Bluetooth, antrean
/// sementara cetak label barcode, cache sesi login offline, serta outbox
/// antrean sinkronisasi (`SyncQueueLocal`).
/// ============================================================================

@collection
class AppSettingsLocal {
  Id isarId = 0; // Singleton row

  String themeMode = 'light'; // light | dark | system
  int primaryColorArgb = 0xFF0E7C61;
  bool isOnlineMode = true;
  DateTime? lastSyncAt;
}

@collection
class PrinterSettingsLocal {
  Id isarId = 0; // Singleton row

  String printerName = 'Printer Thermal 58mm • Terhubung';
  String selectedLabelSize = '40×30 mm';
  String? bluetoothMac;
}

@collection
class PrintQueueLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String productId; // UUID referensi produk
  late String skuSnapshot;
  late String nameSnapshot;
  int qty = 1;
}

@collection
class AuthSessionLocal {
  Id isarId = 0; // Singleton row

  String? officerId; // UUID -> public.warehouse_officers.id
  String? email;
  String? activeWarehouseId; // UUID -> public.warehouses.id
  DateTime? lastLoginAt;
}

/// Outbox transaksi offline yang menunggu dikirim ke Supabase
@collection
class SyncQueueLocal {
  Id isarId = Isar.autoIncrement;

  @Index(unique: true, replace: true)
  late String id; // UUID v4 operasi

  @Index()
  late String entityType; // Nama tabel Supabase, cth: 'products', 'delivery_orders'
  late String entityId; // UUID record target
  // create | update | delete | upload_media | rpc_stock_mutation
  late String operation;
  late String payloadJson; // JSON ter-serialisasi
  int retryCount = 0;
  String? lastError;
  // pending | processing | failed
  @Index()
  String status = 'pending';
  late DateTime createdAt;
}
