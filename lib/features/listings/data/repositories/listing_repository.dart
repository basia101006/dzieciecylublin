import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/listing_draft.dart';
import '../../models/listing_model.dart';
import '../datasources/listing_data_source.dart';

abstract class ListingRepository {
  Stream<List<ListingModel>> watchUserListings(String userId);

  Stream<List<ListingModel>> watchActiveListings();

  Future<ListingModel> fetchListing(String listingId);

  Future<ListingModel> createListing(String sellerId, ListingDraft draft);

  Future<ListingModel> updateListing(String listingId, ListingDraft draft);

  Future<void> endListing(String listingId);

  Future<void> deleteListing(String listingId);

  Future<void> refreshListing(String listingId);
}

@LazySingleton(as: ListingRepository)
class ListingRepositoryImpl implements ListingRepository {
  ListingRepositoryImpl(this._dataSource);

  final ListingDataSource _dataSource;

  @override
  Stream<List<ListingModel>> watchUserListings(String userId) {
    try {
      return _dataSource
          .watchUserListings(userId)
          .map((rows) => rows.map(_mapListing).toList(growable: false));
    } catch (error) {
      debugPrint('❌ [ListingRepository] watchUserListings error: $error');
      rethrow;
    }
  }

  @override
  Stream<List<ListingModel>> watchActiveListings() {
    try {
      return _dataSource.watchActiveListings().map(
        (rows) => rows.map(_mapListing).toList(growable: false),
      );
    } catch (error) {
      debugPrint('❌ [ListingRepository] watchActiveListings error: $error');
      rethrow;
    }
  }

  @override
  Future<ListingModel> fetchListing(String listingId) async {
    try {
      final row = await _dataSource.fetchListing(listingId);
      return _mapListing(row);
    } catch (error) {
      debugPrint('❌ [ListingRepository] fetchListing error: $error');
      rethrow;
    }
  }

  @override
  Future<ListingModel> createListing(
    String sellerId,
    ListingDraft draft,
  ) async {
    try {
      final row = await _dataSource.createListing(sellerId, draft.toRow());
      return _mapListing(row);
    } catch (error) {
      debugPrint('❌ [ListingRepository] createListing error: $error');
      rethrow;
    }
  }

  @override
  Future<ListingModel> updateListing(
    String listingId,
    ListingDraft draft,
  ) async {
    try {
      final row = await _dataSource.updateListing(listingId, draft.toRow());
      return _mapListing(row);
    } catch (error) {
      debugPrint('❌ [ListingRepository] updateListing error: $error');
      rethrow;
    }
  }

  @override
  Future<void> endListing(String listingId) async {
    try {
      await _dataSource.endListing(listingId);
    } catch (error) {
      debugPrint('❌ [ListingRepository] endListing error: $error');
      rethrow;
    }
  }

  @override
  Future<void> deleteListing(String listingId) async {
    try {
      await _dataSource.deleteListing(listingId);
    } catch (error) {
      debugPrint('❌ [ListingRepository] deleteListing error: $error');
      rethrow;
    }
  }

  @override
  Future<void> refreshListing(String listingId) async {
    try {
      await _dataSource.refreshListing(listingId);
    } catch (error) {
      debugPrint('❌ [ListingRepository] refreshListing error: $error');
      rethrow;
    }
  }

  ListingModel _mapListing(Map<String, dynamic> raw) {
    return ListingModel(
      id: raw['id'] as String? ?? '',
      title: raw['title'] as String? ?? '',
      pricePln: (raw['price_pln'] as num?)?.toInt() ?? 0,
      district: raw['district'] as String? ?? '',
      sellerId: raw['seller_id'] as String? ?? '',
      status: _mapStatus(raw['status'] as String?),
      reservedForName: raw['reserved_for_name'] as String?,
      createdAt: DateTime.tryParse(raw['created_at'] as String? ?? ''),
      gender: raw['gender'] as String? ?? '',
      color: raw['color'] as String? ?? '',
      size: raw['size'] as String? ?? '',
      category: raw['category'] as String? ?? '',
      subcategory: raw['subcategory'] as String? ?? '',
      isNew: raw['is_new'] as bool? ?? false,
      isWanted: raw['is_wanted'] as bool? ?? false,
      description: raw['description'] as String? ?? '',
      phone: raw['phone'] as String? ?? '',
      brand: raw['brand'] as String? ?? '',
      condition: raw['condition'] as String? ?? '',
      defects: raw['defects'] as String? ?? '',
      swapFor: raw['swap_for'] as String? ?? '',
      photoCount: (raw['photo_count'] as num?)?.toInt() ?? 0,
      photoUrls:
          (raw['photo_urls'] as List?)?.whereType<String>().toList(
            growable: false,
          ) ??
          const [],
      views: (raw['views'] as num?)?.toInt() ?? 0,
      watchedCount: (raw['watched_count'] as num?)?.toInt() ?? 0,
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
