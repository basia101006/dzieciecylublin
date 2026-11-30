import 'dart:async';
import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/listings/data/repositories/listing_engagement_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_view_repository.dart';
import 'package:myapp/features/listings/models/listing_filters.dart';
import 'package:myapp/features/listings/models/listing_mode.dart';
import 'package:myapp/features/listings/models/listing_model.dart';
import 'package:myapp/features/listings/models/listing_reservation.dart';
import 'package:myapp/features/listings/models/listing_sort_option.dart';
import 'package:myapp/features/listings/models/listing_view_mode.dart';
import 'package:myapp/features/listings/presentation/cubit/listing_search_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockListingRepository extends Mock implements ListingRepository {}

class _MockListingViewRepository extends Mock
    implements ListingViewRepository {}

class _MockListingEngagementRepository extends Mock
    implements ListingEngagementRepository {}

void main() {
  late SessionRepository sessionRepository;
  late ListingRepository listingRepository;
  late ListingViewRepository listingViewRepository;
  late ListingEngagementRepository listingEngagementRepository;
  late StreamController<List<ListingModel>> feedController;
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<Set<String>> viewedController;
  late StreamController<List<ListingReservation>> reservationsController;
  late StreamController<Set<String>> watchedController;

  const authenticatedStatus = SessionStatusModel.authenticated(
    session: UserSessionModel(
      userId: 'user-1',
      email: 'anna@example.com',
      isAnonymous: false,
      sharedUser: null,
      isPro: false,
    ),
  );

  const guestStatus = SessionStatusModel.authenticated(
    session: UserSessionModel(
      userId: 'guest-1',
      email: null,
      isAnonymous: true,
      sharedUser: null,
      isPro: false,
    ),
  );

  final nearest = ListingModel(
    id: 'listing-1',
    title: 'Wózek dziecięcy 3w1',
    pricePln: 350,
    district: 'Śródmieście',
    createdAt: DateTime(2026, 10, 20),
    gender: 'unisex',
    category: 'strollers',
  );

  final middle = ListingModel(
    id: 'listing-2',
    title: 'Sukienka w kwiaty',
    pricePln: 35,
    district: 'Bronowice',
    createdAt: DateTime(2026, 10, 25),
    gender: 'girl',
    color: 'pink',
    size: '98-104',
    category: 'clothes',
    isNew: true,
  );

  final far = ListingModel(
    id: 'listing-3',
    title: 'Klocki LEGO Duplo',
    description: 'Duży zestaw klocków dla chłopca',
    pricePln: 45,
    district: 'LSM',
    createdAt: DateTime(2026, 10, 28),
    gender: 'boy',
    category: 'toys',
    isNew: true,
  );

  final free = ListingModel(
    id: 'listing-4',
    title: 'Śpioszki dla niemowlaka',
    pricePln: 0,
    district: 'Rury',
    createdAt: DateTime(2026, 10, 30),
    gender: 'unisex',
    category: 'clothes',
  );

  final wanted = ListingModel(
    id: 'wanted-1',
    title: 'Kupię wózek spacerowy',
    pricePln: 300,
    district: 'LSM',
    createdAt: DateTime(2026, 10, 29),
    gender: 'unisex',
    category: 'strollers',
    isWanted: true,
  );

  setUp(() {
    sessionRepository = _MockSessionRepository();
    listingRepository = _MockListingRepository();
    listingViewRepository = _MockListingViewRepository();
    listingEngagementRepository = _MockListingEngagementRepository();
    feedController = StreamController<List<ListingModel>>.broadcast();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    viewedController = StreamController<Set<String>>.broadcast();
    reservationsController =
        StreamController<List<ListingReservation>>.broadcast();
    watchedController = StreamController<Set<String>>.broadcast();

    when(
      () => listingRepository.watchActiveListings(),
    ).thenAnswer((_) => feedController.stream);
    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => listingViewRepository.watchViewedListingIds(any()),
    ).thenAnswer((_) => viewedController.stream);
    when(
      () => listingViewRepository.markViewed(any(), any()),
    ).thenAnswer((_) async {});
    when(
      () => listingEngagementRepository.watchReservations(any()),
    ).thenAnswer((_) => reservationsController.stream);
    when(
      () => listingEngagementRepository.watchWatchedListingIds(any()),
    ).thenAnswer((_) => watchedController.stream);
    when(
      () => listingEngagementRepository.requestReservation(
        listingId: any(named: 'listingId'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => listingEngagementRepository.cancelReservation(
        listingId: any(named: 'listingId'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => listingEngagementRepository.setWatched(
        listingId: any(named: 'listingId'),
        userId: any(named: 'userId'),
        watched: any(named: 'watched'),
      ),
    ).thenAnswer((_) async {});
  });

  tearDown(() async {
    await feedController.close();
    await sessionController.close();
    await viewedController.close();
    await reservationsController.close();
    await watchedController.close();
  });

  ListingSearchCubit buildCubit() => ListingSearchCubit(
    ListingMode.sell,
    sessionRepository,
    listingRepository,
    listingViewRepository,
    listingEngagementRepository,
  );

  ListingSearchCubit buildGiveAwayCubit() => ListingSearchCubit(
    ListingMode.give,
    sessionRepository,
    listingRepository,
    listingViewRepository,
    listingEngagementRepository,
  );

  ListingSearchCubit buildBuyCubit() => ListingSearchCubit(
    ListingMode.buy,
    sessionRepository,
    listingRepository,
    listingViewRepository,
    listingEngagementRepository,
  );

  Future<void> authenticate() async {
    sessionController.add(authenticatedStatus);
    await Future<void>.delayed(Duration.zero);
  }

  Future<void> loadFeed(
    ListingSearchCubit cubit, {
    List<ListingModel>? listings,
  }) async {
    feedController.add(listings ?? [middle, far, nearest]);
    await Future<void>.delayed(Duration.zero);
  }

  group('ListingSearchCubit', () {
    blocTest<ListingSearchCubit, ListingSearchState>(
      'sorts listings by newest by default',
      build: buildCubit,
      act: loadFeed,
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'give-away mode keeps only free listings',
      build: buildGiveAwayCubit,
      act: (cubit) => loadFeed(cubit, listings: [middle, free, nearest]),
      expect: () => [
        ListingSearchState(isLoading: false, results: [free]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'sell mode hides free listings',
      build: buildCubit,
      act: (cubit) => loadFeed(cubit, listings: [middle, free]),
      expect: () => [
        ListingSearchState(isLoading: false, results: [middle]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'buy mode keeps only wanted listings',
      build: buildBuyCubit,
      act: (cubit) => loadFeed(cubit, listings: [middle, free, wanted]),
      expect: () => [
        ListingSearchState(isLoading: false, results: [wanted]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'sell mode hides wanted listings',
      build: buildCubit,
      act: (cubit) => loadFeed(cubit, listings: [middle, wanted]),
      expect: () => [
        ListingSearchState(isLoading: false, results: [middle]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'filters results by a case-insensitive query',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.setQuery('SUKIENKA');
      },
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
        ListingSearchState(
          isLoading: false,
          query: 'SUKIENKA',
          results: [middle],
        ),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'matches the query against the district as well as the title',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.setQuery('LSM');
      },
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
        ListingSearchState(isLoading: false, query: 'LSM', results: [far]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'matches the query against the description as well',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.setQuery('KLOCKÓW');
      },
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
        ListingSearchState(isLoading: false, query: 'KLOCKÓW', results: [far]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'applies gender, district and only-new filters',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.setFilters(
          const ListingFilters(
            genders: {'girl'},
            districts: {'Bronowice'},
            onlyNew: true,
          ),
        );
      },
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
        ListingSearchState(
          isLoading: false,
          filters: const ListingFilters(
            genders: {'girl'},
            districts: {'Bronowice'},
            onlyNew: true,
          ),
          results: [middle],
        ),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'filters results by a price range',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.setFilters(const ListingFilters(priceFrom: 40, priceTo: 50));
      },
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
        ListingSearchState(
          isLoading: false,
          filters: const ListingFilters(priceFrom: 40, priceTo: 50),
          results: [far],
        ),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'sorts results from cheapest to most expensive',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.setSort(ListingSortOption.cheapest);
      },
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
        ListingSearchState(
          isLoading: false,
          sort: ListingSortOption.cheapest,
          results: [middle, far, nearest],
        ),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'sorts results from newest to oldest',
      build: buildCubit,
      seed: () => const ListingSearchState(
        isLoading: false,
        sort: ListingSortOption.cheapest,
      ),
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.setSort(ListingSortOption.newest);
      },
      expect: () => [
        ListingSearchState(
          isLoading: false,
          sort: ListingSortOption.cheapest,
          results: [middle, far, nearest],
        ),
        ListingSearchState(
          isLoading: false,
          sort: ListingSortOption.newest,
          results: [far, middle, nearest],
        ),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'clears active filters',
      build: buildCubit,
      seed: () => const ListingSearchState(
        isLoading: false,
        filters: ListingFilters(genders: {'girl'}),
      ),
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.clearFilters();
      },
      expect: () => [
        ListingSearchState(
          isLoading: false,
          filters: const ListingFilters(genders: {'girl'}),
          results: [middle],
        ),
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'changes the result view mode without touching results',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.setViewMode(ListingViewMode.list);
      },
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
        ListingSearchState(
          isLoading: false,
          viewMode: ListingViewMode.list,
          results: [far, middle, nearest],
        ),
      ],
    );

    final photoBytes = Uint8List.fromList([1, 2, 3]);

    blocTest<ListingSearchCubit, ListingSearchState>(
      'filters listings by the dominant color of a photo',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.searchByPhoto(photoBytes, 'pink');
      },
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
        ListingSearchState(
          isLoading: false,
          filters: const ListingFilters(colors: {'pink'}),
          photoBytes: photoBytes,
          results: [middle],
        ),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'clears the photo search together with its color filter',
      build: buildCubit,
      seed: () => ListingSearchState(
        isLoading: false,
        filters: const ListingFilters(colors: {'pink'}),
        photoBytes: photoBytes,
      ),
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.clearPhotoSearch();
      },
      expect: () => [
        ListingSearchState(
          isLoading: false,
          filters: const ListingFilters(colors: {'pink'}),
          photoBytes: photoBytes,
          results: [middle],
        ),
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'requests a reservation and marks it pending',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        await loadFeed(cubit);
        cubit.reserveListing('listing-1');
        await pumpEventQueue();
      },
      verify: (cubit) {
        expect(cubit.state.pendingReservationIds, {'listing-1'});
        expect(cubit.state.reservations, isEmpty);
        expect(cubit.state.results, [far, middle, nearest]);
        verify(
          () => listingEngagementRepository.requestReservation(
            listingId: 'listing-1',
            userId: 'user-1',
          ),
        ).called(1);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'blocks reservation requests for guests',
      build: buildCubit,
      act: (cubit) async {
        sessionController.add(guestStatus);
        await Future<void>.delayed(Duration.zero);
        cubit.reserveListing('listing-1');
        await pumpEventQueue();
      },
      verify: (cubit) {
        expect(cubit.state.pendingReservationIds, isEmpty);
        expect(cubit.state.errorKey, 'guest_action_requires_account');
        verifyNever(
          () => listingEngagementRepository.requestReservation(
            listingId: any(named: 'listingId'),
            userId: any(named: 'userId'),
          ),
        );
      },
    );

    final reservedUntil = DateTime.now().add(const Duration(hours: 5));

    blocTest<ListingSearchCubit, ListingSearchState>(
      'cancels a reservation',
      build: buildCubit,
      seed: () => ListingSearchState(
        isLoading: false,
        reservations: {'listing-1': reservedUntil},
      ),
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.cancelReservation('listing-1');
      },
      expect: () => [
        ListingSearchState(
          isLoading: false,
          reservations: {'listing-1': reservedUntil},
          results: [far, middle, nearest],
        ),
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'toggles watched listings',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.toggleWatched('listing-1');
        cubit.toggleWatched('listing-2');
        cubit.toggleWatched('listing-1');
      },
      expect: () => [
        ListingSearchState(isLoading: false, results: [far, middle, nearest]),
        ListingSearchState(
          isLoading: false,
          watchedIds: {'listing-1'},
          results: [far, middle, nearest],
        ),
        ListingSearchState(
          isLoading: false,
          watchedIds: {'listing-1', 'listing-2'},
          results: [far, middle, nearest],
        ),
        ListingSearchState(
          isLoading: false,
          watchedIds: {'listing-2'},
          results: [far, middle, nearest],
        ),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'lists active reservations even when filters hide them',
      build: buildCubit,
      seed: () => ListingSearchState(
        isLoading: false,
        reservations: {'listing-1': reservedUntil},
      ),
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.setQuery('LSM');
      },
      verify: (cubit) {
        expect(cubit.state.results.map((listing) => listing.id), ['listing-3']);
        expect(cubit.reservedListings.map((listing) => listing.id), [
          'listing-1',
        ]);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'lists watched listings even when filters hide them',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.toggleWatched('listing-1');
        cubit.setQuery('LSM');
      },
      verify: (cubit) {
        expect(cubit.state.results.map((listing) => listing.id), ['listing-3']);
        expect(cubit.watchedListings.map((listing) => listing.id), [
          'listing-1',
        ]);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'loads persisted viewed listings for the signed-in user',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        viewedController.add({'listing-1', 'listing-2'});
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        ListingSearchState(viewedIds: {'listing-1', 'listing-2'}),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'marks a listing as viewed and persists it',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        await cubit.markViewed('listing-1');
      },
      expect: () => const [
        ListingSearchState(viewedIds: {'listing-1'}),
      ],
      verify: (_) {
        verify(
          () => listingViewRepository.markViewed('user-1', 'listing-1'),
        ).called(1);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'does not persist the same listing twice',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        await cubit.markViewed('listing-1');
        await cubit.markViewed('listing-1');
      },
      expect: () => const [
        ListingSearchState(viewedIds: {'listing-1'}),
      ],
      verify: (_) {
        verify(
          () => listingViewRepository.markViewed('user-1', 'listing-1'),
        ).called(1);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'emits an error when the feed stream fails',
      build: buildCubit,
      act: (cubit) async {
        feedController.addError(Exception('network failed'));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        ListingSearchState(isLoading: false, errorKey: 'network_error'),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'persists a reservation request for the signed-in user',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        cubit.reserveListing('listing-1');
        await pumpEventQueue();
      },
      verify: (_) {
        verify(
          () => listingEngagementRepository.requestReservation(
            listingId: 'listing-1',
            userId: 'user-1',
          ),
        ).called(1);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'persists a cancelled reservation',
      build: buildCubit,
      seed: () => ListingSearchState(
        reservations: {
          'listing-1': DateTime.now().add(const Duration(hours: 5)),
        },
      ),
      act: (cubit) async {
        await authenticate();
        cubit.cancelReservation('listing-1');
        await pumpEventQueue();
      },
      verify: (_) {
        verify(
          () => listingEngagementRepository.cancelReservation(
            listingId: 'listing-1',
            userId: 'user-1',
          ),
        ).called(1);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'persists the watchlist toggle',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        cubit.toggleWatched('listing-1');
        await pumpEventQueue();
      },
      verify: (_) {
        verify(
          () => listingEngagementRepository.setWatched(
            listingId: 'listing-1',
            userId: 'user-1',
            watched: true,
          ),
        ).called(1);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'loads persisted reservations for the signed-in user',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        reservationsController.add([
          ListingReservation(
            listingId: 'listing-1',
            reservedUntil: DateTime.now().add(const Duration(hours: 6)),
          ),
        ]);
        await pumpEventQueue();
      },
      verify: (cubit) {
        expect(cubit.state.reservations.keys, ['listing-1']);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'loads pending reservation requests for the signed-in user',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        reservationsController.add([
          const ListingReservation(
            listingId: 'listing-1',
            status: ReservationStatus.pending,
          ),
        ]);
        await pumpEventQueue();
      },
      verify: (cubit) {
        expect(cubit.state.pendingReservationIds, {'listing-1'});
        expect(cubit.state.reservations, isEmpty);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'ignores expired reservations from the stream',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        reservationsController.add([
          ListingReservation(
            listingId: 'listing-1',
            reservedUntil: DateTime.now().subtract(const Duration(minutes: 1)),
          ),
        ]);
        await pumpEventQueue();
      },
      verify: (cubit) => expect(cubit.state.reservations, isEmpty),
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'loads persisted watched listings for the signed-in user',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        watchedController.add({'listing-1', 'listing-2'});
        await pumpEventQueue();
      },
      expect: () => const [
        ListingSearchState(watchedIds: {'listing-1', 'listing-2'}),
      ],
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'reverts a pending request when persisting fails',
      setUp: () {
        when(
          () => listingEngagementRepository.requestReservation(
            listingId: any(named: 'listingId'),
            userId: any(named: 'userId'),
          ),
        ).thenThrow(Exception('boom'));
      },
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        cubit.reserveListing('listing-1');
        await pumpEventQueue();
      },
      verify: (cubit) {
        expect(cubit.state.pendingReservationIds, isEmpty);
        expect(cubit.state.errorKey, 'unknown_error');
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'retry re-subscribes to the feed stream',
      build: buildCubit,
      act: (cubit) async {
        cubit.retry();
        await Future<void>.delayed(Duration.zero);
      },
      verify: (_) {
        verify(() => listingRepository.watchActiveListings()).called(2);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'compare mode limits the selection to three listings',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.toggleCompareMode();
        cubit.toggleCompare('listing-1');
        cubit.toggleCompare('listing-2');
        cubit.toggleCompare('listing-3');
        cubit.toggleCompare('listing-4');
      },
      verify: (cubit) {
        expect(cubit.state.isCompareMode, isTrue);
        expect(cubit.state.compareIds, hasLength(3));
        expect(cubit.state.compareIds, isNot(contains('listing-4')));
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'compare listings keep the order they were selected in',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.toggleCompare('listing-3');
        cubit.toggleCompare('listing-1');
      },
      verify: (cubit) {
        expect(
          cubit.compareListings.map((listing) => listing.id),
          ['listing-3', 'listing-1'],
        );
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'tapping a selected listing removes it from the comparison',
      build: buildCubit,
      act: (cubit) async {
        await loadFeed(cubit);
        cubit.toggleCompare('listing-1');
        cubit.toggleCompare('listing-1');
      },
      verify: (cubit) {
        expect(cubit.state.compareIds, isEmpty);
      },
    );

    blocTest<ListingSearchCubit, ListingSearchState>(
      'clearCompare resets the selection and leaves compare mode',
      build: buildCubit,
      seed: () => const ListingSearchState(
        compareIds: {'listing-1', 'listing-2'},
        isCompareMode: true,
      ),
      act: (cubit) => cubit.clearCompare(),
      verify: (cubit) {
        expect(cubit.state.compareIds, isEmpty);
        expect(cubit.state.isCompareMode, isFalse);
      },
    );
  });
}
