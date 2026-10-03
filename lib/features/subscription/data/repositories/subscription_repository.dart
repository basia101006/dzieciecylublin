import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../datasources/subscription_data_source.dart';

abstract class SubscriptionRepository {
  /// Tri-state Pro entitlement stream: `null` = not determined yet.
  /// See [SubscriptionDataSource.watchIsPro].
  Stream<bool?> watchIsPro(String userId);

  Future<bool> getIsPro(String userId);

  /// Ensures the purchases SDK identity is in sync for [userId] before showing
  /// the paywall. See [SubscriptionDataSource.ensureRevenueCatIdentity].
  Future<bool> ensureRevenueCatIdentity(String userId);

  /// Restores previously purchased entitlements.
  /// See [SubscriptionDataSource.restorePurchases].
  Future<void> restorePurchases();

  Future<void> setDeveloperProOverride({
    required String userId,
    required bool isPro,
  });
}

@LazySingleton(as: SubscriptionRepository)
class SubscriptionRepositoryImpl implements SubscriptionRepository {
  SubscriptionRepositoryImpl(this._subscriptionDataSource);

  final SubscriptionDataSource _subscriptionDataSource;

  @override
  Stream<bool?> watchIsPro(String userId) {
    return _subscriptionDataSource.watchIsPro(userId);
  }

  @override
  Future<bool> getIsPro(String userId) async {
    return _subscriptionDataSource.getIsPro(userId);
  }

  @override
  Future<bool> ensureRevenueCatIdentity(String userId) async {
    return _subscriptionDataSource.ensureRevenueCatIdentity(userId);
  }

  @override
  Future<void> restorePurchases() async {
    try {
      await _subscriptionDataSource.restorePurchases();
    } catch (error) {
      debugPrint('❌ [SubscriptionRepository] restorePurchases error: $error');
      rethrow;
    }
  }

  @override
  Future<void> setDeveloperProOverride({
    required String userId,
    required bool isPro,
  }) async {
    try {
      await _subscriptionDataSource.setDeveloperProOverride(
        userId: userId,
        isPro: isPro,
      );
    } catch (error) {
      debugPrint(
        '❌ [SubscriptionRepository] setDeveloperProOverride error: $error',
      );
      rethrow;
    }
  }
}
