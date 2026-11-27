import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../datasources/admin_data_source.dart';

abstract class AdminRepository {
  Future<bool> isAdmin(String userId);

  Future<int> broadcastMessage({
    required String message,
    String? district,
    String? category,
  });
}

@LazySingleton(as: AdminRepository)
class AdminRepositoryImpl implements AdminRepository {
  AdminRepositoryImpl(this._dataSource);

  final AdminDataSource _dataSource;

  @override
  Future<bool> isAdmin(String userId) async {
    try {
      return await _dataSource.isAdmin(userId);
    } catch (error) {
      debugPrint('❌ [AdminRepository] isAdmin error: $error');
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
      return await _dataSource.broadcastMessage(
        message: message,
        district: district,
        category: category,
      );
    } catch (error) {
      debugPrint('❌ [AdminRepository] broadcastMessage error: $error');
      rethrow;
    }
  }
}
