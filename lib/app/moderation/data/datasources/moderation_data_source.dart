import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to moderation data. Reports are write-only from the
/// app's perspective; blocks are streamed so a newly blocked peer disappears
/// from the chat list immediately.
abstract class ModerationDataSource {
  Future<void> submitReport({
    required String reporterId,
    required String targetType,
    required String targetId,
    required String reason,
    required String details,
  });

  Stream<Set<String>> watchBlockedUserIds(String userId);

  Future<void> setBlocked({
    required String userId,
    required String blockedUserId,
    required bool blocked,
  });
}

class SupabaseModerationDataSource implements ModerationDataSource {
  SupabaseModerationDataSource(this._supabaseClient);

  static const _reportsTable = 'dzieciecylublin__reports';
  static const _blocksTable = 'dzieciecylublin__blocked_users';

  final SupabaseClient _supabaseClient;

  @override
  Future<void> submitReport({
    required String reporterId,
    required String targetType,
    required String targetId,
    required String reason,
    required String details,
  }) async {
    try {
      await _supabaseClient.from(_reportsTable).insert({
        'reporter_id': reporterId,
        'target_type': targetType,
        'target_id': targetId,
        'reason': reason,
        'details': details,
      });
    } catch (error) {
      debugPrint('❌ [ModerationDataSource] submitReport error: $error');
      rethrow;
    }
  }

  @override
  Stream<Set<String>> watchBlockedUserIds(String userId) {
    return _supabaseClient
        .from(_blocksTable)
        .stream(primaryKey: ['blocker_id', 'blocked_id'])
        .eq('blocker_id', userId)
        .map(
          (rows) => rows
              .map((row) => row['blocked_id'] as String?)
              .whereType<String>()
              .toSet(),
        );
  }

  @override
  Future<void> setBlocked({
    required String userId,
    required String blockedUserId,
    required bool blocked,
  }) async {
    try {
      if (blocked) {
        await _supabaseClient.from(_blocksTable).upsert({
          'blocker_id': userId,
          'blocked_id': blockedUserId,
        });
      } else {
        await _supabaseClient
            .from(_blocksTable)
            .delete()
            .eq('blocker_id', userId)
            .eq('blocked_id', blockedUserId);
      }
    } catch (error) {
      debugPrint('❌ [ModerationDataSource] setBlocked error: $error');
      rethrow;
    }
  }
}

class PreviewModerationDataSource implements ModerationDataSource {
  final Map<String, Set<String>> _blocked = {};
  final Map<String, BehaviorSubject<Set<String>>> _subjects = {};
  final List<Map<String, dynamic>> _reports = [];

  List<Map<String, dynamic>> get reports => List.unmodifiable(_reports);

  @override
  Future<void> submitReport({
    required String reporterId,
    required String targetType,
    required String targetId,
    required String reason,
    required String details,
  }) async {
    _reports.add({
      'reporter_id': reporterId,
      'target_type': targetType,
      'target_id': targetId,
      'reason': reason,
      'details': details,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    });
  }

  @override
  Stream<Set<String>> watchBlockedUserIds(String userId) {
    return _subject(userId).stream;
  }

  @override
  Future<void> setBlocked({
    required String userId,
    required String blockedUserId,
    required bool blocked,
  }) async {
    final ids = _blocked.putIfAbsent(userId, () => <String>{});
    if (blocked) {
      ids.add(blockedUserId);
    } else {
      ids.remove(blockedUserId);
    }
    _subject(userId).add({...ids});
  }

  BehaviorSubject<Set<String>> _subject(String userId) {
    return _subjects.putIfAbsent(
      userId,
      () => BehaviorSubject<Set<String>>.seeded({
        ...(_blocked[userId] ?? const <String>{}),
      }),
    );
  }
}
