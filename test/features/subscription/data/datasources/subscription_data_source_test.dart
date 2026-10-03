import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/subscription/data/datasources/subscription_data_source.dart';

void main() {
  group('FakeSubscriptionDataSource', () {
    late FakeSubscriptionDataSource dataSource;

    setUp(() {
      dataSource = FakeSubscriptionDataSource();
    });

    test('seeds a new user with isPro=false', () async {
      expect(await dataSource.watchIsPro('user-a').first, isFalse);
      expect(await dataSource.getIsPro('user-a'), isFalse);
    });

    test('developer override updates the stream of the same user', () async {
      final expectation = expectLater(
        dataSource.watchIsPro('user-a'),
        emitsInOrder(<Object>[false, true]),
      );

      await dataSource.setDeveloperProOverride(userId: 'user-a', isPro: true);

      await expectation;
      expect(await dataSource.getIsPro('user-a'), isTrue);
    });

    test('switching users closes the previous controller', () async {
      final firstUserStream = dataSource.watchIsPro('user-a');
      await dataSource.setDeveloperProOverride(userId: 'user-a', isPro: true);

      // Asking for another user enforces "one active controller per userId":
      // user-a's subject must be closed, so its stream completes.
      expect(await dataSource.getIsPro('user-b'), isFalse);
      await expectLater(firstUserStream, emitsThrough(emitsDone));
    });

    test(
      'switching back to a previous user starts from a fresh controller',
      () async {
        await dataSource.setDeveloperProOverride(userId: 'user-a', isPro: true);
        await dataSource.setDeveloperProOverride(
          userId: 'user-b',
          isPro: false,
        );

        // user-a's old Pro controller was closed and removed, so the new one is
        // seeded with the default false again.
        expect(await dataSource.getIsPro('user-a'), isFalse);
      },
    );
  });
}
