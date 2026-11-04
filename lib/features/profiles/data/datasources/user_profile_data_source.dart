import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to the app-specific profile row. Preview mode keeps
/// the same shape in memory so the UI works before the `supabase` stage.
abstract class UserProfileDataSource {
  Stream<Map<String, dynamic>?> watchProfile(String userId);

  Future<void> upsertProfile(Map<String, dynamic> profile);
}

class SupabaseUserProfileDataSource implements UserProfileDataSource {
  SupabaseUserProfileDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__user_profiles';

  final SupabaseClient _supabaseClient;

  @override
  Stream<Map<String, dynamic>?> watchProfile(String userId) {
    debugPrint(
      'ℹ️ [UserProfileDataSource] watchProfile subscribed userId=$userId',
    );
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['user_id'])
        .eq('user_id', userId)
        .map((rows) => rows.isEmpty ? null : Map<String, dynamic>.from(rows.first));
  }

  @override
  Future<void> upsertProfile(Map<String, dynamic> profile) async {
    debugPrint(
      'ℹ️ [UserProfileDataSource] upsertProfile userId=${profile['user_id']}',
    );
    await _supabaseClient.from(_table).upsert(profile);
    debugPrint(
      '✅ [UserProfileDataSource] upsertProfile succeeded userId=${profile['user_id']}',
    );
  }
}

class PreviewUserProfileDataSource implements UserProfileDataSource {
  final _controllers = <String, BehaviorSubject<Map<String, dynamic>?>>{};

  @override
  Stream<Map<String, dynamic>?> watchProfile(String userId) {
    debugPrint(
      'ℹ️ [PreviewUserProfileDataSource] watchProfile userId=$userId',
    );
    return _controllerFor(userId).stream.distinct(_sameProfile);
  }

  @override
  Future<void> upsertProfile(Map<String, dynamic> profile) async {
    final userId = profile['user_id'] as String?;
    if (userId == null || userId.isEmpty) {
      throw StateError('user_profile_id_missing');
    }

    debugPrint(
      'ℹ️ [PreviewUserProfileDataSource] upsertProfile userId=$userId',
    );
    _controllerFor(userId).add(Map<String, dynamic>.from(profile));
  }

  BehaviorSubject<Map<String, dynamic>?> _controllerFor(String userId) {
    return _controllers.putIfAbsent(
      userId,
      () => BehaviorSubject<Map<String, dynamic>?>.seeded(_initialProfile(userId)),
    );
  }

  Map<String, dynamic> _initialProfile(String userId) {
    return {
      'user_id': userId,
      'last_name': '',
      'district': '',
      'phone': '',
      'children_info': '',
      'avatar_emoji': '',
      'gender': '',
    };
  }

  bool _sameProfile(
    Map<String, dynamic>? previous,
    Map<String, dynamic>? next,
  ) {
    return previous?['user_id'] == next?['user_id'] &&
        previous?['last_name'] == next?['last_name'] &&
        previous?['district'] == next?['district'] &&
        previous?['phone'] == next?['phone'] &&
        previous?['children_info'] == next?['children_info'] &&
        previous?['avatar_emoji'] == next?['avatar_emoji'] &&
        previous?['gender'] == next?['gender'];
  }
}
