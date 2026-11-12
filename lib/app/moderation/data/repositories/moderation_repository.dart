import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../datasources/moderation_data_source.dart';

abstract class ModerationRepository {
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

@LazySingleton(as: ModerationRepository)
class ModerationRepositoryImpl implements ModerationRepository {
  ModerationRepositoryImpl(this._dataSource);

  final ModerationDataSource _dataSource;

  @override
  Future<void> submitReport({
    required String reporterId,
    required String targetType,
    required String targetId,
    required String reason,
    required String details,
  }) async {
    try {
      await _dataSource.submitReport(
        reporterId: reporterId,
        targetType: targetType,
        targetId: targetId,
        reason: reason,
        details: details,
      );
    } catch (error) {
      debugPrint('❌ [ModerationRepository] submitReport error: $error');
      rethrow;
    }
  }

  @override
  Stream<Set<String>> watchBlockedUserIds(String userId) {
    try {
      return _dataSource.watchBlockedUserIds(userId);
    } catch (error) {
      debugPrint('❌ [ModerationRepository] watchBlockedUserIds error: $error');
      rethrow;
    }
  }

  @override
  Future<void> setBlocked({
    required String userId,
    required String blockedUserId,
    required bool blocked,
  }) async {
    try {
      await _dataSource.setBlocked(
        userId: userId,
        blockedUserId: blockedUserId,
        blocked: blocked,
      );
    } catch (error) {
      debugPrint('❌ [ModerationRepository] setBlocked error: $error');
      rethrow;
    }
  }
}
