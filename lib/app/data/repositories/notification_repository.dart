import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:isar_community/isar.dart';

import '../../modules/notifikasi/controllers/notifikasi_controller.dart';
import '../local/collections/ops_collections.dart';
import '../local/isar_service.dart';
import '../sync/sync_engine.dart';
import 'sales_cycle_repository.dart';

/// ============================================================================
/// NOTIFICATION REPOSITORY - Notifikasi Gudang (Isar <-> Supabase)
/// ============================================================================
/// - Pull daftar notifikasi dari `public.notifications` ke `NotificationLocal`.
/// - Menyimpan status baca (`is_read = true`) secara offline-first baik per
///   item maupun batch "Tandai Semua Dibaca", lalu sync ke Supabase.
/// ============================================================================
class NotificationRepository {
  NotificationRepository._();

  static Isar? get _isar =>
      Get.isRegistered<IsarService>() ? IsarService.to.maybeDb : null;

  static SyncEngine? get _sync =>
      Get.isRegistered<SyncEngine>() ? SyncEngine.to : null;

  static bool get hasLocalData => _isar != null;

  static NotifType _typeFromDb(String raw) => switch (raw) {
        'purchase_grn' => NotifType.purchaseGrn,
        'low_stock_alert' => NotifType.lowStockAlert,
        'transfer_task' => NotifType.transferTask,
        'delivery_pod' => NotifType.deliveryPod,
        'opname_result' => NotifType.opnameResult,
        _ => NotifType.packing,
      };

  static String _formatTimeAgo(DateTime createdAt) {
    final now = DateTime.now();
    final local = createdAt.toLocal();
    final diff = now.difference(local);
    if (diff.inMinutes < 1) return 'Baru saja';
    if (diff.inMinutes < 60) return '${diff.inMinutes} mnt yang lalu';
    if (diff.inHours < 24) return '${diff.inHours} jam yang lalu';
    if (diff.inDays == 1) return 'Kemarin';
    return SalesCycleRepository.formatShortDate(local);
  }

  /// Memuat seluruh notifikasi dari Isar (terbaru di atas).
  static Future<List<AppNotification>> loadNotifications() async {
    final isar = _isar;
    if (isar == null) return const [];

    final rows = await isar.notificationLocals.where().findAll();
    if (rows.isEmpty) return const [];

    rows.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return rows
        .map((n) => AppNotification(
              id: n.id,
              title: n.title,
              message: n.message,
              timeAgo: _formatTimeAgo(n.createdAt),
              sourceModule: n.sourceModule,
              category: n.category,
              refCode: n.refCode,
              actionLabel: n.actionLabel,
              actionHint: n.actionHint,
              type: _typeFromDb(n.notifType),
              isAlert: n.isAlert,
              isRead: n.isRead,
            ))
        .toList();
  }

  /// Menghitung jumlah notifikasi yang belum dibaca langsung dari Isar.
  static Future<int> getUnreadCount() async {
    final isar = _isar;
    if (isar == null) return 0;
    return isar.notificationLocals.filter().isReadEqualTo(false).count();
  }

  /// Menandai 1 notifikasi sebagai sudah dibaca di Isar & Supabase.
  static Future<bool> markAsRead(String notifId) async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return false;

    final row = await isar.notificationLocals.getById(notifId);
    if (row == null || row.isRead) return false;

    row
      ..isRead = true
      ..syncStatus = 'pending_update'
      ..updatedAt = DateTime.now().toUtc();
    await isar.writeTxn(() async => isar.notificationLocals.put(row));

    final pushed = await sync.executeOrQueue(
      entityType: 'notifications',
      entityId: row.id,
      operation: 'update',
      payload: {'id': row.id, 'is_read': true},
    );
    debugPrint(
      '[NotificationRepo][PUSH][READ] ${row.id} -> ${pushed ? "OK" : "QUEUE"}',
    );
    return pushed;
  }

  /// Menandai seluruh notifikasi belum terbaca sebagai sudah dibaca secara batch.
  static Future<int> markAllAsRead() async {
    final isar = _isar;
    final sync = _sync;
    if (isar == null || sync == null) return 0;

    final unread =
        await isar.notificationLocals.filter().isReadEqualTo(false).findAll();
    if (unread.isEmpty) return 0;

    final now = DateTime.now().toUtc();
    await isar.writeTxn(() async {
      for (final row in unread) {
        row
          ..isRead = true
          ..syncStatus = 'pending_update'
          ..updatedAt = now;
        await isar.notificationLocals.put(row);
      }
    });

    for (final row in unread) {
      await sync.executeOrQueue(
        entityType: 'notifications',
        entityId: row.id,
        operation: 'update',
        payload: {'id': row.id, 'is_read': true},
      );
    }
    debugPrint(
      '[NotificationRepo][PUSH][READ_ALL] ${unread.length} notifikasi ditandai dibaca.',
    );
    return unread.length;
  }
}
