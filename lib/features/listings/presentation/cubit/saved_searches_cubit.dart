import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/saved_search_repository.dart';
import '../../models/listing_filters.dart';
import '../../models/saved_search_model.dart';

part 'saved_searches_cubit.freezed.dart';

@freezed
abstract class SavedSearchesState with _$SavedSearchesState {
  const factory SavedSearchesState({
    @Default(true) bool isLoading,
    @Default(<SavedSearch>[]) List<SavedSearch> searches,
    @Default(false) bool isMutating,
    String? errorKey,
    String? actionErrorKey,
  }) = _SavedSearchesState;
}

/// Per-screen cubit for the current user's watched searches. Follows the
/// session stream so switching accounts swaps the watched list.
@injectable
class SavedSearchesCubit extends Cubit<SavedSearchesState> {
  SavedSearchesCubit(this._sessionRepository, this._savedSearchRepository)
    : super(const SavedSearchesState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [SavedSearchesCubit] session stream error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  final SavedSearchRepository _savedSearchRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<List<SavedSearch>>? _searchesSubscription;
  String? _userId;

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    if (userId == _userId && _searchesSubscription != null) return;

    _userId = userId;
    _searchesSubscription?.cancel();
    _searchesSubscription = null;

    if (userId == null) {
      emit(const SavedSearchesState(isLoading: false));
      return;
    }

    _subscribeToSearches(userId);
  }

  void _subscribeToSearches(String userId) {
    emit(state.copyWith(isLoading: true, errorKey: null, searches: const []));
    _searchesSubscription = _savedSearchRepository
        .watchSavedSearches(userId)
        .listen(
          (searches) => emit(
            state.copyWith(
              isLoading: false,
              searches: searches,
              errorKey: null,
            ),
          ),
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [SavedSearchesCubit] searches stream error: $error');
            emit(
              state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)),
            );
          },
        );
  }

  /// Persists the given search as watched. Returns `false` when there was
  /// nothing to save (empty query and filters) or the write failed.
  Future<bool> saveCurrent({
    required String query,
    required ListingFilters filters,
  }) async {
    final userId = _userId;
    if (userId == null || state.isMutating) return false;

    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty && filters.isEmpty) return false;

    final alreadyWatched = state.searches.any(
      (search) => search.query == trimmedQuery && search.filters == filters,
    );
    if (alreadyWatched) return true;

    emit(state.copyWith(isMutating: true, actionErrorKey: null));
    try {
      await _savedSearchRepository.saveSearch(
        userId: userId,
        query: trimmedQuery,
        filters: filters,
      );
      if (!isClosed) emit(state.copyWith(isMutating: false));
      return true;
    } catch (error, stackTrace) {
      debugPrint('❌ [SavedSearchesCubit] saveCurrent error: $error');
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

  Future<bool> remove(String id) async {
    final userId = _userId;
    if (userId == null || state.isMutating) return false;

    emit(state.copyWith(isMutating: true, actionErrorKey: null));
    try {
      await _savedSearchRepository.deleteSearch(userId, id);
      if (!isClosed) emit(state.copyWith(isMutating: false));
      return true;
    } catch (error, stackTrace) {
      debugPrint('❌ [SavedSearchesCubit] remove error: $error');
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

  /// Safe to call repeatedly: cancels the previous subscription first.
  void retry() {
    final userId = _userId;
    if (userId == null) return;

    _searchesSubscription?.cancel();
    _searchesSubscription = null;
    _subscribeToSearches(userId);
  }

  @override
  Future<void> close() {
    _sessionSubscription?.cancel();
    _searchesSubscription?.cancel();
    return super.close();
  }
}
