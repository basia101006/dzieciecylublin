/// User-provided listing fields sent to the repository on create or update.
class ListingDraft {
  const ListingDraft({
    required this.title,
    required this.description,
    required this.pricePln,
    required this.district,
    required this.category,
    this.subcategory = '',
    required this.condition,
    required this.brand,
    this.defects = '',
    this.swapFor = '',
    required this.phone,
    required this.color,
    required this.photoCount,
    this.photoUrls = const [],
    this.isWanted = false,
  });

  final String title;
  final String description;
  final int pricePln;
  final String district;
  final String category;
  final String subcategory;
  final String condition;
  final String brand;
  final String defects;
  final String swapFor;
  final String phone;
  final String color;
  final int photoCount;
  final List<String> photoUrls;

  /// Wanted ads live in the "Kupię" section instead of the sales feed.
  final bool isWanted;

  Map<String, dynamic> toRow() {
    return {
      'title': title,
      'description': description,
      'price_pln': pricePln,
      'district': district,
      'category': category,
      'subcategory': subcategory,
      'condition': condition,
      'brand': brand,
      'defects': defects,
      'swap_for': swapFor,
      'phone': phone,
      'color': color,
      'photo_count': photoCount,
      'photo_urls': photoUrls,
      'is_wanted': isWanted,
    };
  }
}
