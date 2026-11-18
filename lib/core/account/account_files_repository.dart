import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import 'account_files_data_source.dart';

abstract class AccountFilesRepository {
  Future<void> deleteUserFiles(String userId);
}

@LazySingleton(as: AccountFilesRepository)
class AccountFilesRepositoryImpl implements AccountFilesRepository {
  AccountFilesRepositoryImpl(this._dataSource);

  final AccountFilesDataSource _dataSource;

  @override
  Future<void> deleteUserFiles(String userId) async {
    try {
      await _dataSource.deleteUserFiles(userId);
    } catch (error) {
      debugPrint('❌ [AccountFilesRepository] deleteUserFiles error: $error');
      rethrow;
    }
  }
}
