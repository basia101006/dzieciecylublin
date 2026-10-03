import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class SharedUserDataSource {
  Stream<Map<String, dynamic>?> watchSharedUser(String userId);

  Future<Map<String, dynamic>?> getSharedUser(String userId);

  Future<void> upsertSharedUser(Map<String, dynamic> sharedUser);

  Future<Map<String, dynamic>> ensureSharedUser(String userId);
}

class SupabaseSharedUserDataSource implements SharedUserDataSource {
  SupabaseSharedUserDataSource(this._supabaseClient);

  final SupabaseClient _supabaseClient;

  @override
  Stream<Map<String, dynamic>?> watchSharedUser(String userId) {
    debugPrint(
      'ℹ️ [SharedUserDataSource] watchSharedUser subscribed userId=$userId',
    );
    return _supabaseClient
        .from('shared_users')
        .stream(primaryKey: ['id'])
        .eq('id', userId)
        .asyncExpand((rows) async* {
          debugPrint(
            'ℹ️ [SharedUserDataSource] watchSharedUser rows userId=$userId count=${rows.length}',
          );
          if (rows.isEmpty) {
            // Keep this stream read-only. The auth bootstrap is responsible
            // for creating the shell shared_users row after a successful auth
            // action.
            debugPrint(
              'ℹ️ [SharedUserDataSource] shared user missing userId=$userId',
            );
            yield null;
            return;
          }

          final sharedUser = Map<String, dynamic>.from(rows.first);
          debugPrint(
            'ℹ️ [SharedUserDataSource] shared user received userId=$userId firstName=${sharedUser['first_name'] ?? "-"}',
          );
          yield sharedUser;
        });
  }

  @override
  Future<Map<String, dynamic>?> getSharedUser(String userId) async {
    debugPrint(
      'ℹ️ [SharedUserDataSource] getSharedUser started userId=$userId',
    );
    final response = await _supabaseClient
        .from('shared_users')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (response == null) {
      debugPrint(
        '⚠️ [SharedUserDataSource] getSharedUser userId=$userId not found',
      );
      return null;
    }
    debugPrint('✅ [SharedUserDataSource] getSharedUser userId=$userId found');
    return Map<String, dynamic>.from(response);
  }

  @override
  Future<void> upsertSharedUser(Map<String, dynamic> sharedUser) async {
    debugPrint(
      'ℹ️ [SharedUserDataSource] upsertSharedUser started userId=${sharedUser['id']}',
    );
    await _supabaseClient.from('shared_users').upsert(sharedUser);
    debugPrint(
      '✅ [SharedUserDataSource] upsertSharedUser succeeded userId=${sharedUser['id']}',
    );
  }

  @override
  Future<Map<String, dynamic>> ensureSharedUser(String userId) async {
    debugPrint(
      'ℹ️ [SharedUserDataSource] ensureSharedUser started userId=$userId',
    );
    final existingSharedUser = await getSharedUser(userId);
    if (existingSharedUser != null) {
      debugPrint(
        'ℹ️ [SharedUserDataSource] ensureSharedUser existing row reused userId=$userId',
      );
      return existingSharedUser;
    }

    final shellSharedUser = <String, dynamic>{'id': userId, 'first_name': null};

    await upsertSharedUser(shellSharedUser);
    debugPrint(
      '✅ [SharedUserDataSource] ensureSharedUser created shell row userId=$userId',
    );
    return shellSharedUser;
  }
}

class PreviewSharedUserDataSource implements SharedUserDataSource {
  final _controllers = <String, BehaviorSubject<Map<String, dynamic>?>>{};

  @override
  Stream<Map<String, dynamic>?> watchSharedUser(String userId) {
    debugPrint(
      'ℹ️ [PreviewSharedUserDataSource] watchSharedUser subscribed userId=$userId',
    );
    return _controllerFor(userId).stream.distinct(_sameSharedUser);
  }

  @override
  Future<Map<String, dynamic>?> getSharedUser(String userId) async {
    final sharedUser = _controllerFor(userId).value;
    debugPrint(
      'ℹ️ [PreviewSharedUserDataSource] getSharedUser userId=$userId firstName=${sharedUser?['first_name'] ?? "-"}',
    );
    return sharedUser == null ? null : Map<String, dynamic>.from(sharedUser);
  }

  @override
  Future<void> upsertSharedUser(Map<String, dynamic> sharedUser) async {
    final userId = sharedUser['id'] as String?;
    if (userId == null || userId.isEmpty) {
      throw StateError('shared_user_id_missing');
    }

    debugPrint(
      'ℹ️ [PreviewSharedUserDataSource] upsertSharedUser userId=$userId',
    );
    _controllerFor(userId).add(Map<String, dynamic>.from(sharedUser));
  }

  @override
  Future<Map<String, dynamic>> ensureSharedUser(String userId) async {
    final controller = _controllerFor(userId);
    final existingSharedUser = controller.value;
    if (existingSharedUser != null) {
      return Map<String, dynamic>.from(existingSharedUser);
    }

    final sharedUser = _initialSharedUser(userId);
    controller.add(sharedUser);
    return Map<String, dynamic>.from(sharedUser);
  }

  BehaviorSubject<Map<String, dynamic>?> _controllerFor(String userId) {
    return _controllers.putIfAbsent(
      userId,
      () => BehaviorSubject<Map<String, dynamic>?>.seeded(
        _initialSharedUser(userId),
      ),
    );
  }

  Map<String, dynamic> _initialSharedUser(String userId) {
    return {
      'id': userId,
      'first_name': userId == 'preview-guest-user' ? 'Preview' : null,
    };
  }

  bool _sameSharedUser(
    Map<String, dynamic>? previous,
    Map<String, dynamic>? next,
  ) {
    return previous?['id'] == next?['id'] &&
        previous?['first_name'] == next?['first_name'];
  }
}
