final actionCategories = [
  'Wózki',
  'Ubrania',
  'Sprzęt',
  'Zabawki',
  'Foteliki',
  'Inne',
];

final actionDistricts = [
  'Moja dzielnica',
  'Wszystkie',
  'Śródmieście',
  'Sławinek',
  'Wrotków',
  'Czuby',
  'Abramowice',
];

final quickSearchLinks = [
  'W mojej dzielnicy',
  'Tylko za darmo',
  'Najnowsze',
];

final helpTopics = [
  'Zdrowie',
  'Rozwój',
  'Zakupy',
  'Logistyka',
  'Inne',
];

final helpTemplates = [
  'Gdzie kupić...',
  'Kto poleci...',
  'Jak poradzić sobie z...',
];

class ActionTileData {
  const ActionTileData({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String id;
  final String label;
  final String subtitle;
  final IconData icon;
  final Color color;
}

final actionTiles = [
  ActionTileData(
    id: 'search',
    label: 'SZUKAM',
    subtitle: 'Znajdziesz wózek, ubranka, zabawki w swojej dzielnicy',
    icon: Icons.search,
    color: const Color(0xFF1A1A1A),
  ),
  ActionTileData(
    id: 'give',
    label: 'DAJĘ',
    subtitle: 'Dodaj ogłoszenie w 2 minuty. Zdjęcie, kategoria, dzielnica, gotowe.',
    icon: Icons.inventory_2,
    color: const Color(0xFFFF6B35),
  ),
  ActionTileData(
    id: 'help',
    label: 'POTRZEBUJĘ',
    subtitle: 'Zapytaj inne Mamy. Porady, wsparcie, polecenia lekarzy.',
    icon: Icons.favorite_border,
    color: const Color(0xFF2E7D32),
  ),
];