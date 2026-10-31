import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/listing_filters.dart';
import '../../models/saved_search_model.dart';
import '../datasources/saved_search_data_source.dart';

abstract class SavedSearchRepository {
  Stream<List<SavedSearch>> watchSavedSearches(String userId);

  Future<void> saveSearch({
    required String userId,
    required String query,
    required ListingFilters filters,
  });

  Future<void> deleteSearch(String userId, String id);
}

@LazySingleton(as: SavedSearchRepository)
class SavedSearchRepositoryImpl implements SavedSearchRepository {
  SavedSearchRepositoryImpl(this._dataSource);

  final SavedSearchDataSource _dataSource;

  @override
  Stream<List<SavedSearch>> watchSavedSearches(String userId) {
    return _dataSource
        .watchSavedSearches(userId)
        .map(
          (rows) => rows
              .map((row) => _mapSavedSearch(userId, row))
              .toList(growable: false),
        );
  }

  @override
  Future<void> saveSearch({
    required String userId,
    required String query,
    required ListingFilters filters,
  }) async {
    try {
      await _dataSource.createSavedSearch(userId, {
        'id': '$userId-${DateTime.now().microsecondsSinceEpoch}',
        'query': query.trim(),
        'filters': savedSearchFiltersToJson(filters),
        'created_at': DateTime.now().toUtc().toIso8601String(),
      });
    } catch (error) {
      debugPrint('❌ [SavedSearchRepository] saveSearch error: $error');
      rethrow;
    }
  }

  @override
  Future<void> deleteSearch(String userId, String id) async {
    try {
      await _dataSource.deleteSavedSearch(userId, id);
    } catch (error) {
      debugPrint('❌ [SavedSearchRepository] deleteSearch error: $error');
      rethrow;
    }
  }

  SavedSearch _mapSavedSearch(String userId, Map<String, dynamic> raw) {
    return SavedSearch(
      id: raw['id'] as String? ?? '',
      userId: raw['user_id'] as String? ?? userId,
      query: raw['query'] as String? ?? '',
      filters: savedSearchFiltersFromJson(raw['filters']),
      createdAt:
          DateTime.tryParse(raw['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}
