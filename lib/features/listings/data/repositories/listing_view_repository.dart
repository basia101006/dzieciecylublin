import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../datasources/listing_view_data_source.dart';

abstract class ListingViewRepository {
  Stream<Set<String>> watchViewedListingIds(String userId);

  Future<void> markViewed(String userId, String listingId);
}

@LazySingleton(as: ListingViewRepository)
class ListingViewRepositoryImpl implements ListingViewRepository {
  ListingViewRepositoryImpl(this._dataSource);

  final ListingViewDataSource _dataSource;

  @override
  Stream<Set<String>> watchViewedListingIds(String userId) {
    try {
      return _dataSource
          .watchViews(userId)
          .map(
            (rows) => rows
                .map((row) => row['listing_id'] as String?)
                .whereType<String>()
                .toSet(),
          );
    } catch (error) {
      debugPrint(
        '❌ [ListingViewRepository] watchViewedListingIds error: $error',
      );
      rethrow;
    }
  }

  @override
  Future<void> markViewed(String userId, String listingId) async {
    try {
      await _dataSource.markViewed(userId, listingId);
    } catch (error) {
      debugPrint('❌ [ListingViewRepository] markViewed error: $error');
      rethrow;
    }
  }
}
