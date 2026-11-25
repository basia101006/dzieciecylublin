import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to the current user's watched searches. Preview mode
/// keeps the same row shape in memory so the feature works before Supabase.
abstract class SavedSearchDataSource {
  Stream<List<Map<String, dynamic>>> watchSavedSearches(String userId);

  Future<void> createSavedSearch(String userId, Map<String, dynamic> fields);

  Future<void> deleteSavedSearch(String userId, String id);
}

class SupabaseSavedSearchDataSource implements SavedSearchDataSource {
  SupabaseSavedSearchDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__saved_searches';

  final SupabaseClient _supabaseClient;

  @override
  Stream<List<Map<String, dynamic>>> watchSavedSearches(String userId) {
    debugPrint('ℹ️ [SavedSearchDataSource] watchSavedSearches userId=$userId');
    return _supabaseClient
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .map(
          (rows) => rows
              .map(Map<String, dynamic>.from)
              .toList(growable: false),
        );
  }

  @override
  Future<void> createSavedSearch(
    String userId,
    Map<String, dynamic> fields,
  ) async {
    try {
      await _supabaseClient.from(_table).insert({
        'user_id': userId,
        ...fields,
      });
    } catch (error) {
      debugPrint('❌ [SavedSearchDataSource] createSavedSearch error: $error');
      rethrow;
    }
  }

  @override
  Future<void> deleteSavedSearch(String userId, String id) async {
    try {
      await _supabaseClient
          .from(_table)
          .delete()
          .eq('user_id', userId)
          .eq('id', id);
    } catch (error) {
      debugPrint('❌ [SavedSearchDataSource] deleteSavedSearch error: $error');
      rethrow;
    }
  }
}

class PreviewSavedSearchDataSource implements SavedSearchDataSource {
  final _controllers =
      <String, BehaviorSubject<List<Map<String, dynamic>>>>{};

  @override
  Stream<List<Map<String, dynamic>>> watchSavedSearches(String userId) {
    debugPrint(
      'ℹ️ [PreviewSavedSearchDataSource] watchSavedSearches userId=$userId',
    );
    return _controllerFor(userId).stream;
  }

  @override
  Future<void> createSavedSearch(
    String userId,
    Map<String, dynamic> fields,
  ) async {
    final controller = _controllerFor(userId);
    final row = Map<String, dynamic>.from(fields)
      ..['id'] = 'saved-search-${DateTime.now().microsecondsSinceEpoch}'
      ..putIfAbsent(
        'created_at',
        () => DateTime.now().toUtc().toIso8601String(),
      );
    controller.add([...controller.value, row]);
  }

  @override
  Future<void> deleteSavedSearch(String userId, String id) async {
    final controller = _controllerFor(userId);
    controller.add(
      controller.value
          .where((row) => row['id'] != id)
          .map(Map<String, dynamic>.from)
          .toList(growable: false),
    );
  }

  BehaviorSubject<List<Map<String, dynamic>>> _controllerFor(String userId) {
    return _controllers.putIfAbsent(
      userId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        _initialSavedSearches(userId),
      ),
    );
  }

  List<Map<String, dynamic>> _initialSavedSearches(String userId) {
    return [
      {
        'id': '$userId-saved-search-1',
        'user_id': userId,
        'query': '',
        'filters': {
          'genders': <String>[],
          'colors': <String>[],
          'sizes': <String>[],
          'categories': <String>['clothes'],
          'districts': <String>[],
          'price_from': null,
          'price_to': null,
          'only_new': false,
        },
        'created_at': DateTime.now()
            .subtract(const Duration(days: 1))
            .toIso8601String(),
      },
    ];
  }
}
