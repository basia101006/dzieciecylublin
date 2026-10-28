import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to marketplace listings. Preview mode keeps the same
/// row shape in memory so the UI works before the `supabase` stage.
abstract class ListingDataSource {
  Stream<List<Map<String, dynamic>>> watchUserListings(String userId);

  Stream<List<Map<String, dynamic>>> watchNearbyListings();
}

class SupabaseListingDataSource implements ListingDataSource {
  SupabaseListingDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__listings';

  final SupabaseClient _supabaseClient;

  @override
  Stream<List<Map<String, dynamic>>> watchUserListings(String userId) {
    debugPrint('ℹ️ [ListingDataSource] watchUserListings userId=$userId');
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('seller_id', userId)
        .order('created_at')
        .map(_mapRows);
  }

  @override
  Stream<List<Map<String, dynamic>>> watchNearbyListings() {
    debugPrint('ℹ️ [ListingDataSource] watchNearbyListings');
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('status', 'active')
        .order('created_at', ascending: false)
        .map(_mapRows);
  }

  List<Map<String, dynamic>> _mapRows(List<Map<String, dynamic>> rows) {
    return rows.map(Map<String, dynamic>.from).toList(growable: false);
  }
}

class PreviewListingDataSource implements ListingDataSource {
  final _controllers =
      <String, BehaviorSubject<List<Map<String, dynamic>>>>{};

  final BehaviorSubject<List<Map<String, dynamic>>> _nearbyController =
      BehaviorSubject<List<Map<String, dynamic>>>.seeded(_initialNearbyListings());

  @override
  Stream<List<Map<String, dynamic>>> watchUserListings(String userId) {
    debugPrint('ℹ️ [PreviewListingDataSource] watchUserListings userId=$userId');
    return _controllerFor(userId).stream;
  }

  @override
  Stream<List<Map<String, dynamic>>> watchNearbyListings() {
    debugPrint('ℹ️ [PreviewListingDataSource] watchNearbyListings');
    return _nearbyController.stream;
  }

