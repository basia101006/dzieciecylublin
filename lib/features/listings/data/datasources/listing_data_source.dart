import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to the current user's listings. Preview mode keeps the
/// same row shape in memory so the UI works before the `supabase` stage.
abstract class ListingDataSource {
  Stream<List<Map<String, dynamic>>> watchUserListings(String userId);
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
        .map(
          (rows) => rows
              .map(Map<String, dynamic>.from)
              .toList(growable: false),
        );
  }
}

class PreviewListingDataSource implements ListingDataSource {
  final _controllers =
      <String, BehaviorSubject<List<Map<String, dynamic>>>>{};

  @override
  Stream<List<Map<String, dynamic>>> watchUserListings(String userId) {
    debugPrint('ℹ️ [PreviewListingDataSource] watchUserListings userId=$userId');
    return _controllerFor(userId).stream;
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
        'created_at': now
            .subtract(const Duration(days: 1))
            .toIso8601String(),
      },
    ];
  }
}
