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
    'red' => l10n.colorRed,
    'orange' => l10n.colorOrange,
    'yellow' => l10n.colorYellow,
    'green' => l10n.colorGreen,
    'blue' => l10n.colorBlue,
    'navy' => l10n.colorNavy,
    'purple' => l10n.colorPurple,
    'brown' => l10n.colorBrown,
    'beige' => l10n.colorBeige,
    'grey' => l10n.colorGrey,
    'black' => l10n.colorBlack,
    'white' => l10n.colorWhite,
    'multicolor' => l10n.colorMulticolor,
    _ => key,
  };
}

String listingCategoryLabel(AppLocalizations l10n, String key) {
  return switch (key) {
    'babyAccessories' => l10n.categoryBabyAccessories,
    'schoolSupplies' => l10n.categorySchoolSupplies,
    'pregnancy' => l10n.categoryPregnancy,
    'carSeats' => l10n.categoryCarSeats,
    'furniture' => l10n.categoryFurniture,
    'decorations' => l10n.categoryDecorations,
    'boysClothes' => l10n.categoryBoysClothes,
    'girlsClothes' => l10n.categoryGirlsClothes,
    'strollers' => l10n.categoryStrollers,
    'toys' => l10n.categoryToys,
    'other' => l10n.categoryOther,
    'bikes' => l10n.categoryBikes,
    'baby-registry' => l10n.categoryBabyRegistry,
    'jewelry' => l10n.categoryJewelry,
    'celebrations' => l10n.categoryCelebrations,
    'fashionAccessories' => l10n.categoryFashionAccessories,
    'keepsakes' => l10n.categoryKeepsakes,
    'carnival' => l10n.categoryCarnival,
    'healthSafety' => l10n.categoryHealthSafety,
    'therapy' => l10n.categoryTherapy,
    'games' => l10n.categoryGames,
    'shoes' => l10n.categoryShoes,
    'bath' => l10n.categoryBath,
    'pottyTraining' => l10n.categoryPottyTraining,
    'diapering' => l10n.categoryDiapering,
    'feeding' => l10n.categoryFeeding,
    'sleep' => l10n.categorySleep,
    // Legacy slugs kept so older listings still render a readable label.
    'clothes' => l10n.categoryClothes,
    'books' => l10n.categoryBooks,
    'infants' => l10n.categoryInfants,
    'children' => l10n.categoryChildren,
    'home' => l10n.categoryHome,
    _ => key,
  };
}

String listingConditionLabel(AppLocalizations l10n, String key) {
  return switch (key) {
    'new' => l10n.conditionNew,
    'likeNew' => l10n.conditionLikeNew,
    'veryGood' => l10n.conditionVeryGood,
    'good' => l10n.conditionGood,
    'used' => l10n.conditionUsed,
    'forRepair' => l10n.conditionForRepair,
    _ => key,
  };
}

String listingBrandLabel(AppLocalizations l10n, String key) {
  return key == 'other' ? l10n.listingBrandOther : key;
}

String listingSortLabel(AppLocalizations l10n, ListingSortOption option) {
  return switch (option) {
    ListingSortOption.newest => l10n.sortNewest,
    ListingSortOption.cheapest => l10n.sortCheapest,
    ListingSortOption.mostExpensive => l10n.sortMostExpensive,
    ListingSortOption.nearest => l10n.sortNearest,
  };
}
