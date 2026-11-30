import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/offer_repository.dart';
import '../../models/offer_model.dart';

part 'offers_cubit.freezed.dart';

@freezed
abstract class OffersState with _$OffersState {
  const factory OffersState({
    @Default(true) bool isLoading,
    @Default(<OfferModel>[]) List<OfferModel> offers,
    String? errorKey,
    @Default(false) bool isMutating,
    String? actionErrorKey,
  }) = _OffersState;
}

/// Offers received by the current user for their wanted ads. The user accepts
/// or rejects each offer; decisions are stored through an RPC and the stream
/// refreshes the list.
@injectable
class OffersCubit extends Cubit<OffersState> {
  OffersCubit(this._sessionRepository, this._offerRepository)
    : super(const OffersState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [OffersCubit] session stream error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  final OfferRepository _offerRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<List<OfferModel>>? _offersSubscription;
  String? _userId;

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    if (userId == _userId && _offersSubscription != null) return;

    _userId = userId;
    _offersSubscription?.cancel();
    _offersSubscription = null;

    if (userId == null) {
      emit(const OffersState(isLoading: false));
      return;
    }

    _subscribeToOffers(userId);
  }

  void _subscribeToOffers(String userId) {
    emit(state.copyWith(isLoading: true, errorKey: null, offers: const []));
    _offersSubscription = _offerRepository
        .watchReceivedOffers(userId)
        .listen(
          (offers) => emit(
            state.copyWith(isLoading: false, offers: offers, errorKey: null),
          ),
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [OffersCubit] offers stream error: $error');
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

    _offersSubscription?.cancel();
    _offersSubscription = null;
    _subscribeToOffers(userId);
  }

  /// Returns `true` only when the decision was stored, so the UI can show the
  /// success snackbar without guessing.
  Future<bool> respond(String offerId, OfferStatus status) async {
    final userId = _userId;
    if (userId == null) {
      emit(state.copyWith(actionErrorKey: 'offer_session_missing'));
      return false;
    }
    if (state.isMutating) return false;

    emit(state.copyWith(isMutating: true, actionErrorKey: null));
    try {
      await _offerRepository.respondOffer(
        userId: userId,
        offerId: offerId,
        status: status,
      );
      if (!isClosed) emit(state.copyWith(isMutating: false));
      return true;
    } catch (error, stackTrace) {
      debugPrint('❌ [OffersCubit] respond error: $error');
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

  void clearActionError() {
    if (state.actionErrorKey == null) return;
    emit(state.copyWith(actionErrorKey: null));
  }

  @override
  Future<void> close() {
    _sessionSubscription?.cancel();
    _offersSubscription?.cancel();
    return super.close();
  }
}
