import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_filters.freezed.dart';

@freezed
abstract class ListingFilters with _$ListingFilters {
  const ListingFilters._();

  const factory ListingFilters({
    @Default(<String>{}) Set<String> genders,
    @Default(<String>{}) Set<String> colors,
    @Default(<String>{}) Set<String> sizes,
    @Default(<String>{}) Set<String> categories,
    @Default(<String>{}) Set<String> districts,
    int? priceFrom,
    int? priceTo,
    @Default(false) bool onlyNew,
  }) = _ListingFilters;

  bool get isEmpty =>
      genders.isEmpty &&
      colors.isEmpty &&
      sizes.isEmpty &&
      categories.isEmpty &&
      districts.isEmpty &&
      priceFrom == null &&
      priceTo == null &&
      !onlyNew;

  /// Number of filter groups that are active, shown on the filter button.
  int get activeCount {
    var count = 0;
    if (genders.isNotEmpty) count++;
    if (colors.isNotEmpty) count++;
    if (sizes.isNotEmpty) count++;
    if (categories.isNotEmpty) count++;
    if (districts.isNotEmpty) count++;
    if (priceFrom != null || priceTo != null) count++;
    if (onlyNew) count++;
    return count;
  }
}
