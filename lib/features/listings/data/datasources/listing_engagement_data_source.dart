import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to buyer reservations and the per-user watchlist.
/// Preview mode keeps the same row shapes in memory so the UI works without a
/// backend.
abstract class ListingEngagementDataSource {
  Stream<List<Map<String, dynamic>>> watchReservations(String userId);

  Stream<List<Map<String, dynamic>>> watchWatches(String userId);

  Future<void> reserve({
    required String listingId,
    required String userId,
    required DateTime reservedUntil,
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
    debugPrint('ℹ️ [ListingEngagementDataSource] watchReservations $userId');
    unawaited(_expireReservations());
    return _supabaseClient
        .from(_reservationsTable)
        .stream(primaryKey: ['listing_id'])
        .eq('reserver_id', userId)
        .map(
          (rows) => rows.map(Map<String, dynamic>.from).toList(growable: false),
        );
  }

  @override
  Stream<List<Map<String, dynamic>>> watchWatches(String userId) {
    debugPrint('ℹ️ [ListingEngagementDataSource] watchWatches $userId');
    return _supabaseClient
        .from(_watchesTable)
        .stream(primaryKey: ['user_id', 'listing_id'])
        .eq('user_id', userId)
        .map(
          (rows) => rows.map(Map<String, dynamic>.from).toList(growable: false),
        );
  }

  @override
  Future<void> reserve({
    required String listingId,
    required String userId,
    required DateTime reservedUntil,
  }) async {
    try {
      await _supabaseClient.from(_reservationsTable).upsert({
        'listing_id': listingId,
        'reserver_id': userId,
        'reserved_until': reservedUntil.toUtc().toIso8601String(),
      });
    } catch (error) {
      debugPrint('❌ [ListingEngagementDataSource] reserve error: $error');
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
        '❌ [ListingEngagementDataSource] cancelReservation error: $error',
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
      debugPrint('❌ [ListingEngagementDataSource] setWatched error: $error');
      rethrow;
    }
  }

  Future<void> _expireReservations() async {
    try {
      await _supabaseClient.rpc('dzieciecylublin__expire_reservations');
    } catch (error) {
      // Expiry is best-effort; a stale row must not block the feed.
      debugPrint(
        '❌ [ListingEngagementDataSource] expireReservations error: $error',
      );
    }
  }
}

class PreviewListingEngagementDataSource
    implements ListingEngagementDataSource {
  final Map<String, Map<String, DateTime>> _reservations = {};
  final Map<String, Set<String>> _watches = {};
  final Map<String, BehaviorSubject<List<Map<String, dynamic>>>>
  _reservationSubjects = {};
  final Map<String, BehaviorSubject<List<Map<String, dynamic>>>>
  _watchSubjects = {};

  @override
  Stream<List<Map<String, dynamic>>> watchReservations(String userId) {
    debugPrint(
      'ℹ️ [PreviewListingEngagementDataSource] watchReservations $userId',
    );
    return _reservationSubject(userId).stream;
  }

  @override
  Stream<List<Map<String, dynamic>>> watchWatches(String userId) {
    debugPrint('ℹ️ [PreviewListingEngagementDataSource] watchWatches $userId');
    return _watchSubject(userId).stream;
  }

  @override
  Future<void> reserve({
    required String listingId,
    required String userId,
    required DateTime reservedUntil,
  }) async {
    _reservations.putIfAbsent(userId, () => {})[listingId] = reservedUntil;
    _reservationSubject(userId).add(_reservationSnapshot(userId));
  }

  @override
  Future<void> cancelReservation({
    required String listingId,
    required String userId,
  }) async {
    _reservations[userId]?.remove(listingId);
    _reservationSubject(userId).add(_reservationSnapshot(userId));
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

  BehaviorSubject<List<Map<String, dynamic>>> _reservationSubject(
    String userId,
  ) {
    return _reservationSubjects.putIfAbsent(
      userId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        _reservationSnapshot(userId),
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

  List<Map<String, dynamic>> _reservationSnapshot(String userId) {
    final rows = _reservations[userId];
    if (rows == null) return const [];
    return rows.entries
        .map<Map<String, dynamic>>(
          (entry) => {
            'listing_id': entry.key,
            'reserved_until': entry.value.toUtc().toIso8601String(),
          },
        )
        .toList(growable: false);
  }

  List<Map<String, dynamic>> _watchSnapshot(String userId) {
    return _watches[userId]
            ?.map<Map<String, dynamic>>((id) => {'listing_id': id})
            .toList(growable: false) ??
        const [];
  }
}
