import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/app_notification_model.dart';
import '../datasources/notification_data_source.dart';

abstract class NotificationRepository {
  Stream<List<AppNotification>> watchNotifications(String userId);

  Future<void> addNotification(String userId, AppNotification notification);

  Future<void> markRead(String userId, String id);

  Future<void> markAllRead(String userId);
}

@LazySingleton(as: NotificationRepository)
class NotificationRepositoryImpl implements NotificationRepository {
  NotificationRepositoryImpl(this._dataSource);

  final NotificationDataSource _dataSource;

  @override
  Stream<List<AppNotification>> watchNotifications(String userId) {
    return _dataSource
        .watchNotifications(userId)
        .map((rows) => rows.map(_mapNotification).toList(growable: false));
  }

  @override
  Future<void> addNotification(
    String userId,
    AppNotification notification,
  ) async {
    try {
      await _dataSource.upsertNotification(userId, {
        'id': notification.id,
        'type': _typeToRow(notification.type),
        'peer_name': notification.peerName,
        'listing_title': notification.listingTitle,
        'search_query': notification.searchQuery,
        'search_category': notification.searchCategory,
        'listing_id': notification.listingId,
        'conversation_id': notification.conversationId,
        'created_at': notification.createdAt.toUtc().toIso8601String(),
        'is_read': notification.isRead,
      });
    } catch (error) {
      debugPrint('❌ [NotificationRepository] addNotification error: $error');
      rethrow;
    }
  }

  @override
  Future<void> markRead(String userId, String id) async {
    try {
      await _dataSource.markRead(userId, id);
    } catch (error) {
      debugPrint('❌ [NotificationRepository] markRead error: $error');
      rethrow;
    }
  }

  @override
  Future<void> markAllRead(String userId) async {
    try {
      await _dataSource.markAllRead(userId);
    } catch (error) {
      debugPrint('❌ [NotificationRepository] markAllRead error: $error');
      rethrow;
    }
  }

  AppNotification _mapNotification(Map<String, dynamic> raw) {
    return AppNotification(
      id: raw['id'] as String? ?? '',
      type: _typeFromRow(raw['type'] as String?),
      createdAt:
          DateTime.tryParse(raw['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      isRead: raw['is_read'] as bool? ?? false,
      peerName: raw['peer_name'] as String? ?? '',
      listingTitle: raw['listing_title'] as String? ?? '',
      searchQuery: raw['search_query'] as String? ?? '',
      searchCategory: raw['search_category'] as String? ?? '',
      listingId: raw['listing_id'] as String?,
      conversationId: raw['conversation_id'] as String?,
    );
  }

  String _typeToRow(AppNotificationType type) {
    return switch (type) {
      AppNotificationType.message => 'message',
      AppNotificationType.listingMatch => 'listing_match',
      AppNotificationType.listingWatched => 'listing_watched',
      AppNotificationType.reservation => 'reservation',
      AppNotificationType.reservationAccepted => 'reservation_accepted',
      AppNotificationType.reservationRejected => 'reservation_rejected',
      AppNotificationType.broadcast => 'broadcast',
    };
  }

  AppNotificationType _typeFromRow(String? raw) {
    return switch (raw) {
      'message' => AppNotificationType.message,
      'listing_watched' => AppNotificationType.listingWatched,
      'reservation' => AppNotificationType.reservation,
      'reservation_accepted' => AppNotificationType.reservationAccepted,
      'reservation_rejected' => AppNotificationType.reservationRejected,
      'broadcast' => AppNotificationType.broadcast,
      _ => AppNotificationType.listingMatch,
    };
  }
}
