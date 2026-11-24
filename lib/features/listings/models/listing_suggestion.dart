import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_suggestion.freezed.dart';

/// AI proposal for a new listing. [category] is a top-level slug from
/// [listingCategoryOptions], [subcategory] is a flattened path from
/// [listingSubcategoryPaths] or empty when the model was not confident.
@freezed
abstract class ListingSuggestion with _$ListingSuggestion {
  const factory ListingSuggestion({
    required String category,
    @Default('') String subcategory,
    required String description,
  }) = _ListingSuggestion;
}
