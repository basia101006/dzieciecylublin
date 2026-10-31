import 'listing_filters.dart';
import 'listing_model.dart';

/// Single search predicate shared by the live feed and by saved-search
/// notifications, so both surfaces agree on what "matches" means.
bool listingMatchesSearch(
  ListingModel listing,
  String query,
  ListingFilters filters,
) {
  final normalizedQuery = query.trim().toLowerCase();
  if (normalizedQuery.isNotEmpty) {
    final matchesTitle = listing.title.toLowerCase().contains(normalizedQuery);
    final matchesDescription = listing.description.toLowerCase().contains(
      normalizedQuery,
    );
    final matchesDistrict = listing.district.toLowerCase().contains(
      normalizedQuery,
    );
    if (!matchesTitle && !matchesDescription && !matchesDistrict) {
      return false;
    }
  }

  if (filters.genders.isNotEmpty && !filters.genders.contains(listing.gender)) {
    return false;
  }
  if (filters.colors.isNotEmpty && !filters.colors.contains(listing.color)) {
    return false;
  }
  if (filters.sizes.isNotEmpty && !filters.sizes.contains(listing.size)) {
    return false;
  }
  if (filters.categories.isNotEmpty &&
      !filters.categories.contains(listing.category)) {
    return false;
  }
  if (filters.districts.isNotEmpty &&
      !filters.districts.contains(listing.district)) {
    return false;
  }
  if (filters.priceFrom != null && listing.pricePln < filters.priceFrom!) {
    return false;
  }
  if (filters.priceTo != null && listing.pricePln > filters.priceTo!) {
    return false;
  }
  if (filters.onlyNew && !listing.isNew) return false;

  return true;
}
