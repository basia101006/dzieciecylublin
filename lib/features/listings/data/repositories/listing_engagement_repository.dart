import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/listing_reservation.dart';
import '../datasources/listing_engagement_data_source.dart';

abstract class ListingEngagementRepository {
  Stream<List<ListingReservation>> watchReservations(String userId);

  Stream<Set<String>> watchWatchedListingIds(String userId);

  Future<void> reserve({
    required String listingId,
    required String userId,
    required DateTime reservedUntil,
  });

  Future<void> cancelReservation({
    required String listingId,
    required String userId,
  });

  Future<void> setWatched({
    required String listingId,
    required String userId,
    required bool watched,
  });
}

@LazySingleton(as: ListingEngagementRepository)
class ListingEngagementRepositoryImpl implements ListingEngagementRepository {
  ListingEngagementRepositoryImpl(this._dataSource);

  final ListingEngagementDataSource _dataSource;

  @override
  Stream<List<ListingReservation>> watchReservations(String userId) {
    try {
      return _dataSource.watchReservations(userId).map((rows) {
        final now = DateTime.now();
        return rows
            .map(
              (row) => ListingReservation(
                listingId: row['listing_id'] as String,
                reservedUntil:
                    DateTime.tryParse(
                      row['reserved_until'] as String? ?? '',
                    )?.toLocal() ??
                    DateTime.fromMillisecondsSinceEpoch(0),
              ),
            )
            .where((reservation) => reservation.isActiveAt(now))
            .toList(growable: false);
      });
    } catch (error) {
      debugPrint(
        '❌ [ListingEngagementRepository] watchReservations error: $error',
      );
      rethrow;
    }
  }

  @override
  Stream<Set<String>> watchWatchedListingIds(String userId) {
    try {
      return _dataSource
          .watchWatches(userId)
          .map(
            (rows) => rows
                .map((row) => row['listing_id'] as String?)
                .whereType<String>()
                .toSet(),
          );
    } catch (error) {
      debugPrint(
        '❌ [ListingEngagementRepository] watchWatchedListingIds error: $error',
      );
      rethrow;
    }
  }

  @override
  Future<void> reserve({
    required String listingId,
    required String userId,
    required DateTime reservedUntil,
  }) async {
    try {
      await _dataSource.reserve(
        listingId: listingId,
        userId: userId,
        reservedUntil: reservedUntil,
      );
    } catch (error) {
      debugPrint('❌ [ListingEngagementRepository] reserve error: $error');
      rethrow;
    }
  }

  @override
  Future<void> cancelReservation({
    required String listingId,
    required String userId,
  }) async {
    try {
      await _dataSource.cancelReservation(listingId: listingId, userId: userId);
    } catch (error) {
      debugPrint(
        '❌ [ListingEngagementRepository] cancelReservation error: $error',
      );
      rethrow;
    }
  }

  @override
  Future<void> setWatched({
    required String listingId,
    required String userId,
    required bool watched,
  }) async {
    try {
      await _dataSource.setWatched(
        listingId: listingId,
        userId: userId,
        watched: watched,
      );
    } catch (error) {
      debugPrint('❌ [ListingEngagementRepository] setWatched error: $error');
      rethrow;
    }
  }
}
