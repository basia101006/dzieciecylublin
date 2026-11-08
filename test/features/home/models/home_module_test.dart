import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/home/models/home_module.dart';

void main() {
  group('HomeModule', () {
    test('has ten modules with exactly one free module', () {
      expect(HomeModule.values, hasLength(10));
      expect(HomeModule.salesPlatform.requiresPro, isFalse);
      expect(
        HomeModule.values.where((module) => module.requiresPro),
        hasLength(9),
      );
    });

    test('the sales platform is always open', () {
      expect(canOpenModule(HomeModule.salesPlatform, null), isTrue);
      expect(canOpenModule(HomeModule.salesPlatform, false), isTrue);
    });

    test('coming soon modules stay closed even for Pro', () {
      expect(canOpenModule(HomeModule.tutoring, null), isFalse);
      expect(canOpenModule(HomeModule.tutoring, false), isFalse);
      expect(canOpenModule(HomeModule.tutoring, true), isFalse);
      expect(HomeModule.tutoring.isComingSoon, isTrue);
    });
  });
}
