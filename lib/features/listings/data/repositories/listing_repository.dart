import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/listing_model.dart';
import '../datasources/listing_data_source.dart';

abstract class ListingRepository {
  Stream<List<ListingModel>> watchUserListings(String userId);

  Stream<List<ListingModel>> watchNearbyListings();
}

@LazySingleton(as: ListingRepository)
class ListingRepositoryImpl implements ListingRepository {
  ListingRepositoryImpl(this._dataSource);

  final ListingDataSource _dataSource;

  @override
  Stream<List<ListingModel>> watchUserListings(String userId) {
    try {
      return _dataSource.watchUserListings(userId).map(
        (rows) => rows.map(_mapListing).toList(growable: false),
      );
    } catch (error) {
      debugPrint('❌ [ListingRepository] watchUserListings error: $error');
      rethrow;
    }
  }

  @override
  Stream<List<ListingModel>> watchNearbyListings() {
    try {
      return _dataSource.watchNearbyListings().map(
        (rows) => rows.map(_mapListing).toList(growable: false),
      );
    } catch (error) {
      debugPrint('❌ [ListingRepository] watchNearbyListings error: $error');
      rethrow;
    }
  }

  ListingModel _mapListing(Map<String, dynamic> raw) {
    return ListingModel(
      id: raw['id'] as String? ?? '',
      title: raw['title'] as String? ?? '',
      pricePln: (raw['price_pln'] as num?)?.toInt() ?? 0,
      district: raw['district'] as String? ?? '',
      status: _mapStatus(raw['status'] as String?),
      reservedForName: raw['reserved_for_name'] as String?,
      createdAt: DateTime.tryParse(raw['created_at'] as String? ?? ''),
      gender: raw['gender'] as String? ?? '',
      color: raw['color'] as String? ?? '',
      size: raw['size'] as String? ?? '',
      category: raw['category'] as String? ?? '',
      isNew: raw['is_new'] as bool? ?? false,
      distanceKm: (raw['distance_km'] as num?)?.toDouble() ?? 0,
    );
  }

  ListingStatus _mapStatus(String? raw) {
    return switch (raw) {
      'finished' => ListingStatus.finished,
      'reserved' => ListingStatus.reserved,
      _ => ListingStatus.active,
    };
  }
}
