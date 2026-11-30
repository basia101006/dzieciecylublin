import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/purchase_repository.dart';
import '../../models/listing_model.dart';
import '../../models/purchase_model.dart';

part 'purchases_cubit.freezed.dart';

@freezed
abstract class PurchasesState with _$PurchasesState {
  const factory PurchasesState({
    @Default(true) bool isLoading,
    @Default(<PurchaseModel>[]) List<PurchaseModel> purchases,
    String? errorKey,
    @Default(false) bool isMutating,
    String? actionErrorKey,
  }) = _PurchasesState;
}

/// Buyer-side purchase history. The same cubit is used to record the purchase
/// right after "Buy now" and to render the "Purchased" folder.
@injectable
class PurchasesCubit extends Cubit<PurchasesState> {
  PurchasesCubit(this._sessionRepository, this._purchaseRepository)
    : super(const PurchasesState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [PurchasesCubit] session stream error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  final PurchaseRepository _purchaseRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<List<PurchaseModel>>? _purchasesSubscription;
  String? _userId;
  bool _isAnonymous = false;

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    _isAnonymous = status.sessionOrNull?.isAnonymous ?? false;
    if (userId == _userId && _purchasesSubscription != null) return;

    _userId = userId;
    _purchasesSubscription?.cancel();
    _purchasesSubscription = null;

    if (userId == null) {
      emit(const PurchasesState(isLoading: false));
      return;
    }

    _subscribeToPurchases(userId);
  }

  void _subscribeToPurchases(String userId) {
    emit(state.copyWith(isLoading: true, errorKey: null, purchases: const []));
    _purchasesSubscription = _purchaseRepository
        .watchPurchases(userId)
        .listen(
          (purchases) => emit(
            state.copyWith(
              isLoading: false,
              purchases: purchases,
              errorKey: null,
            ),
          ),
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [PurchasesCubit] purchases stream error: $error');
            emit(
              state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)),
            );
          },
        );
  }

  /// Safe to call repeatedly: cancels the previous subscription first.
  void retry() {
    final userId = _userId;
    if (userId == null) return;

    _purchasesSubscription?.cancel();
    _purchasesSubscription = null;
    _subscribeToPurchases(userId);
  }

  /// Returns `true` only when the purchase was stored. The UI keeps the sheet
  /// open on failure so the buyer can retry without resending the chat message.
  Future<bool> purchaseListing(ListingModel listing) async {
    final userId = _userId;
    if (userId == null) {
      emit(state.copyWith(actionErrorKey: 'purchase_session_missing'));
      return false;
    }
    if (_isAnonymous) {
      emit(state.copyWith(actionErrorKey: 'guest_action_requires_account'));
      return false;
    }
    if (state.isMutating) return false;

    emit(state.copyWith(isMutating: true, actionErrorKey: null));
    try {
      await _purchaseRepository.purchaseListing(
        userId,
        listing.id,
        title: listing.title,
        pricePln: listing.pricePln,
        photoUrl: listing.photoUrls.isEmpty ? '' : listing.photoUrls.first,
        district: listing.district,
        category: listing.category,
      );
      if (!isClosed) emit(state.copyWith(isMutating: false));
      return true;
    } catch (error, stackTrace) {
      debugPrint('❌ [PurchasesCubit] purchaseListing error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!isClosed) {
        emit(
          state.copyWith(
            isMutating: false,
            actionErrorKey: mapErrorToKey(error),
          ),
        );
      }
      return false;
    }
  }

  Future<void> cancelPurchase(String listingId) {
    return _mutate((userId) => _purchaseRepository.cancelPurchase(userId, listingId));
  }

  Future<void> markReceived(String listingId) {
    return _mutate((userId) => _purchaseRepository.markReceived(userId, listingId));
  }

  void clearActionError() {
    if (state.actionErrorKey == null) return;
    emit(state.copyWith(actionErrorKey: null));
  }

  Future<void> _mutate(Future<void> Function(String userId) action) async {
    final userId = _userId;
    if (userId == null) {
      emit(state.copyWith(actionErrorKey: 'purchase_session_missing'));
      return;
    }
    if (state.isMutating) return;

    emit(state.copyWith(isMutating: true, actionErrorKey: null));
    try {
      await action(userId);
      if (!isClosed) emit(state.copyWith(isMutating: false));
    } catch (error, stackTrace) {
      debugPrint('❌ [PurchasesCubit] action error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!isClosed) {
        emit(
          state.copyWith(
            isMutating: false,
            actionErrorKey: mapErrorToKey(error),
          ),
        );
      }
    }
  }

  @override
  Future<void> close() {
    _sessionSubscription?.cancel();
    _purchasesSubscription?.cancel();
    return super.close();
  }
}
