import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/listing_reservation.dart';
import '../datasources/listing_engagement_data_source.dart';

abstract class ListingEngagementRepository {
  Stream<List<ListingReservation>> watchReservations(String userId);

  Stream<List<ListingReservation>> watchReservationsForSeller(String sellerId);

  Stream<Set<String>> watchWatchedListingIds(String userId);

  Future<void> requestReservation({
    required String listingId,
    required String userId,
  });

  Future<void> respondReservation({
    required String reservationId,
    required ReservationStatus status,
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
      return _dataSource
          .watchReservations(userId)
          .map((rows) => _mapRows(rows));
    } catch (error) {
      debugPrint(
        '[ListingEngagementRepository] watchReservations error: $error',
      );
      rethrow;
    }
  }

  @override
  Stream<List<ListingReservation>> watchReservationsForSeller(String sellerId) {
    try {
      return _dataSource
          .watchReservationsForSeller(sellerId)
          .map((rows) => _mapRows(rows));
    } catch (error) {
      debugPrint(
        '[ListingEngagementRepository] watchReservationsForSeller error: $error',
      );
      rethrow;
    }
  }

  List<ListingReservation> _mapRows(List<Map<String, dynamic>> rows) {
    final now = DateTime.now();
    return rows
        .map(_mapReservation)
        .where(
          (reservation) =>
              reservation.isPending || reservation.isActiveAt(now),
        )
        .toList(growable: false);
  }

  ListingReservation _mapReservation(Map<String, dynamic> row) {
    return ListingReservation(
      id: row['id'] as String? ?? '',
      listingId: row['listing_id'] as String,
      reservedUntil: DateTime.tryParse(
        row['reserved_until'] as String? ?? '',
      )?.toLocal(),
      status: _statusFromRow(row['status'] as String?),
      reserverId: row['reserver_id'] as String? ?? '',
      sellerId: row['seller_id'] as String? ?? '',
      reserverName: row['reserver_name'] as String? ?? '',
      listingTitle: row['listing_title'] as String? ?? '',
      pricePln: (row['price_pln'] as num?)?.toInt() ?? 0,
      district: row['district'] as String? ?? '',
      category: row['category'] as String? ?? '',
      photoUrl: row['photo_url'] as String? ?? '',
    );
  }

  ReservationStatus _statusFromRow(String? raw) {
    return switch (raw) {
      'pending' => ReservationStatus.pending,
      'rejected' => ReservationStatus.rejected,
      _ => ReservationStatus.accepted,
    };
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
        '[ListingEngagementRepository] watchWatchedListingIds error: $error',
      );
      rethrow;
    }
  }

  @override
  Future<void> requestReservation({
    required String listingId,
    required String userId,
  }) async {
    try {
      await _dataSource.requestReservation(
        listingId: listingId,
        userId: userId,
      );
    } catch (error) {
      debugPrint(
        '[ListingEngagementRepository] requestReservation error: $error',
      );
      rethrow;
    }
  }

  @override
  Future<void> respondReservation({
    required String reservationId,
    required ReservationStatus status,
  }) async {
    try {
      await _dataSource.respondReservation(
        reservationId: reservationId,
        status: status.name,
      );
    } catch (error) {
      debugPrint(
        '[ListingEngagementRepository] respondReservation error: $error',
      );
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
        '[ListingEngagementRepository] cancelReservation error: $error',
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
      debugPrint('[ListingEngagementRepository] setWatched error: $error');
      rethrow;
    }
  }
}
