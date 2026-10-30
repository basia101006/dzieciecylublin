import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/listings/models/listing_color_matcher.dart';

void main() {
  group('nearestListingColorKey', () {
    test('maps pure colors to their listing keys', () {
      expect(nearestListingColorKey(236, 64, 122), 'pink');
      expect(nearestListingColorKey(229, 57, 53), 'red');
      expect(nearestListingColorKey(251, 140, 0), 'orange');
      expect(nearestListingColorKey(253, 216, 53), 'yellow');
      expect(nearestListingColorKey(67, 160, 71), 'green');
      expect(nearestListingColorKey(30, 136, 229), 'blue');
      expect(nearestListingColorKey(26, 35, 126), 'navy');
      expect(nearestListingColorKey(142, 36, 170), 'purple');
    });

    test('maps neutrals to black, grey or white', () {
      expect(nearestListingColorKey(10, 10, 10), 'black');
      expect(nearestListingColorKey(158, 158, 158), 'grey');
      expect(nearestListingColorKey(250, 250, 250), 'white');
    });
  });
}
