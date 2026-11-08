import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/listing_photo_repository.dart';
import '../../data/repositories/listing_repository.dart';
import '../../models/listing_model.dart';

part 'my_listings_cubit.freezed.dart';

@freezed
abstract class MyListingsState with _$MyListingsState {
  const factory MyListingsState({
    @Default(true) bool isLoading,
    @Default(<ListingModel>[]) List<ListingModel> listings,
    String? errorKey,
    @Default(false) bool isMutating,
    String? actionErrorKey,
  }) = _MyListingsState;
}

/// Per-screen cubit for the current user's listings. Follows the session
/// stream so the screen always reflects the signed-in account.
@injectable
class MyListingsCubit extends Cubit<MyListingsState> {
  MyListingsCubit(
    this._sessionRepository,
    this._listingRepository,
    this._photoRepository,
  ) : super(const MyListingsState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [MyListingsCubit] session stream error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  final ListingRepository _listingRepository;
  final ListingPhotoRepository _photoRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<List<ListingModel>>? _listingsSubscription;
  String? _userId;

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    if (userId == _userId && _listingsSubscription != null) return;

    _userId = userId;
    _listingsSubscription?.cancel();
    _listingsSubscription = null;

    if (userId == null) {
      emit(const MyListingsState(isLoading: false));
      return;
    }

    _subscribeToUserListings(userId);
  }

  void _subscribeToUserListings(String userId) {
    emit(state.copyWith(isLoading: true, errorKey: null, listings: const []));
    _listingsSubscription = _listingRepository
        .watchUserListings(userId)
        .listen(
          (listings) => emit(
            state.copyWith(
              isLoading: false,
              listings: listings,
              errorKey: null,
            ),
          ),
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [MyListingsCubit] listings stream error: $error');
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

    _listingsSubscription?.cancel();
    _listingsSubscription = null;
    _subscribeToUserListings(userId);
  }

  Future<void> endListing(String listingId) {
    return _mutate(() => _listingRepository.endListing(listingId));
  }

  Future<void> deleteListing(
    String listingId, {
    List<String> photoUrls = const [],
  }) {
    return _mutate(() async {
      await _listingRepository.deleteListing(listingId);
      if (photoUrls.isEmpty) return;
      try {
        await _photoRepository.deletePhotos(photoUrls);
      } catch (error) {
        // The listing is already gone; orphaned files must not surface as a
        // failed delete to the user.
        debugPrint('❌ [MyListingsCubit] deletePhotos error: $error');
      }
    });
  }

  Future<void> refreshListing(String listingId) {
    return _mutate(() => _listingRepository.refreshListing(listingId));
  }

  void clearActionError() {
    if (state.actionErrorKey == null) return;
    emit(state.copyWith(actionErrorKey: null));
  }

  Future<void> _mutate(Future<void> Function() action) async {
    if (state.isMutating) return;

    emit(state.copyWith(isMutating: true, actionErrorKey: null));
    try {
      await action();
      if (!isClosed) emit(state.copyWith(isMutating: false));
    } catch (error, stackTrace) {
      debugPrint('❌ [MyListingsCubit] action error: $error');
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
    _listingsSubscription?.cancel();
    return super.close();
  }
}
