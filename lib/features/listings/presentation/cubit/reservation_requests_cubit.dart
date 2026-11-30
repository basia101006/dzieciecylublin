import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/listing_engagement_repository.dart';
import '../../models/listing_reservation.dart';

part 'reservation_requests_cubit.freezed.dart';

@freezed
abstract class ReservationRequestsState with _$ReservationRequestsState {
  const factory ReservationRequestsState({
    @Default(true) bool isLoading,
    @Default(<ListingReservation>[]) List<ListingReservation> requests,
    String? errorKey,
    @Default(false) bool isMutating,
    String? actionErrorKey,
  }) = _ReservationRequestsState;
}

/// Reservation requests received by the current user as a seller. The seller
/// accepts or rejects each pending request; an accepted request reserves the
/// listing for eight hours and notifies the buyer.
@injectable
class ReservationRequestsCubit extends Cubit<ReservationRequestsState> {
  ReservationRequestsCubit(
    this._sessionRepository,
    this._listingEngagementRepository,
  ) : super(const ReservationRequestsState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint(
          '[ReservationRequestsCubit] session stream error: $error',
        );
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  final ListingEngagementRepository _listingEngagementRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<List<ListingReservation>>? _requestsSubscription;
  String? _userId;

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    if (userId == _userId && _requestsSubscription != null) return;

    _userId = userId;
    _requestsSubscription?.cancel();
    _requestsSubscription = null;

    if (userId == null) {
      emit(const ReservationRequestsState(isLoading: false));
      return;
    }

    _subscribeToRequests(userId);
  }

  void _subscribeToRequests(String userId) {
    emit(
      state.copyWith(
        isLoading: true,
        errorKey: null,
        requests: const <ListingReservation>[],
      ),
    );
    _requestsSubscription = _listingEngagementRepository
        .watchReservationsForSeller(userId)
        .listen(
          (requests) => emit(
            state.copyWith(
              isLoading: false,
              requests: requests,
              errorKey: null,
            ),
          ),
          onError: (Object error, StackTrace stackTrace) {
            debugPrint(
              '[ReservationRequestsCubit] requests stream error: $error',
            );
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

    _requestsSubscription?.cancel();
    _requestsSubscription = null;
    _subscribeToRequests(userId);
  }

  /// Returns `true` only when the decision was stored, so the UI can show the
  /// success snackbar without guessing.
  Future<bool> respond(
    String reservationId,
    ReservationStatus status,
  ) async {
    final userId = _userId;
    if (userId == null) {
      emit(state.copyWith(actionErrorKey: 'reservation_session_missing'));
      return false;
    }
    if (state.isMutating) return false;

    emit(state.copyWith(isMutating: true, actionErrorKey: null));
    try {
      await _listingEngagementRepository.respondReservation(
        reservationId: reservationId,
        status: status,
      );
      if (!isClosed) emit(state.copyWith(isMutating: false));
      return true;
    } catch (error, stackTrace) {
      debugPrint('[ReservationRequestsCubit] respond error: $error');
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
    _requestsSubscription?.cancel();
    return super.close();
  }
}
