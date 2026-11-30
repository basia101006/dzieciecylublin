import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to offers received for the current user's wanted ads.
/// Offers are written and answered through SECURITY DEFINER RPCs because the
/// buyer/seller pair and the decision rights are not expressible in RLS.
abstract class OfferDataSource {
  Stream<List<Map<String, dynamic>>> watchReceivedOffers(String userId);

  Future<void> createOffer(
    String buyerId,
    String wantedListingId,
    Map<String, dynamic> fields,
  );

  Future<void> respondOffer(String userId, String offerId, String status);
}

class SupabaseOfferDataSource implements OfferDataSource {
  SupabaseOfferDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__offers';

  final SupabaseClient _supabaseClient;

  @override
  Stream<List<Map<String, dynamic>>> watchReceivedOffers(String userId) {
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('buyer_id', userId)
        .order('created_at', ascending: false);
  }

  @override
  Future<void> createOffer(
    String buyerId,
    String wantedListingId,
    Map<String, dynamic> fields,
  ) async {
    try {
      await _supabaseClient.rpc(
        'dzieciecylublin__create_offer',
        params: {
          'p_wanted_listing_id': wantedListingId,
          'p_title': fields['title'] ?? '',
          'p_description': fields['description'] ?? '',
          'p_price_pln': fields['price_pln'] ?? 0,
          'p_district': fields['district'] ?? '',
          'p_category': fields['category'] ?? '',
          'p_subcategory': fields['subcategory'] ?? '',
          'p_condition': fields['condition'] ?? '',
          'p_brand': fields['brand'] ?? '',
          'p_defects': fields['defects'] ?? '',
          'p_swap_for': fields['swap_for'] ?? '',
          'p_phone': fields['phone'] ?? '',
          'p_photo_urls': fields['photo_urls'] ?? <String>[],
        },
      );
    } catch (error) {
      debugPrint('❌ [OfferDataSource] createOffer error: $error');
      rethrow;
    }
  }

  @override
  Future<void> respondOffer(String userId, String offerId, String status) async {
    try {
      await _supabaseClient.rpc(
        'dzieciecylublin__respond_offer',
        params: {'p_offer_id': offerId, 'p_status': status},
      );
    } catch (error) {
      debugPrint('❌ [OfferDataSource] respondOffer error: $error');
      rethrow;
    }
  }
}

class PreviewOfferDataSource implements OfferDataSource {
  final Map<String, List<Map<String, dynamic>>> _rows = {};
  final Map<String, BehaviorSubject<List<Map<String, dynamic>>>> _subjects = {};

  @override
  Stream<List<Map<String, dynamic>>> watchReceivedOffers(String userId) {
    return _subject(userId).stream;
  }

  @override
  Future<void> createOffer(
    String buyerId,
    String wantedListingId,
    Map<String, dynamic> fields,
  ) async {
    final rows = _rowsFor(buyerId);
    rows.insert(0, {
      'id': 'offer-$buyerId-${DateTime.now().microsecondsSinceEpoch}',
      'wanted_listing_id': wantedListingId,
      'buyer_id': buyerId,
      'seller_id': 'preview-seller',
      'title': fields['title'] ?? '',
      'description': fields['description'] ?? '',
      'price_pln': fields['price_pln'] ?? 0,
      'district': fields['district'] ?? '',
      'category': fields['category'] ?? '',
      'subcategory': fields['subcategory'] ?? '',
      'condition': fields['condition'] ?? '',
      'brand': fields['brand'] ?? '',
      'defects': fields['defects'] ?? '',
      'swap_for': fields['swap_for'] ?? '',
      'phone': fields['phone'] ?? '',
      'photo_urls': fields['photo_urls'] ?? <String>[],
      'photo_count': (fields['photo_urls'] as List?)?.length ?? 0,
      'status': 'pending',
      'created_at': DateTime.now().toUtc().toIso8601String(),
      'decided_at': null,
    });
    _emit(buyerId);
  }

  @override
  Future<void> respondOffer(String userId, String offerId, String status) async {
    final rows = _rowsFor(userId);
    final row = rows.firstWhere(
      (row) =>
          row['id'] == offerId &&
          row['buyer_id'] == userId &&
          row['status'] == 'pending',
      orElse: () => throw Exception('offer_not_found'),
    );
    row['status'] = status;
    row['decided_at'] = DateTime.now().toUtc().toIso8601String();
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
