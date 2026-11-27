import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Transport access for creator-only tools. Authorization is enforced in the
/// database; this layer only forwards calls and raw results.
abstract class AdminDataSource {
  Future<bool> isAdmin(String userId);

  Future<int> broadcastMessage({
    required String message,
    String? district,
    String? category,
  });
}

class SupabaseAdminDataSource implements AdminDataSource {
  SupabaseAdminDataSource(this._supabaseClient);

  static const _adminsTable = 'dzieciecylublin__admins';
  static const _broadcastFunction = 'dzieciecylublin__broadcast_message';

  final SupabaseClient _supabaseClient;

  @override
  Future<bool> isAdmin(String userId) async {
    try {
      final row = await _supabaseClient
          .from(_adminsTable)
          .select('user_id')
          .eq('user_id', userId)
          .maybeSingle();
      return row != null;
    } catch (error) {
      debugPrint('❌ [AdminDataSource] isAdmin error: $error');
      rethrow;
    }
  }

  @override
  Future<int> broadcastMessage({
    required String message,
    String? district,
    String? category,
  }) async {
    try {
      final result = await _supabaseClient.rpc(
        _broadcastFunction,
        params: {
          'p_message': message.trim(),
          'p_district': district,
          'p_category': category,
        },
      );
      return (result as num?)?.toInt() ?? 0;
    } catch (error) {
      debugPrint('❌ [AdminDataSource] broadcastMessage error: $error');
      rethrow;
    }
  }
}

/// Preview mode has no backend, so nobody is an admin there.
class PreviewAdminDataSource implements AdminDataSource {
  @override
  Future<bool> isAdmin(String userId) async => false;

  @override
  Future<int> broadcastMessage({
    required String message,
    String? district,
    String? category,
  }) async => 0;
}
