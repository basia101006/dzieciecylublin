import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../shared/error_messages.dart';
import '../../data/repositories/listing_repository.dart';
import '../../models/listing_filters.dart';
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
    String? errorKey,
  }) = _ListingSearchState;
}

/// Per-screen cubit for the marketplace feed. Keeps the raw feed in memory and
/// recomputes the visible results whenever the query, filters or sort change.
/// Results default to "nearest first", which is the expected order for local
/// pickup-only listings.
@injectable
class ListingSearchCubit extends Cubit<ListingSearchState> {
  ListingSearchCubit(this._listingRepository)
    : super(const ListingSearchState()) {
    _subscribeToFeed();
  }

  final ListingRepository _listingRepository;

  StreamSubscription<List<ListingModel>>? _feedSubscription;
  List<ListingModel> _allListings = const [];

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
      state.copyWith(
        reservations: {...state.reservations}..remove(id),
      ),
    );
  }

  void toggleWatched(String id) {
    final watchedIds = {...state.watchedIds};
    if (!watchedIds.remove(id)) watchedIds.add(id);
    _emitResults(state.copyWith(watchedIds: watchedIds));
  }

  /// Reserved listings from the full feed, including ones hidden by the
  /// current search query or filters.
  List<ListingModel> get reservedListings {
    final now = DateTime.now();
    return _allListings
        .where(
          (listing) =>
              state.reservations[listing.id]?.isAfter(now) ?? false,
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
    final query = next.query.trim().toLowerCase();
    final filters = next.filters;

    final filtered = _allListings.where((listing) {
      if (query.isNotEmpty) {
        final matchesTitle = listing.title.toLowerCase().contains(query);
        final matchesDescription = listing.description
            .toLowerCase()
            .contains(query);
        final matchesDistrict = listing.district.toLowerCase().contains(query);
        if (!matchesTitle && !matchesDescription && !matchesDistrict) {
          return false;
        }
      }

      if (filters.genders.isNotEmpty &&
          !filters.genders.contains(listing.gender)) {
        return false;
      }
      if (filters.colors.isNotEmpty &&
          !filters.colors.contains(listing.color)) {
        return false;
      }
      if (filters.sizes.isNotEmpty && !filters.sizes.contains(listing.size)) {
        return false;
      }
      if (filters.categories.isNotEmpty &&
          !filters.categories.contains(listing.category)) {
        return false;
      }
      if (filters.districts.isNotEmpty &&
          !filters.districts.contains(listing.district)) {
        return false;
      }
      if (filters.priceFrom != null && listing.pricePln < filters.priceFrom!) {
        return false;
      }
      if (filters.priceTo != null && listing.pricePln > filters.priceTo!) {
        return false;
      }
      if (filters.onlyNew && !listing.isNew) return false;

      return true;
    }).toList();

    filtered.sort(_comparatorFor(next.sort));
    return List<ListingModel>.unmodifiable(filtered);
  }

  int Function(ListingModel, ListingModel) _comparatorFor(
    ListingSortOption sort,
  ) {
    return switch (sort) {
      ListingSortOption.newest => (a, b) =>
        _createdAt(b).compareTo(_createdAt(a)),
      ListingSortOption.cheapest => (a, b) => a.pricePln.compareTo(b.pricePln),
      ListingSortOption.mostExpensive => (a, b) =>
        b.pricePln.compareTo(a.pricePln),
      ListingSortOption.nearest => (a, b) =>
        a.distanceKm.compareTo(b.distanceKm),
    };
  }

  DateTime _createdAt(ListingModel listing) {
    return listing.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);
  }

  @override
  Future<void> close() {
    _feedSubscription?.cancel();
    return super.close();
  }
}
