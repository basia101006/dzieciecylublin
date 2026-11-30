import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/presentation/cubit/session_cubit.dart';
import 'package:myapp/core/di/injection.dart';
import 'package:myapp/features/listings/models/listing_mode.dart';
import 'package:myapp/features/listings/models/listing_model.dart';
import 'package:myapp/features/listings/models/listing_reservation.dart';
import 'package:myapp/features/listings/models/saved_search_model.dart';
import 'package:myapp/features/listings/presentation/cubit/listing_search_cubit.dart';
import 'package:myapp/features/listings/presentation/cubit/saved_searches_cubit.dart';
import 'package:myapp/features/listings/presentation/ui/sell_screen.dart';
import 'package:rxdart/rxdart.dart';

import 'support/test_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late MockSessionRepository sessionRepository;
  late MockListingRepository listingRepository;
  late MockListingViewRepository viewRepository;
  late MockListingEngagementRepository engagementRepository;
  late MockSavedSearchRepository savedSearchRepository;
  late BehaviorSubject<SessionStatusModel> sessionSubject;

  final listings = [
    const ListingModel(
      id: 'l1',
      title: 'Rower dziecięcy',
      pricePln: 120,
      district: 'Lublin',
      category: 'toys',
      createdAt: null,
    ),
    ListingModel(
      id: 'l2',
      title: 'Książka dla dzieci',
      pricePln: 20,
      district: 'Lublin',
      category: 'books',
      createdAt: DateTime(2026, 1, 2),
    ),
    ListingModel(
      id: 'l3',
      title: 'Wózek spacerowy',
      pricePln: 350,
      district: 'Lublin',
      category: 'strollers',
      createdAt: DateTime(2026, 1, 3),
    ),
  ];

  setUpAll(() {
    registerIntegrationTestFallbacks();
  });

  setUp(() async {
    await resetAppGetIt();
    sessionRepository = MockSessionRepository();
    listingRepository = MockListingRepository();
    viewRepository = MockListingViewRepository();
    engagementRepository = MockListingEngagementRepository();
    savedSearchRepository = MockSavedSearchRepository();
    sessionSubject = BehaviorSubject<SessionStatusModel>.seeded(
      testAuthenticatedStatus(),
    );

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionSubject.stream);
    when(
      () => sessionRepository.current,
    ).thenReturn(testAuthenticatedStatus());
    when(() => sessionRepository.refresh()).thenAnswer((_) async {});
    when(
      () => viewRepository.watchViewedListingIds(any()),
    ).thenAnswer((_) => const Stream<Set<String>>.empty());
    when(
      () => engagementRepository.watchReservations(any()),
    ).thenAnswer((_) => const Stream<List<ListingReservation>>.empty());
    when(
      () => engagementRepository.watchWatchedListingIds(any()),
    ).thenAnswer((_) => const Stream<Set<String>>.empty());
    when(
      () => savedSearchRepository.watchSavedSearches(any()),
    ).thenAnswer((_) => const Stream<List<SavedSearch>>.empty());

    final sessionCubit = SessionCubit(sessionRepository);
    getIt.registerSingleton<SessionCubit>(sessionCubit);
    getIt.registerFactoryParam<ListingSearchCubit, ListingMode, void>(
      (mode, _) => ListingSearchCubit(
        mode,
        sessionRepository,
        listingRepository,
        viewRepository,
        engagementRepository,
      ),
    );
    getIt.registerFactory<SavedSearchesCubit>(
      () => SavedSearchesCubit(sessionRepository, savedSearchRepository),
    );
  });

  tearDown(() async {
    await sessionSubject.close();
    await resetAppGetIt();
  });

  Widget buildFeed() {
    return wrapWithTestApp(
      home: SellScreen(
        mode: ListingMode.sell,
        onOpenProfile: () {},
        onOpenChat: () {},
        onOpenMyListings: () {},
        onOpenNotifications: () {},
        unreadNotifications: 0,
      ),
    );
  }

  testWidgets(
    'feed shows results, filters by query and renders the empty state',
    (tester) async {
      when(
        () => listingRepository.watchActiveListings(),
      ).thenAnswer((_) => Stream<List<ListingModel>>.value(listings));

      await tester.pumpWidget(buildFeed());
      await pumpFrames(tester);

      expect(find.byKey(const ValueKey('feed-card-l1')), findsOneWidget);
      expect(find.byKey(const ValueKey('feed-card-l2')), findsOneWidget);
      expect(find.byKey(const ValueKey('feed-card-l3')), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('feed-search')),
        'rower',
      );
      await pumpFrames(tester);

      expect(find.byKey(const ValueKey('feed-card-l1')), findsOneWidget);
      expect(find.byKey(const ValueKey('feed-card-l2')), findsNothing);
      expect(find.byKey(const ValueKey('feed-card-l3')), findsNothing);

      await tester.enterText(
        find.byKey(const ValueKey('feed-search')),
        'nieistniejace-ogloszenie',
      );
      await pumpFrames(tester);

      expect(find.byKey(const ValueKey('feed-empty')), findsOneWidget);
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );

  testWidgets(
    'feed error can be retried without leaving the screen',
    (tester) async {
      var calls = 0;
      when(() => listingRepository.watchActiveListings()).thenAnswer((_) {
        calls++;
        if (calls == 1) {
          return Stream<List<ListingModel>>.error(
            Exception('network unavailable'),
          );
        }
        return Stream<List<ListingModel>>.value(listings);
      });

      await tester.pumpWidget(buildFeed());
      await pumpFrames(tester);

      expect(find.byKey(const ValueKey('feed-error')), findsOneWidget);
      expect(find.byKey(const ValueKey('feed-retry')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('feed-retry')));
      await pumpFrames(tester);

      expect(find.byKey(const ValueKey('feed-error')), findsNothing);
      expect(find.byKey(const ValueKey('feed-card-l1')), findsOneWidget);
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );
}
