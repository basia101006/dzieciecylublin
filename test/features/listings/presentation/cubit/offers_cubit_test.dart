import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/listings/data/repositories/offer_repository.dart';
import 'package:myapp/features/listings/models/offer_model.dart';
import 'package:myapp/features/listings/presentation/cubit/offers_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockOfferRepository extends Mock implements OfferRepository {}

void main() {
  late SessionRepository sessionRepository;
  late OfferRepository offerRepository;
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<List<OfferModel>> offersController;

  const authenticatedStatus = SessionStatusModel.authenticated(
    session: UserSessionModel(
      userId: 'user-1',
      email: 'anna@example.com',
      isAnonymous: false,
      sharedUser: null,
      isPro: false,
    ),
  );

  const offer = OfferModel(
    id: 'offer-1',
    wantedListingId: 'wanted-1',
    buyerId: 'user-1',
    sellerId: 'seller-1',
    title: 'Wózek dziecięcy 3w1',
    pricePln: 350,
    district: 'Śródmieście',
    category: 'children',
    photoUrls: ['https://cdn/photo.jpg'],
  );

  setUpAll(() {
    registerFallbackValue(OfferStatus.pending);
  });

  setUp(() {
    sessionRepository = _MockSessionRepository();
    offerRepository = _MockOfferRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    offersController = StreamController<List<OfferModel>>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => offerRepository.watchReceivedOffers(any()),
    ).thenAnswer((_) => offersController.stream);
  });

  tearDown(() async {
    await sessionController.close();
    await offersController.close();
  });

  OffersCubit buildCubit() => OffersCubit(sessionRepository, offerRepository);

  Future<void> authenticate(OffersCubit cubit) async {
    sessionController.add(authenticatedStatus);
    await Future<void>.delayed(Duration.zero);
  }

  group('OffersCubit', () {
    blocTest<OffersCubit, OffersState>(
      'loads received offers for an authenticated session',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        offersController.add(const [offer]);
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        OffersState(isLoading: true),
        OffersState(isLoading: false, offers: [offer]),
      ],
    );

    blocTest<OffersCubit, OffersState>(
      'emits an error when the offers stream fails',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        offersController.addError(Exception('network failed'));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        OffersState(isLoading: true),
        OffersState(isLoading: false, errorKey: 'network_error'),
      ],
    );

    blocTest<OffersCubit, OffersState>(
      'clears offers when the session signs out',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        offersController.add(const [offer]);
        await Future<void>.delayed(Duration.zero);

        sessionController.add(const SessionStatusModel.unauthenticated());
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        OffersState(isLoading: true),
        OffersState(isLoading: false, offers: [offer]),
        OffersState(isLoading: false),
      ],
    );

    blocTest<OffersCubit, OffersState>(
      'retry re-subscribes to the offers stream',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        cubit.retry();
        await Future<void>.delayed(Duration.zero);
      },
      verify: (_) {
        verify(() => offerRepository.watchReceivedOffers('user-1')).called(2);
      },
    );

    blocTest<OffersCubit, OffersState>(
      'accepts an offer through the repository',
      build: buildCubit,
      setUp: () {
        when(
          () => offerRepository.respondOffer(
            userId: 'user-1',
            offerId: 'offer-1',
            status: OfferStatus.accepted,
          ),
        ).thenAnswer((_) async {});
      },
      act: (cubit) async {
        await authenticate(cubit);
        final responded = await cubit.respond('offer-1', OfferStatus.accepted);
        expect(responded, isTrue);
      },
      expect: () => const [
        OffersState(isLoading: true),
        OffersState(isLoading: true, isMutating: true),
        OffersState(isLoading: true),
      ],
      verify: (cubit) {
        verify(
          () => offerRepository.respondOffer(
            userId: 'user-1',
            offerId: 'offer-1',
            status: OfferStatus.accepted,
          ),
        ).called(1);
        expect(cubit.state.actionErrorKey, isNull);
      },
    );

    blocTest<OffersCubit, OffersState>(
      'returns false without an authenticated session',
      build: buildCubit,
      act: (cubit) async {
        final responded = await cubit.respond('offer-1', OfferStatus.rejected);
        expect(responded, isFalse);
      },
      expect: () => const [
        OffersState(isLoading: true, actionErrorKey: 'offer_session_missing'),
      ],
    );

    blocTest<OffersCubit, OffersState>(
      'exposes an action error when responding fails',
      build: buildCubit,
      setUp: () {
        when(
          () => offerRepository.respondOffer(
            userId: any(named: 'userId'),
            offerId: any(named: 'offerId'),
            status: any(named: 'status'),
          ),
        ).thenAnswer((_) async => throw Exception('network failed'));
      },
      act: (cubit) async {
        await authenticate(cubit);
        final responded = await cubit.respond('offer-1', OfferStatus.rejected);
        expect(responded, isFalse);
      },
      expect: () => const [
        OffersState(isLoading: true),
        OffersState(isLoading: true, isMutating: true),
        OffersState(isLoading: true, actionErrorKey: 'network_error'),
      ],
    );

    blocTest<OffersCubit, OffersState>(
      'clears the action error',
      build: buildCubit,
      act: (cubit) async {
        await cubit.respond('offer-1', OfferStatus.accepted);
        cubit.clearActionError();
      },
      expect: () => const [
        OffersState(isLoading: true, actionErrorKey: 'offer_session_missing'),
        OffersState(isLoading: true),
      ],
    );
  });
}
