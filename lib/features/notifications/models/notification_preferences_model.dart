import 'package:freezed_annotation/freezed_annotation.dart';

import 'notification_channel.dart';

part 'notification_preferences_model.freezed.dart';

/// Per-user notification channels. Each notification kind can be delivered
/// in-app or turned off.
@freezed
abstract class NotificationPreferences with _$NotificationPreferences {
  const NotificationPreferences._();

  const factory NotificationPreferences({
    @Default(NotificationChannel.inApp) NotificationChannel messages,
    @Default(NotificationChannel.inApp) NotificationChannel listings,
    @Default(NotificationChannel.inApp) NotificationChannel watched,
    @Default(NotificationChannel.inApp) NotificationChannel reservations,
  }) = _NotificationPreferences;

  bool get inAppMessages => messages == NotificationChannel.inApp;

  bool get inAppListings => listings == NotificationChannel.inApp;

  bool get inAppWatched => watched == NotificationChannel.inApp;

  bool get inAppReservations => reservations == NotificationChannel.inApp;
}
