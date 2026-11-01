import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to the per-user notification channel preferences.
abstract class NotificationPreferencesDataSource {
  Stream<Map<String, dynamic>?> watchPreferences(String userId);

  Future<void> upsertPreferences(String userId, Map<String, dynamic> fields);
}

class SupabaseNotificationPreferencesDataSource
    implements NotificationPreferencesDataSource {
  SupabaseNotificationPreferencesDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__notification_preferences';

  final SupabaseClient _supabaseClient;

  @override
  Stream<Map<String, dynamic>?> watchPreferences(String userId) {
    debugPrint(
      'ℹ️ [NotificationPreferencesDataSource] watchPreferences userId=$userId',
    );
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['user_id'])
        .eq('user_id', userId)
        .map(
          (rows) => rows.isEmpty ? null : Map<String, dynamic>.from(rows.first),
        );
  }

  @override
  Future<void> upsertPreferences(
    String userId,
    Map<String, dynamic> fields,
  ) async {
    try {
      await _supabaseClient.from(_table).upsert({'user_id': userId, ...fields});
    } catch (error) {
      debugPrint(
        '❌ [NotificationPreferencesDataSource] upsertPreferences error: $error',
      );
      rethrow;
    }
  }
}

class PreviewNotificationPreferencesDataSource
    implements NotificationPreferencesDataSource {
  final _controllers = <String, BehaviorSubject<Map<String, dynamic>?>>{};

  @override
  Stream<Map<String, dynamic>?> watchPreferences(String userId) {
    debugPrint(
      'ℹ️ [PreviewNotificationPreferencesDataSource] watchPreferences '
      'userId=$userId',
    );
    return _controllerFor(userId).stream;
  }

  @override
  Future<void> upsertPreferences(
    String userId,
    Map<String, dynamic> fields,
  ) async {
    _controllerFor(userId).add(Map<String, dynamic>.from(fields));
  }

  BehaviorSubject<Map<String, dynamic>?> _controllerFor(String userId) {
    return _controllers.putIfAbsent(
      userId,
      () => BehaviorSubject<Map<String, dynamic>?>.seeded({
        'user_id': userId,
        'messages_channel': 'inApp',
        'listings_channel': 'inApp',
        'watched_channel': 'inApp',
        'reservations_channel': 'inApp',
      }),
    );
  }
}
