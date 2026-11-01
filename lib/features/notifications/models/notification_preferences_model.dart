import 'package:freezed_annotation/freezed_annotation.dart';

import 'notification_channel.dart';

part 'notification_preferences_model.freezed.dart';

/// Per-user notification channels. E-mail delivery is stored here and will be
/// handled by the backend once it is wired up; the app currently only renders
/// in-app notifications.
@freezed
abstract class NotificationPreferences with _$NotificationPreferences {
  const NotificationPreferences._();

  const factory NotificationPreferences({
    @Default(NotificationChannel.inApp) NotificationChannel messages,
    @Default(NotificationChannel.inApp) NotificationChannel listings,
    @Default(NotificationChannel.inApp) NotificationChannel watched,
    @Default(NotificationChannel.inApp) NotificationChannel reservations,
  }) = _NotificationPreferences;

  bool get inAppMessages =>
      messages == NotificationChannel.inApp ||
      messages == NotificationChannel.both;

  bool get inAppListings =>
      listings == NotificationChannel.inApp ||
      listings == NotificationChannel.both;

  bool get inAppWatched =>
      watched == NotificationChannel.inApp ||
      watched == NotificationChannel.both;

  bool get inAppReservations =>
      reservations == NotificationChannel.inApp ||
      reservations == NotificationChannel.both;

  bool get emailMessages =>
      messages == NotificationChannel.email ||
      messages == NotificationChannel.both;

  bool get emailListings =>
      listings == NotificationChannel.email ||
      listings == NotificationChannel.both;

  bool get emailWatched =>
      watched == NotificationChannel.email ||
      watched == NotificationChannel.both;

  bool get emailReservations =>
      reservations == NotificationChannel.email ||
      reservations == NotificationChannel.both;
}
