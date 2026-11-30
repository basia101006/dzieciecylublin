import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/listing_draft.dart';
import '../../models/offer_model.dart';
import '../datasources/offer_data_source.dart';

abstract class OfferRepository {
  Stream<List<OfferModel>> watchReceivedOffers(String userId);

  Future<void> createOffer({
    required String buyerId,
    required String wantedListingId,
    required ListingDraft draft,
  });

  Future<void> respondOffer({
    required String userId,
    required String offerId,
    required OfferStatus status,
  });
}

@LazySingleton(as: OfferRepository)
class OfferRepositoryImpl implements OfferRepository {
  OfferRepositoryImpl(this._dataSource);

  final OfferDataSource _dataSource;

  @override
  Stream<List<OfferModel>> watchReceivedOffers(String userId) {
    try {
      return _dataSource
          .watchReceivedOffers(userId)
          .map(
            (rows) => rows.map(_mapOffer).toList(growable: false),
          );
    } catch (error) {
      debugPrint('❌ [OfferRepository] watchReceivedOffers error: $error');
      rethrow;
    }
  }

  @override
  Future<void> createOffer({
    required String buyerId,
    required String wantedListingId,
    required ListingDraft draft,
  }) async {
    try {
      await _dataSource.createOffer(buyerId, wantedListingId, draft.toRow());
    } catch (error) {
      debugPrint('❌ [OfferRepository] createOffer error: $error');
      rethrow;
    }
  }

  @override
  Future<void> respondOffer({
    required String userId,
    required String offerId,
    required OfferStatus status,
  }) async {
    try {
      await _dataSource.respondOffer(userId, offerId, status.dbValue);
    } catch (error) {
      debugPrint('❌ [OfferRepository] respondOffer error: $error');
      rethrow;
    }
  }

  OfferModel _mapOffer(Map<String, dynamic> raw) {
    return OfferModel(
      id: raw['id'] as String? ?? '',
      wantedListingId: raw['wanted_listing_id'] as String? ?? '',
      buyerId: raw['buyer_id'] as String? ?? '',
      sellerId: raw['seller_id'] as String? ?? '',
      title: raw['title'] as String? ?? '',
      description: raw['description'] as String? ?? '',
      pricePln: (raw['price_pln'] as num?)?.toInt() ?? 0,
      district: raw['district'] as String? ?? '',
      category: raw['category'] as String? ?? '',
      subcategory: raw['subcategory'] as String? ?? '',
      condition: raw['condition'] as String? ?? '',
      brand: raw['brand'] as String? ?? '',
      defects: raw['defects'] as String? ?? '',
      swapFor: raw['swap_for'] as String? ?? '',
      phone: raw['phone'] as String? ?? '',
      photoUrls:
          (raw['photo_urls'] as List?)?.whereType<String>().toList(
            growable: false,
          ) ??
          const [],
      status: OfferStatus.fromDb(raw['status'] as String? ?? ''),
      createdAt: DateTime.tryParse(raw['created_at'] as String? ?? ''),
      decidedAt: DateTime.tryParse(raw['decided_at'] as String? ?? ''),
    );
  }
}
