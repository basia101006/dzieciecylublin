import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to in-app notifications. Preview mode keeps the same
/// row shape in memory so the feature works before Supabase is configured.
abstract class NotificationDataSource {
  Stream<List<Map<String, dynamic>>> watchNotifications(String userId);

  Future<void> upsertNotification(String userId, Map<String, dynamic> fields);

  Future<void> markRead(String userId, String id);

  Future<void> markAllRead(String userId);
}

class SupabaseNotificationDataSource implements NotificationDataSource {
  SupabaseNotificationDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__notifications';

  final SupabaseClient _supabaseClient;

  @override
  Stream<List<Map<String, dynamic>>> watchNotifications(String userId) {
    debugPrint('ℹ️ [NotificationDataSource] watchNotifications userId=$userId');
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .map(
          (rows) => rows.map(Map<String, dynamic>.from).toList(growable: false),
        );
  }

  @override
  Future<void> upsertNotification(
    String userId,
    Map<String, dynamic> fields,
  ) async {
    try {
      await _supabaseClient.from(_table).upsert({'user_id': userId, ...fields});
    } catch (error) {
      debugPrint('❌ [NotificationDataSource] upsertNotification error: $error');
      rethrow;
    }
  }

  @override
  Future<void> markRead(String userId, String id) async {
    try {
      await _supabaseClient
          .from(_table)
          .update({'is_read': true})
          .eq('user_id', userId)
          .eq('id', id);
    } catch (error) {
      debugPrint('❌ [NotificationDataSource] markRead error: $error');
      rethrow;
    }
  }

  @override
  Future<void> markAllRead(String userId) async {
    try {
      await _supabaseClient
          .from(_table)
          .update({'is_read': true})
          .eq('user_id', userId)
          .eq('is_read', false);
    } catch (error) {
      debugPrint('❌ [NotificationDataSource] markAllRead error: $error');
      rethrow;
    }
  }
}

class PreviewNotificationDataSource implements NotificationDataSource {
  final _controllers = <String, BehaviorSubject<List<Map<String, dynamic>>>>{};

  @override
  Stream<List<Map<String, dynamic>>> watchNotifications(String userId) {
    debugPrint(
      'ℹ️ [PreviewNotificationDataSource] watchNotifications userId=$userId',
    );
    return _controllerFor(userId).stream;
  }

  @override
  Future<void> upsertNotification(
    String userId,
    Map<String, dynamic> fields,
  ) async {
    final controller = _controllerFor(userId);
    final id = fields['id'];
    if (controller.value.any((row) => row['id'] == id)) return;

    controller.add([Map<String, dynamic>.from(fields), ...controller.value]);
  }

  @override
  Future<void> markRead(String userId, String id) async {
    final controller = _controllerFor(userId);
    controller.add(
      controller.value
          .map(
            (row) => row['id'] == id
                ? {...row, 'is_read': true}
                : Map<String, dynamic>.from(row),
          )
          .toList(growable: false),
    );
  }

  @override
  Future<void> markAllRead(String userId) async {
    final controller = _controllerFor(userId);
    controller.add(
      controller.value
          .map((row) => {...row, 'is_read': true})
          .toList(growable: false),
    );
  }

  BehaviorSubject<List<Map<String, dynamic>>> _controllerFor(String userId) {
    return _controllers.putIfAbsent(
      userId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        const <Map<String, dynamic>>[],
      ),
    );
  }
}
