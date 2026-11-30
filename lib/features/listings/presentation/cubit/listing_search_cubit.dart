import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/listing_engagement_repository.dart';
import '../../data/repositories/listing_repository.dart';
import '../../data/repositories/listing_view_repository.dart';
import '../../models/listing_filters.dart';
import '../../models/listing_matcher.dart';
import '../../models/listing_mode.dart';
import '../../models/listing_model.dart';
import '../../models/listing_reservation.dart';
import '../../models/listing_sort_option.dart';
import '../../models/listing_view_mode.dart';

part 'listing_search_cubit.freezed.dart';

@freezed
abstract class ListingSearchState with _$ListingSearchState {
  const factory ListingSearchState({
    @Default(true) bool isLoading,
    @Default('') String query,
    @Default(ListingFilters()) ListingFilters filters,
    @Default(ListingSortOption.newest) ListingSortOption sort,
    @Default(ListingViewMode.gallery) ListingViewMode viewMode,
    @Default(<ListingModel>[]) List<ListingModel> results,
    Uint8List? photoBytes,
    @Default(<String, DateTime>{}) Map<String, DateTime> reservations,
    @Default(<String>{}) Set<String> pendingReservationIds,
    @Default(<String>{}) Set<String> watchedIds,
    @Default(<String>{}) Set<String> viewedIds,
    @Default(<String>{}) Set<String> compareIds,
    @Default(false) bool isCompareMode,
    String? errorKey,
  }) = _ListingSearchState;
}

