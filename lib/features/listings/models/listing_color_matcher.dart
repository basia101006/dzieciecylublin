/// Reference RGB values for the colors available in the listing filters.
/// Used to map a photo to the closest color while real visual search is not
/// available yet.
const Map<String, (int, int, int)> _listingColorRgb = {
  'pink': (236, 64, 122),
  'red': (229, 57, 53),
  'orange': (251, 140, 0),
  'yellow': (253, 216, 53),
  'green': (67, 160, 71),
  'blue': (30, 136, 229),
  'navy': (26, 35, 126),
  'purple': (142, 36, 170),
  'brown': (121, 85, 72),
  'beige': (215, 204, 200),
  'grey': (158, 158, 158),
  'black': (33, 33, 33),
  'white': (250, 250, 250),
};

/// Returns the filter color key closest to the given RGB values.
String nearestListingColorKey(int red, int green, int blue) {
  var bestKey = 'grey';
  var bestDistance = double.infinity;

  for (final entry in _listingColorRgb.entries) {
    final (r, g, b) = entry.value;
    final distance =
        (red - r) * (red - r) +
        (green - g) * (green - g) +
        (blue - b) * (blue - b);
    if (distance < bestDistance) {
      bestDistance = distance.toDouble();
      bestKey = entry.key;
    }
  }

  return bestKey;
}
