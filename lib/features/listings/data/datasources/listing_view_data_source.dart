import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to the per-user listing view history. Preview mode
/// keeps the same row shape in memory so the UI works without a backend.
abstract class ListingViewDataSource {
  Stream<List<Map<String, dynamic>>> watchViews(String userId);

  Future<void> markViewed(String userId, String listingId);
}

class SupabaseListingViewDataSource implements ListingViewDataSource {
  SupabaseListingViewDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__listing_views';

  final SupabaseClient _supabaseClient;

  @override
  Stream<List<Map<String, dynamic>>> watchViews(String userId) {
    debugPrint('ℹ️ [ListingViewDataSource] watchViews userId=$userId');
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['user_id', 'listing_id'])
        .eq('user_id', userId)
        .map(
          (rows) => rows.map(Map<String, dynamic>.from).toList(growable: false),
        );
  }

  @override
  Future<void> markViewed(String userId, String listingId) async {
    try {
      await _supabaseClient.from(_table).upsert({
        'user_id': userId,
        'listing_id': listingId,
        'viewed_at': DateTime.now().toUtc().toIso8601String(),
      });
    } catch (error) {
      debugPrint('❌ [ListingViewDataSource] markViewed error: $error');
      rethrow;
    }
  }
}

class PreviewListingViewDataSource implements ListingViewDataSource {
  final Map<String, Set<String>> _viewed = {};
  final Map<String, BehaviorSubject<List<Map<String, dynamic>>>> _subjects = {};

  @override
  Stream<List<Map<String, dynamic>>> watchViews(String userId) {
    debugPrint('ℹ️ [PreviewListingViewDataSource] watchViews userId=$userId');
    return _subject(userId).stream;
  }

  @override
  Future<void> markViewed(String userId, String listingId) async {
    _viewed.putIfAbsent(userId, () => <String>{}).add(listingId);
    _subject(userId).add(_snapshot(userId));
  }

  BehaviorSubject<List<Map<String, dynamic>>> _subject(String userId) {
    return _subjects.putIfAbsent(
      userId,
      () =>
          BehaviorSubject<List<Map<String, dynamic>>>.seeded(_snapshot(userId)),
    );
  }

  List<Map<String, dynamic>> _snapshot(String userId) {
    return _viewed[userId]
            ?.map<Map<String, dynamic>>((id) => {'listing_id': id})
            .toList(growable: false) ??
        const [];
  }
}
