import '../../../../l10n/l10n.dart';
import '../../models/listing_sort_option.dart';

String listingGenderLabel(AppLocalizations l10n, String key) {
  return switch (key) {
    'girl' => l10n.genderGirl,
    'boy' => l10n.genderBoy,
    _ => l10n.genderUnisex,
  };
}

String listingColorLabel(AppLocalizations l10n, String key) {
  return switch (key) {
    'pink' => l10n.colorPink,
    'blue' => l10n.colorBlue,
    'green' => l10n.colorGreen,
    'red' => l10n.colorRed,
    'yellow' => l10n.colorYellow,
    'grey' => l10n.colorGrey,
    'black' => l10n.colorBlack,
    'white' => l10n.colorWhite,
    _ => key,
  };
}

String listingCategoryLabel(AppLocalizations l10n, String key) {
  return switch (key) {
    'strollers' => l10n.categoryStrollers,
    'carSeats' => l10n.categoryCarSeats,
    'toys' => l10n.categoryToys,
    'clothes' => l10n.categoryClothes,
    'furniture' => l10n.categoryFurniture,
    'books' => l10n.categoryBooks,
    'other' => l10n.categoryOther,
    _ => key,
  };
}

String listingSortLabel(AppLocalizations l10n, ListingSortOption option) {
  return switch (option) {
    ListingSortOption.newest => l10n.sortNewest,
    ListingSortOption.cheapest => l10n.sortCheapest,
    ListingSortOption.mostExpensive => l10n.sortMostExpensive,
    ListingSortOption.nearest => l10n.sortNearest,
  };
}
