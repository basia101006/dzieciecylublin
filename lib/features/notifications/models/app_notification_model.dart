import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_notification_model.freezed.dart';

enum AppNotificationType {
  message,
  listingMatch,
  listingWatched,
  reservation,
  reservationAccepted,
  reservationRejected,
  broadcast,
}

/// An in-app notification. Text is composed in the UI from the stored data so
/// it can be localized instead of being frozen in the database.
@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required AppNotificationType type,
    required DateTime createdAt,
    @Default(false) bool isRead,
    @Default('') String peerName,
    @Default('') String listingTitle,
    @Default('') String searchQuery,
    @Default('') String searchCategory,
    String? listingId,
    String? conversationId,
  }) = _AppNotification;
}
