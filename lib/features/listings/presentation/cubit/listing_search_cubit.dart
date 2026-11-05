import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/listing_repository.dart';
import '../../data/repositories/listing_view_repository.dart';
import '../../models/listing_filters.dart';
import '../../models/listing_matcher.dart';
import '../../models/listing_mode.dart';
import '../../models/listing_model.dart';
import '../../models/listing_sort_option.dart';
import '../../models/listing_view_mode.dart';

part 'listing_search_cubit.freezed.dart';

@freezed
abstract class ListingSearchState with _$ListingSearchState {
  const factory ListingSearchState({
    @Default(true) bool isLoading,
    @Default('') String query,
    @Default(ListingFilters()) ListingFilters filters,
    @Default(ListingSortOption.nearest) ListingSortOption sort,
    @Default(ListingViewMode.gallery) ListingViewMode viewMode,
    @Default(<ListingModel>[]) List<ListingModel> results,
    Uint8List? photoBytes,
    @Default(<String, DateTime>{}) Map<String, DateTime> reservations,
    @Default(<String>{}) Set<String> watchedIds,
    @Default(<String>{}) Set<String> viewedIds,
    String? errorKey,
  }) = _ListingSearchState;
}

/// Per-screen cubit for the marketplace feed. Keeps the raw feed in memory and
/// recomputes the visible results whenever the query, filters or sort change.
/// Results default to "nearest first", which is the expected order for local
/// pickup-only listings.
@injectable
class ListingSearchCubit extends Cubit<ListingSearchState> {
  ListingSearchCubit(
    @factoryParam this.mode,
    this._sessionRepository,
    this._listingRepository,
    this._listingViewRepository,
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

  StreamSubscription<List<ListingModel>>? _feedSubscription;
  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<Set<String>>? _viewedSubscription;
  List<ListingModel> _allListings = const [];
  String? _userId;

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

  /// Listings can be held for pickup for 8 hours, which is enough time to
  /// arrange a meeting in the same district.
  static const reservationDuration = Duration(hours: 8);

  void reserveListing(String id) {
    _emitResults(
      state.copyWith(
        reservations: {
          ...state.reservations,
          id: DateTime.now().add(reservationDuration),
        },
      ),
    );
  }

  void cancelReservation(String id) {
    if (!state.reservations.containsKey(id)) return;
    _emitResults(
      state.copyWith(reservations: {...state.reservations}..remove(id)),
    );
  }

  void toggleWatched(String id) {
    final watchedIds = {...state.watchedIds};
    if (!watchedIds.remove(id)) watchedIds.add(id);
    _emitResults(state.copyWith(watchedIds: watchedIds));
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
    if (userId == _userId && _viewedSubscription != null) return;

    _userId = userId;
    _viewedSubscription?.cancel();
    _viewedSubscription = null;

    if (userId == null) {
      if (state.viewedIds.isNotEmpty) {
        emit(state.copyWith(viewedIds: const <String>{}));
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
  }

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
    _feedSubscription = _listingRepository.watchNearbyListings().listen(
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
      ListingSortOption.nearest => (a, b) => a.distanceKm.compareTo(
        b.distanceKm,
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
    return super.close();
  }
}
