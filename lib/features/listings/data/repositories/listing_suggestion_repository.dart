import 'package:injectable/injectable.dart';

import '../../models/listing_categories.dart';
import '../../models/listing_mode.dart';
import '../../models/listing_suggestion.dart';
import '../datasources/listing_suggestion_data_source.dart';

abstract class ListingSuggestionRepository {
  Future<ListingSuggestion> suggest({
    required String title,
    required ListingMode mode,
  });
}

@LazySingleton(as: ListingSuggestionRepository)
class ListingSuggestionRepositoryImpl implements ListingSuggestionRepository {
  ListingSuggestionRepositoryImpl(this._dataSource);

  final ListingSuggestionDataSource _dataSource;

  @override
  Future<ListingSuggestion> suggest({
    required String title,
    required ListingMode mode,
  }) async {
    final raw = await _dataSource.suggest(title: title, mode: mode.name);

    // The model may drift from the taxonomy; fall back to "other" instead of
    // breaking the form, and drop a subcategory that does not belong to the
    // resolved category.
    final rawCategory = (raw['category'] as String?)?.trim() ?? '';
    final category = listingCategoryOptions.contains(rawCategory)
        ? rawCategory
        : 'other';
    final rawSubcategory = (raw['subcategory'] as String?)?.trim() ?? '';
    final subcategory = listingSubcategoryPaths(category).contains(
      rawSubcategory,
    )
        ? rawSubcategory
        : '';
    final description = (raw['description'] as String?)?.trim() ?? '';
    if (description.isEmpty) {
      throw StateError('invalid_suggestion_response');
    }

    return ListingSuggestion(
      category: category,
      subcategory: subcategory,
      description: description,
    );
  }
}
