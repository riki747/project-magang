import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'collections/local_only_collections.dart';
import 'collections/master_collections.dart';
import 'collections/ops_collections.dart';
import 'collections/transaction_collections.dart';

/// ============================================================================
/// ISAR SERVICE - Database Lokal Offline-First (StockMaster WMS)
/// ============================================================================
/// Mengelola pembukaan instance tunggal Isar DB dengan seluruh 25 skema:
/// - 20 koleksi sinkron (UUID, `syncStatus`, `updatedAt`, + `deletedAt` pada
///   ke-4 tabel master: warehouses, racks, categories, products)
/// - 5 koleksi lokal-only (AppSettings, PrinterSettings, PrintQueue,
///   AuthSession, SyncQueue)
///
/// Aman untuk widget test / environment desktop: bila Isar native lib gagal
/// dimuat, service menandai `isReady = false` tanpa melempar crash UI.
/// ============================================================================
class IsarService extends GetxService {
  static IsarService get to => Get.find<IsarService>();

  Isar? _isar;
  final isReady = false.obs;

  Isar get db {
    final instance = _isar;
    if (instance == null) {
      throw StateError('Isar DB belum diinisialisasi.');
    }
    return instance;
  }

  Isar? get maybeDb => _isar;

  static const List<CollectionSchema<dynamic>> schemas = [
    // Master Data & Inventori
    WarehouseLocalSchema,
    RackLocalSchema,
    CategoryLocalSchema,
    SupplierLocalSchema,
    OfficerProfileLocalSchema,
    ProductLocalSchema,
    InventoryLocalSchema,
    // Transaksi Penjualan & Pembelian
    SalesInvoiceLocalSchema,
    InvoiceItemLocalSchema,
    PackingLocalSchema,
    DeliveryOrderLocalSchema,
    PodLocalSchema,
    PurchaseRequestLocalSchema,
    GoodsReceiptLocalSchema,
    GrnCorrectionLocalSchema,
    // Opname, Aging Batch, Kartu Stok, Tugas WMS & Notifikasi
    StockBatchLocalSchema,
    StockOpnameLocalSchema,
    InventoryLogLocalSchema,
    WmsTaskLocalSchema,
    NotificationLocalSchema,
    // Lokal-Only (tidak sync ke Supabase)
    AppSettingsLocalSchema,
    PrinterSettingsLocalSchema,
    PrintQueueLocalSchema,
    AuthSessionLocalSchema,
    SyncQueueLocalSchema,
  ];

  Future<IsarService> init() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      _isar = Isar.getInstance('stockmaster_wms') ??
          await Isar.open(
            schemas,
            name: 'stockmaster_wms',
            directory: dir.path,
            inspector: kDebugMode,
          );
      isReady.value = true;
    } catch (e) {
      debugPrint('[IsarService] Mode demo tanpa Isar native: $e');
      isReady.value = false;
    }
    return this;
  }

  /// Helper menjalankan mutasi atomik di Isar
  Future<T?> writeTxnSafe<T>(Future<T> Function(Isar isar) action) async {
    final instance = _isar;
    if (instance == null) return null;
    return instance.writeTxn(() => action(instance));
  }
}
