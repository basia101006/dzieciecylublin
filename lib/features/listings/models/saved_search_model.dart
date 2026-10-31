import 'package:freezed_annotation/freezed_annotation.dart';

import 'listing_filters.dart';

part 'saved_search_model.freezed.dart';

/// A search the user chose to observe. New listings created after
/// [createdAt] that satisfy [query] and [filters] trigger a notification.
@freezed
abstract class SavedSearch with _$SavedSearch {
  const factory SavedSearch({
    required String id,
    required String userId,
    @Default('') String query,
    @Default(ListingFilters()) ListingFilters filters,
    required DateTime createdAt,
  }) = _SavedSearch;
}

/// Serializes filters for transport. Kept next to the model so both the
/// repository and tests share the exact same row shape.
Map<String, dynamic> savedSearchFiltersToJson(ListingFilters filters) {
  return {
    'genders': filters.genders.toList(),
    'colors': filters.colors.toList(),
    'sizes': filters.sizes.toList(),
    'categories': filters.categories.toList(),
    'districts': filters.districts.toList(),
    'price_from': filters.priceFrom,
    'price_to': filters.priceTo,
    'only_new': filters.onlyNew,
  };
}

ListingFilters savedSearchFiltersFromJson(Object? raw) {
  if (raw is! Map) return const ListingFilters();

  Set<String> readSet(Object? value) {
    if (value is! Iterable) return <String>{};
    return value.whereType<String>().toSet();
  }

  return ListingFilters(
    genders: readSet(raw['genders']),
    colors: readSet(raw['colors']),
    sizes: readSet(raw['sizes']),
    categories: readSet(raw['categories']),
    districts: readSet(raw['districts']),
    priceFrom: (raw['price_from'] as num?)?.toInt(),
    priceTo: (raw['price_to'] as num?)?.toInt(),
    onlyNew: raw['only_new'] as bool? ?? false,
  );
}
