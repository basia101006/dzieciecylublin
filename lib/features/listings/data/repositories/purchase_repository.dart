import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/purchase_model.dart';
import '../datasources/purchase_data_source.dart';

abstract class PurchaseRepository {
  Stream<List<PurchaseModel>> watchPurchases(String userId);

  Future<void> purchaseListing(
    String userId,
    String listingId, {
    String title = '',
    int pricePln = 0,
    String photoUrl = '',
    String district = '',
    String category = '',
  });

  Future<void> cancelPurchase(String userId, String listingId);

  Future<void> markReceived(String userId, String listingId);
}

@LazySingleton(as: PurchaseRepository)
class PurchaseRepositoryImpl implements PurchaseRepository {
  PurchaseRepositoryImpl(this._dataSource);

  final PurchaseDataSource _dataSource;

  @override
  Stream<List<PurchaseModel>> watchPurchases(String userId) {
    return _dataSource.watchPurchases(userId).map((rows) {
      final purchases = rows.map(_mapRow).toList()
        ..sort((a, b) {
          final left = a.createdAt;
          final right = b.createdAt;
          if (left == null || right == null) return 0;
          return right.compareTo(left);
        });
      return purchases;
    });
  }

  @override
  Future<void> purchaseListing(
    String userId,
    String listingId, {
    String title = '',
    int pricePln = 0,
    String photoUrl = '',
    String district = '',
    String category = '',
  }) async {
    try {
      await _dataSource.purchaseListing(
        userId,
        listingId,
        title: title,
        pricePln: pricePln,
        photoUrl: photoUrl,
        district: district,
        category: category,
      );
    } catch (error) {
      debugPrint('❌ [PurchaseRepository] purchaseListing error: $error');
      rethrow;
    }
  }

  @override
  Future<void> cancelPurchase(String userId, String listingId) async {
    try {
      await _dataSource.cancelPurchase(userId, listingId);
    } catch (error) {
      debugPrint('❌ [PurchaseRepository] cancelPurchase error: $error');
      rethrow;
    }
  }

  @override
  Future<void> markReceived(String userId, String listingId) async {
    try {
      await _dataSource.markReceived(userId, listingId);
    } catch (error) {
      debugPrint('❌ [PurchaseRepository] markReceived error: $error');
      rethrow;
    }
  }

  PurchaseModel _mapRow(Map<String, dynamic> raw) {
    return PurchaseModel(
      id: raw['id'] as String? ?? '',
      listingId: raw['listing_id'] as String? ?? '',
      sellerId: raw['seller_id'] as String? ?? '',
      title: raw['title'] as String? ?? '',
      pricePln: (raw['price_pln'] as num?)?.toInt() ?? 0,
      photoUrl: raw['photo_url'] as String? ?? '',
      district: raw['district'] as String? ?? '',
      category: raw['category'] as String? ?? '',
      receivedAt: DateTime.tryParse(raw['received_at'] as String? ?? ''),
      createdAt: DateTime.tryParse(raw['created_at'] as String? ?? ''),
    );
  }
}
