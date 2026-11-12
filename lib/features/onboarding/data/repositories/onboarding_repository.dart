import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../datasources/onboarding_data_source.dart';

abstract class OnboardingRepository {
  Future<bool> isCompleted();

  Future<void> markCompleted();
}

@LazySingleton(as: OnboardingRepository)
class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._dataSource);

  final OnboardingDataSource _dataSource;

  @override
  Future<bool> isCompleted() async {
    try {
      return await _dataSource.isCompleted();
    } catch (error) {
      debugPrint('❌ [OnboardingRepository] isCompleted error: $error');
      rethrow;
    }
  }

  @override
  Future<void> markCompleted() async {
    try {
      await _dataSource.markCompleted();
    } catch (error) {
      debugPrint('❌ [OnboardingRepository] markCompleted error: $error');
      rethrow;
    }
  }
}
