import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

abstract class SubscriptionDataSource {
  /// Emits the Pro entitlement for [userId].
  ///
  /// `null` means "not determined yet" (e.g. the first RevenueCat fetch is
  /// still in flight). Consumers must treat `null` as a neutral loading
  /// state — never as the free tier — otherwise Pro users flash free UI on
  /// every cold start.
  Stream<bool?> watchIsPro(String userId);

  Future<bool> getIsPro(String userId);

  /// Ensures the underlying purchases SDK is identified as [userId] before a
  /// purchase can be attributed. Returns `true` when the identity matches (or
  /// no real identity exists, e.g. the in-memory fake). Returns `false` when
  /// the SDK could not be brought in sync — the caller must then refuse to
  /// present the paywall so a purchase is never credited to the wrong user.
  Future<bool> ensureRevenueCatIdentity(String userId);

  /// Restores previously purchased entitlements for the current user.
  ///
  /// Required by App Store review (Guideline 3.1.1): a user who reinstalls
  /// must be able to restore their purchase without ever opening the paywall.
  /// On success the entitlement stream updates via the CustomerInfo listener.
  Future<void> restorePurchases();

  // Developer-only override for toggling Pro when RevenueCat is not active.
  Future<void> setDeveloperProOverride({
    required String userId,
    required bool isPro,
  });
}

/// In-memory fake used when RevenueCat API keys are not configured.
/// DI binding is handled conditionally in [AppModule].
///
/// Unlike the RevenueCat implementation, this fake never emits `null`: its
/// source of truth is in-memory and known synchronously (a new user is free
/// until the developer override flips it), so there is no "not determined
/// yet" window to report.
class FakeSubscriptionDataSource implements SubscriptionDataSource {
  final _controllers = <String, BehaviorSubject<bool>>{};

  @override
  Stream<bool?> watchIsPro(String userId) {
    debugPrint(
      'ℹ️ [SubscriptionDataSource] watchIsPro subscribed userId=$userId',
    );
    return _controllerFor(userId).stream.distinct();
  }

  @override
  Future<bool> getIsPro(String userId) async {
    final isPro = _controllerFor(userId).value;
    debugPrint(
      'ℹ️ [SubscriptionDataSource] getIsPro userId=$userId isPro=$isPro',
    );
    return isPro;
  }

  @override
  Future<bool> ensureRevenueCatIdentity(String userId) async {
    // No real purchases SDK identity to sync against in the fake.
    return true;
  }

  @override
  Future<void> restorePurchases() async {
    // No real purchases SDK to restore against in the fake — succeed quietly.
    debugPrint('ℹ️ [SubscriptionDataSource] restorePurchases no-op (fake)');
  }

  @override
  Future<void> setDeveloperProOverride({
    required String userId,
    required bool isPro,
  }) async {
    debugPrint(
      'ℹ️ [SubscriptionDataSource] setDeveloperProOverride started userId=$userId isPro=$isPro',
    );
    _controllerFor(userId).add(isPro);
    debugPrint(
      '✅ [SubscriptionDataSource] setDeveloperProOverride succeeded userId=$userId isPro=$isPro',
    );
  }

  BehaviorSubject<bool> _controllerFor(String userId) {
    return activeControllerForUser(
      controllers: _controllers,
      userId: userId,
      create: () {
        debugPrint(
          'ℹ️ [SubscriptionDataSource] Creating controller userId=$userId initialIsPro=false',
        );
        return BehaviorSubject<bool>.seeded(false);
      },
    );
  }
}

/// Returns the single active [BehaviorSubject] for [userId], enforcing the
/// "one active controller per userId" policy shared by all
/// [SubscriptionDataSource] implementations.
///
/// Controllers belonging to other users are closed and removed FIRST, then the
/// entry for [userId] is looked up or created with a plain index assignment.
/// Deliberately not implemented with [Map.putIfAbsent]: its contract forbids
/// adding or removing map entries inside the `ifAbsent` callback (the behavior
/// is unspecified), and the stale-controller cleanup does exactly that.
BehaviorSubject<T> activeControllerForUser<T>({
  required Map<String, BehaviorSubject<T>> controllers,
  required String userId,
  required BehaviorSubject<T> Function() create,
}) {
  for (final entry in controllers.entries.toList()) {
    if (entry.key != userId) {
      entry.value.close();
      controllers.remove(entry.key);
    }
  }
  return controllers[userId] ??= create();
}
