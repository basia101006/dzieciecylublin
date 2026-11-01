import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/notification_channel.dart';
import '../../models/notification_preferences_model.dart';
import '../datasources/notification_preferences_data_source.dart';

abstract class NotificationPreferencesRepository {
  Stream<NotificationPreferences> watchPreferences(String userId);

  Future<void> savePreferences(
    String userId,
    NotificationPreferences preferences,
  );
}

@LazySingleton(as: NotificationPreferencesRepository)
class NotificationPreferencesRepositoryImpl
    implements NotificationPreferencesRepository {
  NotificationPreferencesRepositoryImpl(this._dataSource);

  final NotificationPreferencesDataSource _dataSource;

  @override
  Stream<NotificationPreferences> watchPreferences(String userId) {
    return _dataSource.watchPreferences(userId).map(_mapPreferences);
  }

  @override
  Future<void> savePreferences(
    String userId,
    NotificationPreferences preferences,
  ) async {
    try {
      await _dataSource.upsertPreferences(userId, {
        'messages_channel': _channelToRow(preferences.messages),
        'listings_channel': _channelToRow(preferences.listings),
        'watched_channel': _channelToRow(preferences.watched),
        'reservations_channel': _channelToRow(preferences.reservations),
      });
    } catch (error) {
      debugPrint(
        '❌ [NotificationPreferencesRepository] savePreferences error: $error',
      );
      rethrow;
    }
  }

  NotificationPreferences _mapPreferences(Map<String, dynamic>? raw) {
    if (raw == null) return const NotificationPreferences();

    return NotificationPreferences(
      messages: _channelFromRow(raw['messages_channel'] as String?),
      listings: _channelFromRow(raw['listings_channel'] as String?),
      watched: _channelFromRow(raw['watched_channel'] as String?),
      reservations: _channelFromRow(raw['reservations_channel'] as String?),
    );
  }

  String _channelToRow(NotificationChannel channel) {
    return switch (channel) {
      NotificationChannel.inApp => 'inApp',
      NotificationChannel.email => 'email',
      NotificationChannel.both => 'both',
      NotificationChannel.off => 'off',
    };
  }

  NotificationChannel _channelFromRow(String? raw) {
    return switch (raw) {
      'email' => NotificationChannel.email,
      'both' => NotificationChannel.both,
      'off' => NotificationChannel.off,
      _ => NotificationChannel.inApp,
    };
  }
}
