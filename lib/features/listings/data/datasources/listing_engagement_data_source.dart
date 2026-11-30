import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to buyer reservations, seller requests and the
/// per-user watchlist. Preview mode keeps the same row shapes in memory so the
/// UI works without a backend.
abstract class ListingEngagementDataSource {
  Stream<List<Map<String, dynamic>>> watchReservations(String userId);

  Stream<List<Map<String, dynamic>>> watchReservationsForSeller(String sellerId);

  Stream<List<Map<String, dynamic>>> watchWatches(String userId);

  Future<void> requestReservation({
    required String listingId,
    required String userId,
  });

  Future<void> respondReservation({
    required String reservationId,
    required String status,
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

class SupabaseListingEngagementDataSource
    implements ListingEngagementDataSource {
  SupabaseListingEngagementDataSource(this._supabaseClient);

  static const _reservationsTable = 'dzieciecylublin__listing_reservations';
  static const _watchesTable = 'dzieciecylublin__listing_watches';

  final SupabaseClient _supabaseClient;

  @override
  Stream<List<Map<String, dynamic>>> watchReservations(String userId) {
    debugPrint('[ListingEngagementDataSource] watchReservations $userId');
    unawaited(_expireReservations());
    return _supabaseClient
        .from(_reservationsTable)
        .stream(primaryKey: ['id'])
        .eq('reserver_id', userId)
        .map(
          (rows) => rows.map(Map<String, dynamic>.from).toList(growable: false),
        );
  }

  @override
  Stream<List<Map<String, dynamic>>> watchReservationsForSeller(
    String sellerId,
  ) {
    debugPrint(
      '[ListingEngagementDataSource] watchReservationsForSeller $sellerId',
    );
    unawaited(_expireReservations());
    return _supabaseClient
        .from(_reservationsTable)
        .stream(primaryKey: ['id'])
        .eq('seller_id', sellerId)
        .map(
          (rows) => rows.map(Map<String, dynamic>.from).toList(growable: false),
        );
  }

  @override
  Stream<List<Map<String, dynamic>>> watchWatches(String userId) {
    debugPrint('[ListingEngagementDataSource] watchWatches $userId');
    return _supabaseClient
        .from(_watchesTable)
        .stream(primaryKey: ['user_id', 'listing_id'])
        .eq('user_id', userId)
        .map(
          (rows) => rows.map(Map<String, dynamic>.from).toList(growable: false),
        );
  }

  @override
  Future<void> requestReservation({
    required String listingId,
    required String userId,
  }) async {
    try {
      await _supabaseClient.rpc(
        'dzieciecylublin__request_reservation',
        params: {'p_listing_id': listingId},
      );
    } catch (error) {
      debugPrint(
        '[ListingEngagementDataSource] requestReservation error: $error',
      );
      rethrow;
    }
  }

  @override
  Future<void> respondReservation({
    required String reservationId,
    required String status,
  }) async {
    try {
      await _supabaseClient.rpc(
        'dzieciecylublin__respond_reservation',
        params: {'p_reservation_id': reservationId, 'p_status': status},
      );
    } catch (error) {
      debugPrint(
        '[ListingEngagementDataSource] respondReservation error: $error',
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
      await _supabaseClient
          .from(_reservationsTable)
          .delete()
          .eq('listing_id', listingId)
          .eq('reserver_id', userId);
    } catch (error) {
      debugPrint(
        '[ListingEngagementDataSource] cancelReservation error: $error',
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
      if (watched) {
        await _supabaseClient.from(_watchesTable).upsert({
          'user_id': userId,
          'listing_id': listingId,
        });
      } else {
        await _supabaseClient
            .from(_watchesTable)
            .delete()
            .eq('user_id', userId)
            .eq('listing_id', listingId);
      }
    } catch (error) {
      debugPrint('[ListingEngagementDataSource] setWatched error: $error');
      rethrow;
    }
  }

  Future<void> _expireReservations() async {
    try {
      await _supabaseClient.rpc('dzieciecylublin__expire_reservations');
    } catch (error) {
      // Expiry is best-effort; a stale row must not block the feed.
      debugPrint(
        '[ListingEngagementDataSource] expireReservations error: $error',
      );
    }
  }
}

class PreviewListingEngagementDataSource
    implements ListingEngagementDataSource {
  final Map<String, Map<String, dynamic>> _reservations = {};
  final Map<String, Set<String>> _watches = {};
  final Map<String, BehaviorSubject<List<Map<String, dynamic>>>>
  _buyerSubjects = {};
  final Map<String, BehaviorSubject<List<Map<String, dynamic>>>>
  _sellerSubjects = {};
  final Map<String, BehaviorSubject<List<Map<String, dynamic>>>>
  _watchSubjects = {};
  int _sequence = 0;

  @override
  Stream<List<Map<String, dynamic>>> watchReservations(String userId) {
    debugPrint('[PreviewListingEngagementDataSource] watchReservations $userId');
    return _buyerSubject(userId).stream;
  }

  @override
  Stream<List<Map<String, dynamic>>> watchReservationsForSeller(
    String sellerId,
  ) {
    debugPrint(
      '[PreviewListingEngagementDataSource] watchReservationsForSeller '
      '$sellerId',
    );
    _seedSellerRequest(sellerId);
    return _sellerSubject(sellerId).stream;
  }

  @override
  Stream<List<Map<String, dynamic>>> watchWatches(String userId) {
    debugPrint('[PreviewListingEngagementDataSource] watchWatches $userId');
    return _watchSubject(userId).stream;
  }

  @override
  Future<void> requestReservation({
    required String listingId,
    required String userId,
  }) async {
    final id = 'preview-reservation-${++_sequence}';
    _reservations[id] = {
      'id': id,
      'listing_id': listingId,
      'reserver_id': userId,
      'seller_id': '',
      'reserver_name': 'Ja',
      'listing_title': '',
      'price_pln': 0,
      'district': '',
      'category': '',
      'photo_url': '',
      'status': 'pending',
      'reserved_until': null,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    };
    _emitAll();
  }

  @override
  Future<void> respondReservation({
    required String reservationId,
    required String status,
  }) async {
    final reservation = _reservations[reservationId];
    if (reservation == null || reservation['status'] != 'pending') {
      return;
    }

    reservation['status'] = status;
    reservation['reserved_until'] = status == 'accepted'
        ? DateTime.now().add(const Duration(hours: 8)).toUtc().toIso8601String()
        : null;

    if (status == 'accepted') {
      for (final other in _reservations.values) {
        if (other['id'] != reservationId &&
            other['listing_id'] == reservation['listing_id'] &&
            other['status'] == 'pending') {
          other['status'] = 'rejected';
          other['reserved_until'] = null;
        }
      }
    }

    _emitAll();
  }

  @override
  Future<void> cancelReservation({
    required String listingId,
    required String userId,
  }) async {
    _reservations.removeWhere(
      (_, row) =>
          row['listing_id'] == listingId &&
          row['reserver_id'] == userId &&
          row['status'] != 'rejected',
    );
    _emitAll();
  }

  @override
  Future<void> setWatched({
    required String listingId,
    required String userId,
    required bool watched,
  }) async {
    final ids = _watches.putIfAbsent(userId, () => <String>{});
    if (watched) {
      ids.add(listingId);
    } else {
      ids.remove(listingId);
    }
    _watchSubject(userId).add(_watchSnapshot(userId));
  }

  BehaviorSubject<List<Map<String, dynamic>>> _buyerSubject(String userId) {
    return _buyerSubjects.putIfAbsent(
      userId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        _buyerSnapshot(userId),
      ),
    );
  }

  BehaviorSubject<List<Map<String, dynamic>>> _sellerSubject(String sellerId) {
    return _sellerSubjects.putIfAbsent(
      sellerId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        _sellerSnapshot(sellerId),
      ),
    );
  }

  BehaviorSubject<List<Map<String, dynamic>>> _watchSubject(String userId) {
    return _watchSubjects.putIfAbsent(
      userId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        _watchSnapshot(userId),
      ),
    );
  }

  void _emitAll() {
    for (final entry in _buyerSubjects.entries) {
      entry.value.add(_buyerSnapshot(entry.key));
    }
    for (final entry in _sellerSubjects.entries) {
      entry.value.add(_sellerSnapshot(entry.key));
    }
  }

  List<Map<String, dynamic>> _buyerSnapshot(String userId) {
    final now = DateTime.now();
    return _reservations.values
        .where(
          (row) =>
              row['reserver_id'] == userId &&
              _isVisible(row, now),
        )
        .map(Map<String, dynamic>.from)
        .toList(growable: false);
  }

  List<Map<String, dynamic>> _sellerSnapshot(String sellerId) {
    final now = DateTime.now();
    return _reservations.values
        .where(
          (row) =>
              row['seller_id'] == sellerId &&
              _isVisible(row, now),
        )
        .map(Map<String, dynamic>.from)
        .toList(growable: false);
  }

  bool _isVisible(Map<String, dynamic> row, DateTime now) {
    final status = row['status'];
    if (status == 'rejected') return false;
    if (status == 'pending') return true;

    final reservedUntil = DateTime.tryParse(
      row['reserved_until'] as String? ?? '',
    );
    return reservedUntil != null && reservedUntil.isAfter(now);
  }

  void _seedSellerRequest(String sellerId) {
    final alreadySeeded = _reservations.values.any(
      (row) => row['seller_id'] == sellerId,
    );
    if (alreadySeeded) return;

    final id = 'preview-reservation-${++_sequence}';
    _reservations[id] = {
      'id': id,
      'listing_id': 'preview-listing-reservation',
      'reserver_id': 'preview-buyer',
      'seller_id': sellerId,
      'reserver_name': 'Marta',
      'listing_title': 'Rower dziecięcy 16 cali',
      'price_pln': 120,
      'district': 'LSM',
      'category': 'bikes',
      'photo_url': '',
      'status': 'pending',
      'reserved_until': null,
      'created_at': DateTime.now().toUtc().toIso8601String(),
    };
  }

  List<Map<String, dynamic>> _watchSnapshot(String userId) {
    return _watches[userId]
            ?.map<Map<String, dynamic>>((id) => {'listing_id': id})
            .toList(growable: false) ??
        const [];
  }
}
