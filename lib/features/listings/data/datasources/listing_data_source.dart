import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to marketplace listings. Preview mode keeps the same
/// row shape in memory so the UI works before the `supabase` stage.
abstract class ListingDataSource {
  Stream<List<Map<String, dynamic>>> watchUserListings(String userId);

  Stream<List<Map<String, dynamic>>> watchNearbyListings();

  Future<Map<String, dynamic>> fetchListing(String listingId);

  Future<Map<String, dynamic>> createListing(
    String sellerId,
    Map<String, dynamic> fields,
  );

  Future<Map<String, dynamic>> updateListing(
    String listingId,
    Map<String, dynamic> fields,
  );

  Future<void> endListing(String listingId);

  Future<void> deleteListing(String listingId);

  Future<void> refreshListing(String listingId);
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

  @override
  Future<Map<String, dynamic>> fetchListing(String listingId) async {
    try {
      final row = await _supabaseClient
          .from(_table)
          .select()
          .eq('id', listingId)
          .single();
      return Map<String, dynamic>.from(row);
    } catch (error) {
      debugPrint('❌ [ListingDataSource] fetchListing error: $error');
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> createListing(
    String sellerId,
    Map<String, dynamic> fields,
  ) async {
    try {
      final row = await _supabaseClient
          .from(_table)
          .insert({
            'seller_id': sellerId,
            'status': 'active',
            'is_new': true,
            'views': 0,
            'watched_count': 0,
            'created_at': DateTime.now().toUtc().toIso8601String(),
            ...fields,
          })
          .select()
          .single();
      return Map<String, dynamic>.from(row);
    } catch (error) {
      debugPrint('❌ [ListingDataSource] createListing error: $error');
      rethrow;
    }
  }

  @override
  Future<Map<String, dynamic>> updateListing(
    String listingId,
    Map<String, dynamic> fields,
  ) async {
    try {
      final row = await _supabaseClient
          .from(_table)
          .update(fields)
          .eq('id', listingId)
          .select()
          .single();
      return Map<String, dynamic>.from(row);
    } catch (error) {
      debugPrint('❌ [ListingDataSource] updateListing error: $error');
      rethrow;
    }
  }

  @override
  Future<void> endListing(String listingId) async {
    try {
      await _supabaseClient
          .from(_table)
          .update({'status': 'finished'})
          .eq('id', listingId);
    } catch (error) {
      debugPrint('❌ [ListingDataSource] endListing error: $error');
      rethrow;
    }
  }

  @override
  Future<void> deleteListing(String listingId) async {
    try {
      await _supabaseClient.from(_table).delete().eq('id', listingId);
    } catch (error) {
      debugPrint('❌ [ListingDataSource] deleteListing error: $error');
      rethrow;
    }
  }

  @override
  Future<void> refreshListing(String listingId) async {
    try {
      await _supabaseClient
          .from(_table)
          .update({
            'created_at': DateTime.now().toUtc().toIso8601String(),
            'is_new': true,
          })
          .eq('id', listingId);
    } catch (error) {
      debugPrint('❌ [ListingDataSource] refreshListing error: $error');
      rethrow;
    }
  }

  List<Map<String, dynamic>> _mapRows(List<Map<String, dynamic>> rows) {
    return rows.map(Map<String, dynamic>.from).toList(growable: false);
  }
}

class PreviewListingDataSource implements ListingDataSource {
  PreviewListingDataSource() {
    _rows.addAll(
      _initialNearbyListings().map(
        (row) => <String, dynamic>{'phone': '512 345 678', ...row},
      ),
    );
    _rowsSubject = BehaviorSubject<List<Map<String, dynamic>>>.seeded(
      _snapshot(),
    );
  }

  final List<Map<String, dynamic>> _rows = [];
  final Set<String> _seededUsers = {};
  late final BehaviorSubject<List<Map<String, dynamic>>> _rowsSubject;

  @override
  Stream<List<Map<String, dynamic>>> watchUserListings(String userId) {
    debugPrint(
      'ℹ️ [PreviewListingDataSource] watchUserListings userId=$userId',
    );
    _seedUser(userId);
    return _rowsSubject.stream.map(
      (rows) => rows
          .where((row) => row['seller_id'] == userId)
          .toList(growable: false),
    );
  }

  @override
  Stream<List<Map<String, dynamic>>> watchNearbyListings() {
    debugPrint('ℹ️ [PreviewListingDataSource] watchNearbyListings');
    return _rowsSubject.stream.map((rows) {
      final active = rows
          .where((row) => row['status'] == 'active')
          .toList(growable: false);
      return [...active]..sort(
        (a, b) =>
            (b['created_at'] as String).compareTo(a['created_at'] as String),
      );
    });
  }

  @override
  Future<Map<String, dynamic>> fetchListing(String listingId) async {
    final index = _indexOf(listingId);
    return Map<String, dynamic>.from(_rows[index]);
  }

  @override
  Future<Map<String, dynamic>> createListing(
    String sellerId,
    Map<String, dynamic> fields,
  ) async {
    final now = DateTime.now();
    final row = <String, dynamic>{
      'id': 'preview-${now.microsecondsSinceEpoch}',
      'seller_id': sellerId,
      'status': 'active',
      'is_new': true,
      'views': 0,
      'watched_count': 0,
      'distance_km': 0.2,
      'created_at': now.toIso8601String(),
      ...fields,
    };
    _rows.add(row);
    _emit();
    return Map<String, dynamic>.from(row);
  }

  @override
  Future<Map<String, dynamic>> updateListing(
    String listingId,
    Map<String, dynamic> fields,
  ) async {
    final index = _indexOf(listingId);
    _rows[index] = {..._rows[index], ...fields};
    _emit();
    return Map<String, dynamic>.from(_rows[index]);
  }

  @override
  Future<void> endListing(String listingId) async {
    final index = _indexOf(listingId);
    _rows[index] = {..._rows[index], 'status': 'finished'};
    _emit();
  }

  @override
  Future<void> deleteListing(String listingId) async {
    final index = _indexOf(listingId);
    _rows.removeAt(index);
    _emit();
  }

  @override
  Future<void> refreshListing(String listingId) async {
    final index = _indexOf(listingId);
    _rows[index] = {
      ..._rows[index],
      'created_at': DateTime.now().toIso8601String(),
      'is_new': true,
    };
    _emit();
  }

  int _indexOf(String listingId) {
    final index = _rows.indexWhere((row) => row['id'] == listingId);
    if (index == -1) {
      throw StateError('Listing $listingId not found');
    }
    return index;
  }

  void _emit() {
    _rowsSubject.add(_snapshot());
  }

  List<Map<String, dynamic>> _snapshot() {
    return List.unmodifiable(_rows.map(Map<String, dynamic>.from));
  }

  void _seedUser(String userId) {
    if (!_seededUsers.add(userId)) return;
    _rows.addAll(_initialListings(userId));
    _emit();
    _schedulePreviewActivity(userId);
  }

  /// Preview mode is static, so simulate a new watcher and a new reservation
  /// shortly after sign-in to exercise the notification flow end to end.
  void _schedulePreviewActivity(String userId) {
    Timer(const Duration(seconds: 10), () {
      final watchedIndex = _rows.indexWhere(
        (row) => row['id'] == '$userId-listing-2',
      );
      if (watchedIndex != -1) {
        final watchedCount =
            (_rows[watchedIndex]['watched_count'] as int?) ?? 0;
        _rows[watchedIndex] = {
          ..._rows[watchedIndex],
          'watched_count': watchedCount + 1,
        };
      }

      final reservedIndex = _rows.indexWhere(
        (row) => row['id'] == '$userId-listing-1',
      );
      if (reservedIndex != -1) {
        _rows[reservedIndex] = {
          ..._rows[reservedIndex],
          'status': 'reserved',
          'reserved_for_name': 'Marta',
        };
      }

      _emit();
    });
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
        'condition': 'good',
        'brand': 'Kinderkraft',
        'description': 'Wózek w dobrym stanie, gotowy do dalszej jazdy.',
        'phone': '512 345 678',
        'is_new': false,
        'distance_km': 0.4,
        'views': 128,
        'watched_count': 14,
        'photo_count': 4,
        'created_at': now.subtract(const Duration(days: 2)).toIso8601String(),
      },
      {
        'id': '$userId-listing-2',
        'seller_id': userId,
        'title': 'Klocki LEGO Duplo',
        'price_pln': 45,
        'district': 'Rury',
        'status': 'active',
        'category': 'toys',
        'condition': 'likeNew',
        'brand': 'LEGO',
        'description': 'Komplet klocków LEGO Duplo, brakujące elementy: brak.',
        'phone': '512 345 678',
        'is_new': true,
        'distance_km': 0.8,
        'views': 54,
        'watched_count': 6,
        'photo_count': 3,
        'created_at': now.subtract(const Duration(days: 5)).toIso8601String(),
      },
      {
        'id': '$userId-listing-3',
        'seller_id': userId,
        'title': 'Fotelik samochodowy',
        'price_pln': 120,
        'district': 'Czuby Południowe',
        'status': 'finished',
        'category': 'carSeats',
        'condition': 'good',
        'brand': 'Cybex',
        'description': 'Fotelik sprzedany, dziękuję za zainteresowanie.',
        'phone': '512 345 678',
        'is_new': false,
        'distance_km': 1.7,
        'views': 210,
        'watched_count': 3,
        'photo_count': 2,
        'created_at': now.subtract(const Duration(days: 20)).toIso8601String(),
      },
      {
        'id': '$userId-listing-4',
        'seller_id': userId,
        'title': 'Zabawki drewniane',
        'price_pln': 60,
        'district': 'Rury',
        'status': 'reserved',
        'reserved_for_name': 'Marta',
        'category': 'toys',
        'condition': 'veryGood',
        'brand': 'other',
        'description': 'Zestaw zabawek drewnianych, zarezerwowany dla Marty.',
        'phone': '512 345 678',
        'is_new': false,
        'distance_km': 1.1,
        'views': 76,
        'watched_count': 9,
        'photo_count': 5,
        'created_at': now.subtract(const Duration(days: 1)).toIso8601String(),
      },
      {
        'id': '$userId-listing-5',
        'seller_id': userId,
        'title': 'Rower dziecięcy 16 cali',
        'price_pln': 150,
        'district': 'Bronowice',
        'status': 'active',
        'category': 'bikes',
        'condition': 'used',
        'brand': 'other',
        'description': 'Rower dziecięcy z bocznymi kółkami, stan dobry.',
        'phone': '512 345 678',
        'is_new': false,
        'distance_km': 2.0,
        'views': 12,
        'watched_count': 1,
        'photo_count': 2,
        'created_at': now.subtract(const Duration(days: 16)).toIso8601String(),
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
        'created_at': now.subtract(const Duration(days: 2)).toIso8601String(),
      },
      {
        'id': 'nearby-2',
        'seller_id': 'preview-seller-2',
        'title': 'Klocki LEGO Duplo',
        'price_pln': 45,
        'district': 'Rury',
        'status': 'active',
        'gender': 'unisex',
        'color': '',
        'size': '',
        'category': 'toys',
        'is_new': true,
        'distance_km': 0.8,
        'created_at': now.subtract(const Duration(days: 1)).toIso8601String(),
      },
      {
        'id': 'nearby-3',
        'seller_id': 'preview-seller-3',
        'title': 'Fotelik samochodowy',
        'price_pln': 120,
        'district': 'Czuby Południowe',
        'status': 'active',
        'gender': 'unisex',
        'color': 'black',
        'size': '',
        'category': 'carSeats',
        'is_new': false,
        'distance_km': 1.7,
        'created_at': now.subtract(const Duration(days: 4)).toIso8601String(),
      },
      {
        'id': 'nearby-4',
        'seller_id': 'preview-seller-4',
        'title': 'Zabawki drewniane',
        'price_pln': 60,
        'district': 'Rury',
        'status': 'active',
        'gender': 'unisex',
        'color': '',
        'size': '',
        'category': 'toys',
        'is_new': true,
        'distance_km': 1.1,
        'created_at': now.subtract(const Duration(hours: 3)).toIso8601String(),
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
        'size': '98',
        'category': 'girlsClothes',
        'is_new': true,
        'distance_km': 2.2,
        'created_at': now.subtract(const Duration(hours: 5)).toIso8601String(),
      },
      {
        'id': 'nearby-6',
        'seller_id': 'preview-seller-6',
        'title': 'Kurtka puchowa',
        'price_pln': 80,
        'district': 'Czechów Północny',
        'status': 'active',
        'gender': 'boy',
        'color': 'blue',
        'size': '110',
        'category': 'boysClothes',
        'is_new': false,
        'distance_km': 2.9,
        'created_at': now.subtract(const Duration(days: 7)).toIso8601String(),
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
        'created_at': now.subtract(const Duration(days: 10)).toIso8601String(),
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
        'category': 'schoolSupplies',
        'is_new': true,
        'distance_km': 1.5,
        'created_at': now.subtract(const Duration(hours: 12)).toIso8601String(),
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
        'category': 'bikes',
        'is_new': false,
        'distance_km': 4.1,
        'created_at': now.subtract(const Duration(days: 6)).toIso8601String(),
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
        'size': '62',
        'category': 'babyAccessories',
        'is_new': true,
        'distance_km': 0.9,
        'created_at': now.subtract(const Duration(hours: 2)).toIso8601String(),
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
        'size': '50',
        'category': 'boysClothes',
        'is_new': false,
        'distance_km': 3.8,
        'created_at': now.subtract(const Duration(days: 15)).toIso8601String(),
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
        'created_at': now.subtract(const Duration(days: 8)).toIso8601String(),
      },
      {
        'id': 'nearby-13',
        'seller_id': 'preview-seller-13',
        'title': 'Śpioszki dla niemowlaka',
        'price_pln': 0,
        'district': 'Rury',
        'status': 'active',
        'gender': 'unisex',
        'color': 'white',
        'size': '68',
        'category': 'babyAccessories',
        'is_new': false,
        'distance_km': 0.7,
        'created_at': now.subtract(const Duration(hours: 4)).toIso8601String(),
      },
      {
        'id': 'nearby-14',
        'seller_id': 'preview-seller-14',
        'title': 'Książki dla przedszkolaka',
        'price_pln': 0,
        'district': 'Czuby Południowe',
        'status': 'active',
        'gender': 'unisex',
        'color': '',
        'size': '',
        'category': 'schoolSupplies',
        'is_new': false,
        'distance_km': 1.9,
        'created_at': now.subtract(const Duration(days: 1)).toIso8601String(),
      },
      {
        'id': 'nearby-15',
        'seller_id': 'preview-seller-15',
        'title': 'Krzesełko do karmienia',
        'price_pln': 0,
        'district': 'Bronowice',
        'status': 'active',
        'gender': 'unisex',
        'color': 'grey',
        'size': '',
        'category': 'furniture',
        'is_new': false,
        'distance_km': 2.6,
        'created_at': now.subtract(const Duration(days: 3)).toIso8601String(),
      },
      {
        'id': 'wanted-1',
        'seller_id': 'preview-seller-16',
        'title': 'Kupię wózek spacerowy',
        'price_pln': 0,
        'district': 'Śródmieście',
        'status': 'active',
        'gender': 'unisex',
        'color': '',
        'size': '',
        'category': 'strollers',
        'is_new': false,
        'is_wanted': true,
        'distance_km': 0.5,
        'created_at': now.subtract(const Duration(hours: 6)).toIso8601String(),
      },
      {
        'id': 'wanted-2',
        'seller_id': 'preview-seller-17',
        'title': 'Kupię fotelik 9-36 kg',
        'price_pln': 0,
        'district': 'Rury',
        'status': 'active',
        'gender': 'unisex',
        'color': '',
        'size': '',
        'category': 'carSeats',
        'is_new': false,
        'is_wanted': true,
        'distance_km': 1.3,
        'created_at': now.subtract(const Duration(days: 1)).toIso8601String(),
      },
      {
        'id': 'wanted-3',
        'seller_id': 'preview-seller-18',
        'title': 'Kupię ubranka chłopięce 92',
        'price_pln': 0,
        'district': 'Czuby Południowe',
        'status': 'active',
        'gender': 'boy',
        'color': '',
        'size': '92',
        'category': 'boysClothes',
        'is_new': false,
        'is_wanted': true,
        'distance_km': 2.4,
        'created_at': now.subtract(const Duration(days: 2)).toIso8601String(),
      },
    ];
  }
}
