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
}) {
  final cleanTitle = title.trim().isEmpty ? 'przedmiot' : title.trim();
  final categoryName = _categoryNames[category] ?? 'rzecz dla dzieci';
  final conditionName = _conditionNames[condition] ?? 'dobry';
  final brandPart = brand.isEmpty || brand == 'other' ? '' : ' Marka: $brand.';
  final photoPart = photoCount > 0
      ? ' W ogłoszeniu jest $photoCount ${_photoWord(photoCount)}.'
      : '';
  final action = pricePln > 0 ? 'Sprzedam' : 'Oddam za darmo';
  final pricePart = pricePln > 0 ? ' Cena: $pricePln zł.' : '';

  return '$action $cleanTitle. Kategoria: $categoryName. Stan: $conditionName.'
      '$brandPart$pricePart Odbiór osobisty w Lublinie, dzielnica $district.'
      '$photoPart Chętnie odpowiem na pytania i umówię się na odbiór.';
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
  'strollers': 'wózki',
  'carSeats': 'foteliki samochodowe',
  'toys': 'zabawki',
  'clothes': 'ubranka',
  'furniture': 'meble',
  'books': 'książki',
  'other': 'inne',
};

const Map<String, String> _conditionNames = {
  'new': 'nowy',
  'likeNew': 'jak nowy',
  'veryGood': 'bardzo dobry',
  'good': 'dobry',
  'used': 'używany',
  'forRepair': 'do naprawy',
};
