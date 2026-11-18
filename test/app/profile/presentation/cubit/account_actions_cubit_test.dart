import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/profile/presentation/cubit/account_actions_cubit.dart';
import 'package:myapp/core/account/account_files_repository.dart';
import 'package:myapp/features/auth/data/repositories/auth_repository.dart';
import 'package:myapp/features/auth/models/auth_principal_model.dart';
import 'package:myapp/features/subscription/data/repositories/subscription_repository.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockSubscriptionRepository extends Mock
    implements SubscriptionRepository {}

class _MockAccountFilesRepository extends Mock
    implements AccountFilesRepository {}

void main() {
  late AuthRepository authRepository;
  late SubscriptionRepository subscriptionRepository;
  late AccountFilesRepository accountFilesRepository;

  setUp(() {
    authRepository = _MockAuthRepository();
    subscriptionRepository = _MockSubscriptionRepository();
    accountFilesRepository = _MockAccountFilesRepository();
    when(
      () => accountFilesRepository.deleteUserFiles(any()),
    ).thenAnswer((_) async {});
  });

  group('AccountActionsCubit', () {
    blocTest<AccountActionsCubit, AccountActionsState>(
      'emits loading and success when sign out succeeds',
      setUp: () {
        when(() => authRepository.signOut()).thenAnswer((_) async {});
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.signOut(),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.signOut),
        AccountActionsState(successKey: 'signed_out'),
      ],
      verify: (_) {
        verify(() => authRepository.signOut()).called(1);
      },
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'emits error when sign out fails',
      setUp: () {
        when(
          () => authRepository.signOut(),
        ).thenThrow(Exception('network unavailable'));
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.signOut(),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.signOut),
        AccountActionsState(errorKey: 'network_error'),
      ],
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'deletes account and signs out when delete succeeds',
      setUp: () {
        when(() => authRepository.deleteAccount()).thenAnswer((_) async {});
        when(() => authRepository.signOut()).thenAnswer((_) async {});
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.deleteAccount(),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.deleteAccount),
        AccountActionsState(successKey: 'account_deleted'),
      ],
      verify: (_) {
        verify(() => authRepository.deleteAccount()).called(1);
        verify(() => authRepository.signOut()).called(1);
      },
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'deletes the current user files before deleting the account',
      setUp: () {
        when(() => authRepository.currentPrincipal).thenReturn(
          const AuthPrincipalModel(
            userId: 'user-1',
            email: null,
            isAnonymous: false,
          ),
        );
        when(() => authRepository.deleteAccount()).thenAnswer((_) async {});
        when(() => authRepository.signOut()).thenAnswer((_) async {});
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.deleteAccount(),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.deleteAccount),
        AccountActionsState(successKey: 'account_deleted'),
      ],
      verify: (_) {
        verifyInOrder([
          () => accountFilesRepository.deleteUserFiles('user-1'),
          () => authRepository.deleteAccount(),
          () => authRepository.signOut(),
        ]);
      },
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'still deletes the account when the files cleanup fails',
      setUp: () {
        when(() => authRepository.currentPrincipal).thenReturn(
          const AuthPrincipalModel(
            userId: 'user-1',
            email: null,
            isAnonymous: false,
          ),
        );
        when(
          () => accountFilesRepository.deleteUserFiles('user-1'),
        ).thenThrow(Exception('storage unavailable'));
        when(() => authRepository.deleteAccount()).thenAnswer((_) async {});
        when(() => authRepository.signOut()).thenAnswer((_) async {});
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.deleteAccount(),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.deleteAccount),
        AccountActionsState(successKey: 'account_deleted'),
      ],
      verify: (_) {
        verify(() => authRepository.deleteAccount()).called(1);
        verify(() => authRepository.signOut()).called(1);
      },
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'emits error when account deletion fails',
      setUp: () {
        when(
          () => authRepository.deleteAccount(),
        ).thenThrow(Exception('network unavailable'));
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.deleteAccount(),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.deleteAccount),
        AccountActionsState(errorKey: 'network_error'),
      ],
      verify: (_) {
        verify(() => authRepository.deleteAccount()).called(1);
        verifyNever(() => authRepository.signOut());
      },
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'emits openPaywall effect when pro purchase is requested',
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.requestProPurchase(),
      expect: () => [
        const AccountActionsState(effect: AccountActionsEffect.openPaywall()),
      ],
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'updates developer pro override',
      setUp: () {
        when(
          () => subscriptionRepository.setDeveloperProOverride(
            userId: any(named: 'userId'),
            isPro: any(named: 'isPro'),
          ),
        ).thenAnswer((_) async {});
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) =>
          cubit.setDeveloperProOverride(userId: 'user-id', isPro: true),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.developerProOverride),
        AccountActionsState(successKey: 'pro_enabled'),
      ],
      verify: (_) {
        verify(
          () => subscriptionRepository.setDeveloperProOverride(
            userId: 'user-id',
            isPro: true,
          ),
        ).called(1);
      },
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'restores purchases and emits success',
      setUp: () {
        when(
          () => subscriptionRepository.ensureRevenueCatIdentity(any()),
        ).thenAnswer((_) async => true);
        when(
          () => subscriptionRepository.restorePurchases(),
        ).thenAnswer((_) async {});
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.restorePurchases('user-1'),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.restorePurchases),
        AccountActionsState(successKey: 'purchases_restored'),
      ],
      verify: (_) {
        verify(() => subscriptionRepository.restorePurchases()).called(1);
      },
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'emits error when restoring purchases fails',
      setUp: () {
        when(
          () => subscriptionRepository.ensureRevenueCatIdentity(any()),
        ).thenAnswer((_) async => true);
        when(
          () => subscriptionRepository.restorePurchases(),
        ).thenThrow(Exception('store unavailable'));
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.restorePurchases('user-1'),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.restorePurchases),
        AccountActionsState(errorKey: 'purchase_restore_failed'),
      ],
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'guards restore when the RevenueCat identity is not ready',
      setUp: () {
        when(
          () => subscriptionRepository.ensureRevenueCatIdentity(any()),
        ).thenAnswer((_) async => false);
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.restorePurchases('user-1'),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.restorePurchases),
        AccountActionsState(errorKey: 'purchase_identity_not_ready'),
      ],
      verify: (_) {
        verifyNever(() => subscriptionRepository.restorePurchases());
      },
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'guards restore when there is no current user id',
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) => cubit.restorePurchases(null),
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.restorePurchases),
        AccountActionsState(errorKey: 'purchase_identity_not_ready'),
      ],
      verify: (_) {
        verifyNever(
          () => subscriptionRepository.ensureRevenueCatIdentity(any()),
        );
        verifyNever(() => subscriptionRepository.restorePurchases());
      },
    );

    late Completer<bool> identityCheck;

    blocTest<AccountActionsCubit, AccountActionsState>(
      'ignores duplicate restore taps while identity check is in flight',
      setUp: () {
        identityCheck = Completer<bool>();
        when(
          () => subscriptionRepository.ensureRevenueCatIdentity(any()),
        ).thenAnswer((_) => identityCheck.future);
        when(
          () => subscriptionRepository.restorePurchases(),
        ).thenAnswer((_) async {});
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) async {
        final first = cubit.restorePurchases('user-1');
        final second = cubit.restorePurchases('user-1');
        identityCheck.complete(true);
        await Future.wait([first, second]);
      },
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.restorePurchases),
        AccountActionsState(successKey: 'purchases_restored'),
      ],
      verify: (_) {
        verify(
          () => subscriptionRepository.ensureRevenueCatIdentity('user-1'),
        ).called(1);
        verify(() => subscriptionRepository.restorePurchases()).called(1);
      },
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'does not emit after close when restoring purchases',
      setUp: () {
        when(
          () => subscriptionRepository.ensureRevenueCatIdentity(any()),
        ).thenAnswer((_) async => true);
        when(
          () => subscriptionRepository.restorePurchases(),
        ).thenAnswer((_) async {});
      },
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      act: (cubit) {
        final future = cubit.restorePurchases('user-1');
        cubit.close();
        return future;
      },
      expect: () => const [
        AccountActionsState(activeAction: AccountAction.restorePurchases),
      ],
    );

    blocTest<AccountActionsCubit, AccountActionsState>(
      'clears effect without touching other fields',
      build: () => AccountActionsCubit(
        authRepository,
        subscriptionRepository,
        accountFilesRepository,
      ),
      seed: () =>
          const AccountActionsState(effect: AccountActionsEffect.openPaywall()),
      act: (cubit) => cubit.clearEffect(),
      expect: () => [const AccountActionsState()],
    );
  });
}