  BehaviorSubject<List<Map<String, dynamic>>> _controllerFor(String userId) {
    return _controllers.putIfAbsent(
      userId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        _initialListings(userId),
      ),
    );
  }

  List<Map<String, dynamic>> _initialListings(String userId) {
    final now = DateTime.now();

    return [
      {
        'id': '$userId-listing-1',
        'seller_id': userId,
        'title': 'Wózek dziecięcy 3w1',
        'price_pln': 350,
        'district': 'Śródmieście',
        'status': 'active',
        'category': 'strollers',
        'is_new': false,
        'distance_km': 0.4,
        'created_at': now
            .subtract(const Duration(days: 2))
            .toIso8601String(),
      },
      {
        'id': '$userId-listing-2',
        'seller_id': userId,
        'title': 'Klocki LEGO Duplo',
        'price_pln': 45,
        'district': 'LSM',
        'status': 'active',
        'category': 'toys',
        'is_new': true,
        'distance_km': 0.8,
        'created_at': now
            .subtract(const Duration(days: 5))
            .toIso8601String(),
      },
      {
        'id': '$userId-listing-3',
        'seller_id': userId,
        'title': 'Fotelik samochodowy',
        'price_pln': 120,
        'district': 'Czuby',
        'status': 'finished',
        'category': 'carSeats',
        'is_new': false,
        'distance_km': 1.7,
        'created_at': now
            .subtract(const Duration(days: 20))
            .toIso8601String(),
      },
      {
        'id': '$userId-listing-4',
        'seller_id': userId,
        'title': 'Zabawki drewniane',
        'price_pln': 60,
        'district': 'LSM',
        'status': 'reserved',
        'reserved_for_name': 'Marta',
        'category': 'toys',
        'is_new': false,
        'distance_km': 1.1,
        'created_at': now
            .subtract(const Duration(days: 1))
            .toIso8601String(),
      },
    ];
  }

  static List<Map<String, dynamic>> _initialNearbyListings() {
    final now = DateTime.now();

    return [
      {
        'id': 'nearby-1',
        'seller_id': 'preview-seller-1',
        'title': 'Wózek dziecięcy 3w1',
        'price_pln': 350,
        'district': 'Śródmieście',
        'status': 'active',
        'gender': 'unisex',
        'color': 'grey',
        'size': '',
        'category': 'strollers',
        'is_new': false,
        'distance_km': 0.4,
        'created_at': now
            .subtract(const Duration(days: 2))
            .toIso8601String(),
      },
      {
        'id': 'nearby-2',
        'seller_id': 'preview-seller-2',
        'title': 'Klocki LEGO Duplo',
        'price_pln': 45,
        'district': 'LSM',
        'status': 'active',
        'gender': 'unisex',
        'color': '',
        'size': '',
        'category': 'toys',
        'is_new': true,
        'distance_km': 0.8,
        'created_at': now
            .subtract(const Duration(days: 1))
            .toIso8601String(),
      },
      {
        'id': 'nearby-3',
        'seller_id': 'preview-seller-3',
        'title': 'Fotelik samochodowy',
        'price_pln': 120,
        'district': 'Czuby',
        'status': 'active',
        'gender': 'unisex',
        'color': 'black',
        'size': '',
        'category': 'carSeats',
        'is_new': false,
        'distance_km': 1.7,
        'created_at': now
            .subtract(const Duration(days: 4))
            .toIso8601String(),
      },
      {
        'id': 'nearby-4',
        'seller_id': 'preview-seller-4',
        'title': 'Zabawki drewniane',
        'price_pln': 60,
        'district': 'LSM',
        'status': 'active',
        'gender': 'unisex',
        'color': '',
        'size': '',
        'category': 'toys',
        'is_new': true,
        'distance_km': 1.1,
        'created_at': now
            .subtract(const Duration(hours: 3))
            .toIso8601String(),
      },
      {
        'id': 'nearby-5',
        'seller_id': 'preview-seller-5',
        'title': 'Sukienka w kwiaty',
        'price_pln': 35,
        'district': 'Bronowice',
        'status': 'active',
        'gender': 'girl',
        'color': 'pink',
        'size': '98-104',
        'category': 'clothes',
        'is_new': true,
        'distance_km': 2.2,
        'created_at': now
            .subtract(const Duration(hours: 5))
            .toIso8601String(),
      },
      {
        'id': 'nearby-6',
        'seller_id': 'preview-seller-6',
        'title': 'Kurtka puchowa',
        'price_pln': 80,
        'district': 'Czechów',
        'status': 'active',
        'gender': 'boy',
        'color': 'blue',
        'size': '110-116',
        'category': 'clothes',
        'is_new': false,
        'distance_km': 2.9,
        'created_at': now
            .subtract(const Duration(days: 7))
            .toIso8601String(),
      },
      {
        'id': 'nearby-7',
        'seller_id': 'preview-seller-7',
        'title': 'Łóżeczko drewniane',
        'price_pln': 200,
        'district': 'Ponikwoda',
        'status': 'active',
        'gender': 'unisex',
        'color': '',
        'size': '',
        'category': 'furniture',
        'is_new': false,
        'distance_km': 3.4,
        'created_at': now
            .subtract(const Duration(days: 10))
            .toIso8601String(),
      },
      {
        'id': 'nearby-8',
        'seller_id': 'preview-seller-8',
        'title': 'Książeczki dla dzieci',
        'price_pln': 20,
        'district': 'Stare Miasto',
        'status': 'active',
        'gender': 'unisex',
        'color': '',
        'size': '',
        'category': 'books',
        'is_new': true,
        'distance_km': 1.5,
        'created_at': now
            .subtract(const Duration(hours: 12))
            .toIso8601String(),
      },
      {
        'id': 'nearby-9',
        'seller_id': 'preview-seller-9',
        'title': 'Hulajnoga trójkołowa',
        'price_pln': 90,
        'district': 'Sławin',
        'status': 'active',
        'gender': 'unisex',
        'color': 'green',
        'size': '',
        'category': 'toys',
        'is_new': false,
        'distance_km': 4.1,
        'created_at': now
            .subtract(const Duration(days: 6))
            .toIso8601String(),
      },
      {
        'id': 'nearby-10',
        'seller_id': 'preview-seller-10',
        'title': 'Body niemowlęce 5 szt.',
        'price_pln': 25,
        'district': 'Rury',
        'status': 'active',
        'gender': 'unisex',
        'color': 'white',
        'size': '62-68',
        'category': 'clothes',
        'is_new': true,
        'distance_km': 0.9,
        'created_at': now
            .subtract(const Duration(hours: 2))
            .toIso8601String(),
      },
      {
        'id': 'nearby-11',
        'seller_id': 'preview-seller-11',
        'title': 'Czapeczka zimowa',
        'price_pln': 15,
        'district': 'Tatary',
        'status': 'active',
        'gender': 'boy',
        'color': 'red',
        'size': '50-56',
        'category': 'clothes',
        'is_new': false,
        'distance_km': 3.8,
        'created_at': now
            .subtract(const Duration(days: 15))
            .toIso8601String(),
      },
      {
        'id': 'nearby-12',
        'seller_id': 'preview-seller-12',
        'title': 'Mata edukacyjna',
        'price_pln': 70,
        'district': 'Wrotków',
        'status': 'active',
        'gender': 'unisex',
        'color': 'yellow',
        'size': '',
        'category': 'toys',
        'is_new': false,
        'distance_km': 4.6,
        'created_at': now
            .subtract(const Duration(days: 8))
            .toIso8601String(),
      },
    ];
  }
}
