import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/account/account_files_repository.dart';
import '../../../../features/auth/data/repositories/auth_repository.dart';
import '../../../../features/subscription/data/repositories/subscription_repository.dart';
import '../../../../shared/error_messages.dart';

part 'account_actions_cubit.freezed.dart';

enum AccountAction {
  signOut,
  deleteAccount,
  developerProOverride,
  restorePurchases,
}

@freezed
sealed class AccountActionsEffect with _$AccountActionsEffect {
  const factory AccountActionsEffect.openPaywall() =
      AccountActionsEffectOpenPaywall;
}

@freezed
abstract class AccountActionsState with _$AccountActionsState {
  const factory AccountActionsState({
    AccountAction? activeAction,
    String? errorKey,
    String? successKey,
    AccountActionsEffect? effect,
  }) = _AccountActionsState;
}

@injectable
class AccountActionsCubit extends Cubit<AccountActionsState> {
  AccountActionsCubit(
    this._authRepository,
    this._subscriptionRepository,
    this._accountFilesRepository,
  ) : super(const AccountActionsState());

  final AuthRepository _authRepository;
  final SubscriptionRepository _subscriptionRepository;
  final AccountFilesRepository _accountFilesRepository;

  Future<void> signOut() async {
    if (state.activeAction != null) return;

    emit(
      state.copyWith(
        activeAction: AccountAction.signOut,
        errorKey: null,
        successKey: null,
      ),
    );

    try {
      await _authRepository.signOut();
      // Signing out changes the global session and may remove this route via
      // SessionNavigationObserver before the await completes.
      if (isClosed) return;

      emit(state.copyWith(activeAction: null, successKey: 'signed_out'));
    } catch (error) {
      debugPrint('❌ [AccountActionsCubit] signOut error: $error');
      if (isClosed) return;

      emit(state.copyWith(activeAction: null, errorKey: mapErrorToKey(error)));
    }
  }

  Future<void> deleteAccount() async {
    if (state.activeAction != null) return;

    emit(
      state.copyWith(
        activeAction: AccountAction.deleteAccount,
        errorKey: null,
        successKey: null,
      ),
    );

    try {
      // Files must go before the account row, because the shared delete-account
      // function removes auth.users and cascades data, but leaves Storage
      // objects orphaned. Cleanup never blocks the deletion itself.
      final userId = _authRepository.currentPrincipal?.userId;
      if (userId != null && userId.isNotEmpty) {
        try {
          await _accountFilesRepository.deleteUserFiles(userId);
        } catch (error) {
          debugPrint(
            '❌ [AccountActionsCubit] account files cleanup error: $error',
          );
        }
      }

      await _authRepository.deleteAccount();
      await _authRepository.signOut();
      // Account deletion ends the session, so the owning screen can disappear
      // before this async flow reaches its final emit.
      if (isClosed) return;

      emit(state.copyWith(activeAction: null, successKey: 'account_deleted'));
    } catch (error) {
      debugPrint('❌ [AccountActionsCubit] deleteAccount error: $error');
      if (isClosed) return;

      emit(state.copyWith(activeAction: null, errorKey: mapErrorToKey(error)));
    }
  }

  void requestProPurchase() {
    emit(
      state.copyWith(
        errorKey: null,
        successKey: null,
        effect: const AccountActionsEffect.openPaywall(),
      ),
    );
  }

  void setPaywallError(String errorKey) {
    emit(state.copyWith(errorKey: errorKey, effect: null));
  }

  /// Explicit restore mechanism required by App Store review (Guideline 3.1.1)
  /// for users who reinstall and never open the paywall. Available to any
  /// authenticated user, including guests.
  Future<void> restorePurchases(String? userId) async {
    if (state.activeAction != null) return;

    emit(
      state.copyWith(
        activeAction: AccountAction.restorePurchases,
        errorKey: null,
        successKey: null,
      ),
    );

    // Restore operates on the RevenueCat SDK's current appUserID. The session
    // pipeline syncs identity non-blockingly, so it can still be stale here;
    // restoring on a stale identity could attach purchases to the wrong
    // appUserID. Mirror the paywall presenter guard before touching the store.
    if (userId == null ||
        !await _subscriptionRepository.ensureRevenueCatIdentity(userId)) {
      if (isClosed) return;

      emit(
        state.copyWith(
          activeAction: null,
          errorKey: 'purchase_identity_not_ready',
        ),
      );
      return;
    }

    if (isClosed) return;

    try {
      await _subscriptionRepository.restorePurchases();
      if (isClosed) return;

      emit(
        state.copyWith(activeAction: null, successKey: 'purchases_restored'),
      );
    } catch (error) {
      debugPrint('❌ [AccountActionsCubit] restorePurchases error: $error');
      if (isClosed) return;

      emit(
        state.copyWith(activeAction: null, errorKey: 'purchase_restore_failed'),
      );
    }
  }

  Future<void> setDeveloperProOverride({
    required String userId,
    required bool isPro,
  }) async {
    if (state.activeAction != null) return;

    emit(
      state.copyWith(
        activeAction: AccountAction.developerProOverride,
        errorKey: null,
        successKey: null,
      ),
    );

    try {
      await _subscriptionRepository.setDeveloperProOverride(
        userId: userId,
        isPro: isPro,
      );
      if (isClosed) return;

      emit(
        state.copyWith(
          activeAction: null,
          successKey: isPro ? 'pro_enabled' : 'pro_disabled',
        ),
      );
    } catch (error) {
      debugPrint(
        '❌ [AccountActionsCubit] setDeveloperProOverride error: $error',
      );
      if (isClosed) return;

      emit(state.copyWith(activeAction: null, errorKey: mapErrorToKey(error)));
    }
  }

  void clearFeedback() {
    if (state.errorKey == null &&
        state.successKey == null &&
        state.effect == null) {
      return;
    }
    emit(state.copyWith(errorKey: null, successKey: null, effect: null));
  }

  void clearEffect() {
    if (state.effect == null) return;
    emit(state.copyWith(effect: null));
  }
}