/// Per-screen cubit for the marketplace feed. Keeps the raw feed in memory and
/// recomputes the visible results whenever the query, filters or sort change.
/// Results default to "newest first", which is the expected order for a local
/// pickup-only marketplace.
@injectable
class ListingSearchCubit extends Cubit<ListingSearchState> {
  ListingSearchCubit(
    @factoryParam this.mode,
    this._sessionRepository,
    this._listingRepository,
    this._listingViewRepository,
    this._listingEngagementRepository,
  ) : super(const ListingSearchState()) {
    _subscribeToFeed();
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [ListingSearchCubit] session stream error: $error');
      },
    );
  }

  final ListingMode mode;
  final SessionRepository _sessionRepository;
  final ListingRepository _listingRepository;
  final ListingViewRepository _listingViewRepository;
  final ListingEngagementRepository _listingEngagementRepository;

  StreamSubscription<List<ListingModel>>? _feedSubscription;
  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<Set<String>>? _viewedSubscription;
  StreamSubscription<List<ListingReservation>>? _reservationsSubscription;
  StreamSubscription<Set<String>>? _watchedSubscription;
  List<ListingModel> _allListings = const [];
  String? _userId;
  bool _isAnonymous = false;

  void setQuery(String query) {
    if (query == state.query) return;
    _emitResults(state.copyWith(query: query));
  }

  void setFilters(ListingFilters filters) {
    // Manual filters replace the photo search, so its thumbnail must go away.
    _emitResults(state.copyWith(filters: filters, photoBytes: null));
  }

  void clearFilters() {
    if (state.filters.isEmpty && state.photoBytes == null) return;
    _emitResults(
      state.copyWith(filters: const ListingFilters(), photoBytes: null),
    );
  }

  /// Preview photo search: filters by the dominant color of the picked photo.
  /// The thumbnail is kept in the state so the UI can show what was searched.
  void searchByPhoto(Uint8List bytes, String colorKey) {
    _emitResults(
      state.copyWith(
        photoBytes: bytes,
        filters: state.filters.copyWith(colors: {colorKey}),
        errorKey: null,
      ),
    );
  }

  void clearPhotoSearch() {
    if (state.photoBytes == null) return;
    _emitResults(
      state.copyWith(
        photoBytes: null,
        filters: state.filters.copyWith(colors: const <String>{}),
      ),
    );
  }

  void setSort(ListingSortOption sort) {
    if (sort == state.sort) return;
    _emitResults(state.copyWith(sort: sort));
  }

  void setViewMode(ListingViewMode viewMode) {
    if (viewMode == state.viewMode) return;
    emit(state.copyWith(viewMode: viewMode));
  }

  /// Three columns is the widest comparison that still fits a phone screen.
  static const maxCompareItems = 3;

  void toggleCompareMode() {
    emit(state.copyWith(isCompareMode: !state.isCompareMode));
  }

  void toggleCompare(String id) {
    final selected = {...state.compareIds};
    if (selected.contains(id)) {
      selected.remove(id);
    } else if (selected.length < maxCompareItems) {
      selected.add(id);
    }
    emit(state.copyWith(compareIds: selected));
  }

  void clearCompare() {
    if (state.compareIds.isEmpty && !state.isCompareMode) return;
    emit(state.copyWith(compareIds: const <String>{}, isCompareMode: false));
  }

  /// Keeps the compare order, so the columns do not jump when the feed is
  /// filtered or resorted after selecting the listings.
  List<ListingModel> get compareListings => [
    for (final id in state.compareIds)
      ..._allListings.where((listing) => listing.id == id),
  ];

  void reserveListing(String id) {
    if (state.reservations.containsKey(id) ||
        state.pendingReservationIds.contains(id)) {
      return;
    }

    final userId = _userId;
    if (userId == null) {
      emit(state.copyWith(errorKey: 'reservation_session_missing'));
      return;
    }
    if (_isAnonymous) {
      emit(state.copyWith(errorKey: 'guest_action_requires_account'));
      return;
    }

    // The seller must approve the request, so the listing stays active and the
    // buyer only sees an optimistic "waiting" badge until the stream confirms.
    emit(
      state.copyWith(
        pendingReservationIds: {...state.pendingReservationIds, id},
        errorKey: null,
      ),
    );
    unawaited(_persistReservationRequest(id, userId));
  }

  Future<void> _persistReservationRequest(String id, String userId) async {
    try {
      await _listingEngagementRepository.requestReservation(
        listingId: id,
        userId: userId,
      );
    } catch (error) {
      debugPrint('❌ [ListingSearchCubit] reserve error: $error');
      if (isClosed) return;
      emit(
        state.copyWith(
          pendingReservationIds: {...state.pendingReservationIds}..remove(id),
          errorKey: mapErrorToKey(error),
        ),
      );
    }
  }

  void cancelReservation(String id) {
    final hasReservation = state.reservations.containsKey(id);
    final hasRequest = state.pendingReservationIds.contains(id);
    if (!hasReservation && !hasRequest) return;
    emit(
      state.copyWith(
        reservations: {...state.reservations}..remove(id),
        pendingReservationIds: {...state.pendingReservationIds}..remove(id),
        errorKey: null,
      ),
    );
    unawaited(_persistReservationCancel(id));
  }

  Future<void> _persistReservationCancel(String id) async {
    final userId = _userId;
    if (userId == null) return;
    try {
      await _listingEngagementRepository.cancelReservation(
        listingId: id,
        userId: userId,
      );
    } catch (error) {
      debugPrint('❌ [ListingSearchCubit] cancelReservation error: $error');
      if (isClosed) return;
      emit(state.copyWith(errorKey: mapErrorToKey(error)));
    }
  }

  void toggleWatched(String id) {
    final watchedIds = {...state.watchedIds};
    final isWatched = !watchedIds.remove(id);
    if (isWatched) watchedIds.add(id);
    emit(state.copyWith(watchedIds: watchedIds, errorKey: null));
    unawaited(_persistWatch(id, isWatched));
  }

  Future<void> _persistWatch(String id, bool watched) async {
    final userId = _userId;
    if (userId == null) return;
    try {
      await _listingEngagementRepository.setWatched(
        listingId: id,
        userId: userId,
        watched: watched,
      );
    } catch (error) {
      debugPrint('❌ [ListingSearchCubit] setWatched error: $error');
      if (isClosed) return;
      // Revert the optimistic toggle so the icon matches the server state.
      final watchedIds = {...state.watchedIds};
      if (watched) {
        watchedIds.remove(id);
      } else {
        watchedIds.add(id);
      }
      emit(
        state.copyWith(watchedIds: watchedIds, errorKey: mapErrorToKey(error)),
      );
    }
  }

  /// Marks the listing as viewed by the current user. The badge appears
  /// immediately (optimistic) and the stream confirms the persisted row.
  Future<void> markViewed(String id) async {
    if (state.viewedIds.contains(id)) return;

    emit(state.copyWith(viewedIds: {...state.viewedIds, id}));

    final userId = _userId;
    if (userId == null) return;
    try {
      await _listingViewRepository.markViewed(userId, id);
    } catch (error) {
      debugPrint('❌ [ListingSearchCubit] markViewed error: $error');
    }
  }

  void _onSessionChanged(SessionStatusModel status) {
    final userId = status.sessionOrNull?.userId;
    _isAnonymous = status.sessionOrNull?.isAnonymous ?? false;
    if (userId == _userId && _viewedSubscription != null) return;

    _userId = userId;
    _viewedSubscription?.cancel();
    _viewedSubscription = null;
    _reservationsSubscription?.cancel();
    _reservationsSubscription = null;
    _watchedSubscription?.cancel();
    _watchedSubscription = null;

    if (userId == null) {
      if (state.viewedIds.isNotEmpty ||
          state.reservations.isNotEmpty ||
          state.watchedIds.isNotEmpty) {
        emit(
          state.copyWith(
            viewedIds: const <String>{},
            reservations: const <String, DateTime>{},
            pendingReservationIds: const <String>{},
            watchedIds: const <String>{},
          ),
        );
      }
      return;
    }

    _viewedSubscription = _listingViewRepository
        .watchViewedListingIds(userId)
        .listen(
          (ids) {
            if (setEquals(ids, state.viewedIds)) return;
            emit(state.copyWith(viewedIds: ids));
          },
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [ListingSearchCubit] viewed stream error: $error');
          },
        );

    _reservationsSubscription = _listingEngagementRepository
        .watchReservations(userId)
        .listen(
          (reservations) {
            final now = DateTime.now();
            final accepted = <String, DateTime>{};
            final pending = <String>{};
            for (final reservation in reservations) {
              if (reservation.isPending) {
                pending.add(reservation.listingId);
              } else if (reservation.isActiveAt(now)) {
                final endsAt = reservation.reservedUntil;
                if (endsAt != null) accepted[reservation.listingId] = endsAt;
              }
            }
            pending.removeAll(accepted.keys);
            emit(
              state.copyWith(
                reservations: accepted,
                pendingReservationIds: pending,
              ),
            );
          },
          onError: (Object error, StackTrace stackTrace) {
            debugPrint(
              '❌ [ListingSearchCubit] reservations stream error: $error',
            );
          },
        );

    _watchedSubscription = _listingEngagementRepository
        .watchWatchedListingIds(userId)
        .listen(
          (ids) {
            if (setEquals(ids, state.watchedIds)) return;
            emit(state.copyWith(watchedIds: ids));
          },
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [ListingSearchCubit] watched stream error: $error');
          },
        );
  }

  String? get currentUserId => _userId;

  /// Reserved listings from the full feed, including ones hidden by the
  /// current search query or filters.
  List<ListingModel> get reservedListings {
    final now = DateTime.now();
    return _allListings
        .where(
          (listing) => state.reservations[listing.id]?.isAfter(now) ?? false,
        )
        .toList();
  }

  /// Listings with a request waiting for the seller, from the full feed.
  List<ListingModel> get pendingListings {
    return _allListings
        .where(
          (listing) => state.pendingReservationIds.contains(listing.id),
        )
        .toList();
  }

  /// Watched listings from the full feed, including ones hidden by the current
  /// search query or filters.
  List<ListingModel> get watchedListings {
    return _allListings
        .where((listing) => state.watchedIds.contains(listing.id))
        .toList();
  }

  /// Safe to call repeatedly: cancels the previous subscription first.
  void retry() => _subscribeToFeed();

  void _subscribeToFeed() {
    _feedSubscription?.cancel();
    emit(state.copyWith(isLoading: true, errorKey: null));
    _feedSubscription = _listingRepository.watchActiveListings().listen(
      (listings) {
        _allListings = listings;
        _emitResults(state);
      },
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [ListingSearchCubit] feed stream error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  void _emitResults(ListingSearchState next) {
    final results = _computeResults(next);
    emit(next.copyWith(isLoading: false, results: results, errorKey: null));
  }

  List<ListingModel> _computeResults(ListingSearchState next) {
    final filtered = _allListings
        .where(
          (listing) =>
              _matchesMode(listing) &&
              listingMatchesSearch(listing, next.query, next.filters),
        )
        .toList();

    filtered.sort(_comparatorFor(next.sort));
    return List<ListingModel>.unmodifiable(filtered);
  }

  /// Each section shows only its own kind of listing. Selling keeps only paid
  /// items; free give-away items live in the "Oddam" section and wanted ads in
  /// the "Kupię" section.
  bool _matchesMode(ListingModel listing) {
    return switch (mode) {
      ListingMode.sell => !listing.isWanted && listing.pricePln > 0,
      ListingMode.give => !listing.isWanted && listing.pricePln == 0,
      ListingMode.buy => listing.isWanted,
    };
  }

  int Function(ListingModel, ListingModel) _comparatorFor(
    ListingSortOption sort,
  ) {
    return switch (sort) {
      ListingSortOption.newest => (a, b) => _createdAt(
        b,
      ).compareTo(_createdAt(a)),
      ListingSortOption.cheapest => (a, b) => a.pricePln.compareTo(b.pricePln),
      ListingSortOption.mostExpensive => (a, b) => b.pricePln.compareTo(
        a.pricePln,
      ),
    };
  }

  DateTime _createdAt(ListingModel listing) {
    return listing.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
  }

  @override
  Future<void> close() {
    _feedSubscription?.cancel();
    _sessionSubscription?.cancel();
    _viewedSubscription?.cancel();
    _reservationsSubscription?.cancel();
    _watchedSubscription?.cancel();
    return super.close();
  }
}
