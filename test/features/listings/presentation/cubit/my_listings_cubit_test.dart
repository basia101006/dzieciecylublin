import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/listings/data/repositories/listing_photo_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_repository.dart';
import 'package:myapp/features/listings/models/listing_model.dart';
import 'package:myapp/features/listings/presentation/cubit/my_listings_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockListingRepository extends Mock implements ListingRepository {}

class _MockListingPhotoRepository extends Mock
    implements ListingPhotoRepository {}

void main() {
  late SessionRepository sessionRepository;
  late ListingRepository listingRepository;
  late ListingPhotoRepository photoRepository;
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<List<ListingModel>> listingsController;

  const authenticatedStatus = SessionStatusModel.authenticated(
    session: UserSessionModel(
      userId: 'user-1',
      email: 'anna@example.com',
      isAnonymous: false,
      sharedUser: null,
      isPro: false,
    ),
  );

  const listing = ListingModel(
    id: 'listing-1',
    title: 'Wózek dziecięcy 3w1',
    pricePln: 350,
    district: 'Śródmieście',
  );

  setUp(() {
    sessionRepository = _MockSessionRepository();
    listingRepository = _MockListingRepository();
    photoRepository = _MockListingPhotoRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    listingsController = StreamController<List<ListingModel>>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => listingRepository.watchUserListings(any()),
    ).thenAnswer((_) => listingsController.stream);
    when(() => photoRepository.deletePhotos(any())).thenAnswer((_) async {});
  });

  tearDown(() async {
    await sessionController.close();
    await listingsController.close();
  });

  MyListingsCubit buildCubit() =>
      MyListingsCubit(sessionRepository, listingRepository, photoRepository);

  Future<void> authenticate(MyListingsCubit cubit) async {
    sessionController.add(authenticatedStatus);
    await Future<void>.delayed(Duration.zero);
  }

  group('MyListingsCubit', () {
    blocTest<MyListingsCubit, MyListingsState>(
      'loads listings for an authenticated session',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        listingsController.add(const [listing]);
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        MyListingsState(isLoading: true),
        MyListingsState(isLoading: false, listings: [listing]),
      ],
    );

    blocTest<MyListingsCubit, MyListingsState>(
      'emits an error when the listings stream fails',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        listingsController.addError(Exception('network failed'));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        MyListingsState(isLoading: true),
        MyListingsState(isLoading: false, errorKey: 'network_error'),
      ],
    );

    blocTest<MyListingsCubit, MyListingsState>(
      'clears listings when the session signs out',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        listingsController.add(const [listing]);
        await Future<void>.delayed(Duration.zero);

        sessionController.add(const SessionStatusModel.unauthenticated());
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        MyListingsState(isLoading: true),
        MyListingsState(isLoading: false, listings: [listing]),
        MyListingsState(isLoading: false),
      ],
    );

    blocTest<MyListingsCubit, MyListingsState>(
      'retry re-subscribes to the listings stream',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        cubit.retry();
        await Future<void>.delayed(Duration.zero);
      },
      verify: (_) {
        verify(() => listingRepository.watchUserListings('user-1')).called(2);
      },
    );

    blocTest<MyListingsCubit, MyListingsState>(
      'ends a listing through the repository',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.endListing('listing-1'),
        ).thenAnswer((_) async {});
      },
      act: (cubit) => cubit.endListing('listing-1'),
      expect: () => const [
        MyListingsState(isLoading: true, isMutating: true),
        MyListingsState(isLoading: true),
      ],
      verify: (_) {
        verify(() => listingRepository.endListing('listing-1')).called(1);
      },
    );

    blocTest<MyListingsCubit, MyListingsState>(
      'refreshes a listing through the repository',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.refreshListing('listing-1'),
        ).thenAnswer((_) async {});
      },
      act: (cubit) => cubit.refreshListing('listing-1'),
      expect: () => const [
        MyListingsState(isLoading: true, isMutating: true),
        MyListingsState(isLoading: true),
      ],
      verify: (_) {
        verify(() => listingRepository.refreshListing('listing-1')).called(1);
      },
    );

    blocTest<MyListingsCubit, MyListingsState>(
      'deletes a listing through the repository',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.deleteListing('listing-1'),
        ).thenAnswer((_) async {});
      },
      act: (cubit) => cubit.deleteListing('listing-1'),
      expect: () => const [
        MyListingsState(isLoading: true, isMutating: true),
        MyListingsState(isLoading: true),
      ],
      verify: (_) {
        verify(() => listingRepository.deleteListing('listing-1')).called(1);
      },
    );

    blocTest<MyListingsCubit, MyListingsState>(
      'deletes listing photos after the listing is removed',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.deleteListing('listing-1'),
        ).thenAnswer((_) async {});
      },
      act: (cubit) => cubit.deleteListing(
        'listing-1',
        photoUrls: const ['https://cdn/object/public/bucket/user/1.jpg'],
      ),
      expect: () => const [
        MyListingsState(isLoading: true, isMutating: true),
        MyListingsState(isLoading: true),
      ],
      verify: (_) {
        verify(() => listingRepository.deleteListing('listing-1')).called(1);
        verify(
          () => photoRepository.deletePhotos(const [
            'https://cdn/object/public/bucket/user/1.jpg',
          ]),
        ).called(1);
      },
    );

    blocTest<MyListingsCubit, MyListingsState>(
      'keeps the delete successful when photo cleanup fails',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.deleteListing('listing-1'),
        ).thenAnswer((_) async {});
        when(
          () => photoRepository.deletePhotos(any()),
        ).thenAnswer((_) async => throw Exception('storage failed'));
      },
      act: (cubit) => cubit.deleteListing(
        'listing-1',
        photoUrls: const ['https://cdn/object/public/bucket/user/1.jpg'],
      ),
      verify: (cubit) {
        expect(cubit.state.actionErrorKey, isNull);
      },
    );

    blocTest<MyListingsCubit, MyListingsState>(
      'exposes an action error when ending fails',
      build: buildCubit,
      setUp: () {
        when(
          () => listingRepository.endListing('listing-1'),
        ).thenAnswer((_) async => throw Exception('network failed'));
      },
      act: (cubit) => cubit.endListing('listing-1'),
      expect: () => const [
        MyListingsState(isLoading: true, isMutating: true),
        MyListingsState(isLoading: true, actionErrorKey: 'network_error'),
      ],
    );
  });
}
