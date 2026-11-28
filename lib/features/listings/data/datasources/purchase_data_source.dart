import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to the buyer-side purchase history. Purchases are
/// written through SECURITY DEFINER RPCs because hiding/reactivating the
/// seller's listing is not allowed by the listings RLS policies.
abstract class PurchaseDataSource {
  Stream<List<Map<String, dynamic>>> watchPurchases(String userId);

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

class SupabasePurchaseDataSource implements PurchaseDataSource {
  SupabasePurchaseDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__purchases';

  final SupabaseClient _supabaseClient;

  @override
  Stream<List<Map<String, dynamic>>> watchPurchases(String userId) {
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('buyer_id', userId);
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
      await _supabaseClient.rpc(
        'dzieciecylublin__purchase_listing',
        params: {'p_listing_id': listingId},
      );
    } catch (error) {
      debugPrint('❌ [PurchaseDataSource] purchaseListing error: $error');
      rethrow;
    }
  }

  @override
  Future<void> cancelPurchase(String userId, String listingId) async {
    try {
      await _supabaseClient.rpc(
        'dzieciecylublin__cancel_purchase',
        params: {'p_listing_id': listingId},
      );
    } catch (error) {
      debugPrint('❌ [PurchaseDataSource] cancelPurchase error: $error');
      rethrow;
    }
  }

  @override
  Future<void> markReceived(String userId, String listingId) async {
    try {
      await _supabaseClient.rpc(
        'dzieciecylublin__mark_purchase_received',
        params: {'p_listing_id': listingId},
      );
    } catch (error) {
      debugPrint('❌ [PurchaseDataSource] markReceived error: $error');
      rethrow;
    }
  }
}

class PreviewPurchaseDataSource implements PurchaseDataSource {
  final Map<String, List<Map<String, dynamic>>> _rows = {};
  final Map<String, BehaviorSubject<List<Map<String, dynamic>>>> _subjects = {};

  @override
  Stream<List<Map<String, dynamic>>> watchPurchases(String userId) {
    return _subject(userId).stream;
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
    final rows = _rowsFor(userId);
    if (rows.any((row) => row['listing_id'] == listingId)) return;

    rows.insert(0, {
      'id': 'purchase-$userId-$listingId',
      'buyer_id': userId,
      'listing_id': listingId,
      'seller_id': '',
      'title': title,
      'price_pln': pricePln,
      'photo_url': photoUrl,
      'district': district,
      'category': category,
      'received_at': null,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    });
    _emit(userId);
  }

  @override
  Future<void> cancelPurchase(String userId, String listingId) async {
    final rows = _rowsFor(userId);
    final before = rows.length;
    rows.removeWhere(
      (row) =>
          row['listing_id'] == listingId && row['received_at'] == null,
    );
    if (rows.length == before) {
      throw Exception('purchase_not_found');
    }
    _emit(userId);
  }

  @override
  Future<void> markReceived(String userId, String listingId) async {
    final rows = _rowsFor(userId);
    final row = rows.firstWhere(
      (row) => row['listing_id'] == listingId,
      orElse: () => throw Exception('purchase_not_found'),
    );
    if (row['received_at'] != null) {
      throw Exception('purchase_not_found');
    }
    row['received_at'] = DateTime.now().toUtc().toIso8601String();
    _emit(userId);
  }

  List<Map<String, dynamic>> _rowsFor(String userId) {
    return _rows.putIfAbsent(userId, () => []);
  }

  BehaviorSubject<List<Map<String, dynamic>>> _subject(String userId) {
    return _subjects.putIfAbsent(
      userId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        List.unmodifiable(_rowsFor(userId)),
      ),
    );
  }

  void _emit(String userId) {
    final subject = _subjects[userId];
    if (subject == null || subject.isClosed) return;
    subject.add(List.unmodifiable(_rowsFor(userId)));
  }
}
