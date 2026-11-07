import 'listing_mode.dart';

/// Builds a ready-to-publish Polish description from the fields the seller
/// already provided. The real AI backend arrives with the `supabase` stage;
/// until then this deterministic template keeps the flow usable in preview.
String buildAiListingDescription({
  required String title,
  required String category,
  required String condition,
  required String brand,
  required String district,
  required int pricePln,
  required int photoCount,
  ListingMode mode = ListingMode.sell,
}) {
  final cleanTitle = title.trim().isEmpty ? 'przedmiot' : title.trim();
  final categoryName = _categoryNames[category] ?? 'rzecz dla dzieci';
  final conditionName = _conditionNames[condition] ?? 'dobry';
  final brandPart = brand.isEmpty || brand == 'other' ? '' : ' Marka: $brand.';
  final photoPart = photoCount > 0
      ? ' W ogłoszeniu jest $photoCount ${_photoWord(photoCount)}.'
      : '';
  final action = switch (mode) {
    ListingMode.give => 'Oddam za darmo',
    ListingMode.buy => 'Kupię',
    ListingMode.sell => pricePln > 0 ? 'Sprzedam' : 'Oddam za darmo',
  };
  final pricePart = mode == ListingMode.sell && pricePln > 0
      ? ' Cena: $pricePln zł.'
      : '';

  final conditionPart = mode.isWanted ? '' : ' Stan: $conditionName.';
  final locationPart = mode.isWanted
      ? ' Zakup w Lublinie, dzielnica $district.'
      : ' Odbiór osobisty w Lublinie, dzielnica $district.';
  final closing = mode.isWanted
      ? 'Chętnie odpowiem na pytania i umówię się na zakup.'
      : 'Chętnie odpowiem na pytania i umówię się na odbiór.';

  return '$action $cleanTitle. Kategoria: $categoryName.$conditionPart'
      '$brandPart$pricePart$locationPart'
      '$photoPart $closing';
}

String _photoWord(int count) {
  if (count == 1) return 'zdjęcie';
  final lastDigit = count % 10;
  final lastTwo = count % 100;
  if (lastDigit >= 2 && lastDigit <= 4 && (lastTwo < 12 || lastTwo > 14)) {
    return 'zdjęcia';
  }
  return 'zdjęć';
}

const Map<String, String> _categoryNames = {
  'babyAccessories': 'akcesoria dla niemowląt',
  'schoolSupplies': 'artykuły szkolne',
  'pregnancy': 'ciąża',
  'carSeats': 'foteliki samochodowe',
  'furniture': 'meble',
  'decorations': 'dekoracje',
  'boysClothes': 'ubranka dla chłopców',
  'girlsClothes': 'ubranka dla dziewczynek',
  'strollers': 'wózki dziecięce',
  'toys': 'zabawki',
  'other': 'pozostałe',
  'bikes': 'rowery i pojazdy',
  'baby-registry': 'wyprawka',
  // Legacy slugs kept so older listings still generate a readable description.
  'clothes': 'ubranka',
  'books': 'książki',
};

const Map<String, String> _conditionNames = {
  'new': 'nowy',
  'likeNew': 'jak nowy',
  'veryGood': 'bardzo dobry',
  'good': 'dobry',
  'used': 'używany',
  'forRepair': 'do naprawy',
};
