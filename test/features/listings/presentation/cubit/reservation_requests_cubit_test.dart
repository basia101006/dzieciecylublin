import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/listings/data/repositories/listing_engagement_repository.dart';
import 'package:myapp/features/listings/models/listing_reservation.dart';
import 'package:myapp/features/listings/presentation/cubit/reservation_requests_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockListingEngagementRepository extends Mock
    implements ListingEngagementRepository {}

void main() {
  late SessionRepository sessionRepository;
  late ListingEngagementRepository listingEngagementRepository;
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<List<ListingReservation>> requestsController;

  const authenticatedStatus = SessionStatusModel.authenticated(
    session: UserSessionModel(
      userId: 'seller-1',
      email: 'anna@example.com',
      isAnonymous: false,
      sharedUser: null,
      isPro: false,
    ),
  );

  const request = ListingReservation(
    id: 'reservation-1',
    listingId: 'listing-1',
    status: ReservationStatus.pending,
    reserverId: 'buyer-1',
    sellerId: 'seller-1',
    reserverName: 'Marta',
    listingTitle: 'Rower dziecięcy 16 cali',
    pricePln: 120,
    district: 'LSM',
    category: 'bikes',
  );

  setUpAll(() {
    registerFallbackValue(ReservationStatus.pending);
  });

  setUp(() {
    sessionRepository = _MockSessionRepository();
    listingEngagementRepository = _MockListingEngagementRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    requestsController = StreamController<List<ListingReservation>>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => listingEngagementRepository.watchReservationsForSeller(any()),
    ).thenAnswer((_) => requestsController.stream);
  });

  tearDown(() async {
    await sessionController.close();
    await requestsController.close();
  });

  ReservationRequestsCubit buildCubit() =>
      ReservationRequestsCubit(sessionRepository, listingEngagementRepository);

  Future<void> authenticate() async {
    sessionController.add(authenticatedStatus);
    await Future<void>.delayed(Duration.zero);
  }

  group('ReservationRequestsCubit', () {
    blocTest<ReservationRequestsCubit, ReservationRequestsState>(
      'loads reservation requests for an authenticated seller',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        requestsController.add(const [request]);
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        ReservationRequestsState(isLoading: true),
        ReservationRequestsState(isLoading: false, requests: [request]),
      ],
    );

    blocTest<ReservationRequestsCubit, ReservationRequestsState>(
      'emits an error when the requests stream fails',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        requestsController.addError(Exception('network failed'));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        ReservationRequestsState(isLoading: true),
        ReservationRequestsState(isLoading: false, errorKey: 'network_error'),
      ],
    );

    blocTest<ReservationRequestsCubit, ReservationRequestsState>(
      'clears requests when the session signs out',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        requestsController.add(const [request]);
        await Future<void>.delayed(Duration.zero);

        sessionController.add(const SessionStatusModel.unauthenticated());
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        ReservationRequestsState(isLoading: true),
        ReservationRequestsState(isLoading: false, requests: [request]),
        ReservationRequestsState(isLoading: false),
      ],
    );

    blocTest<ReservationRequestsCubit, ReservationRequestsState>(
      'retry re-subscribes to the requests stream',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        cubit.retry();
        await Future<void>.delayed(Duration.zero);
      },
      verify: (_) {
        verify(
          () => listingEngagementRepository.watchReservationsForSeller(
            'seller-1',
          ),
        ).called(2);
      },
    );

    blocTest<ReservationRequestsCubit, ReservationRequestsState>(
      'accepts a request through the repository',
      build: buildCubit,
      setUp: () {
        when(
          () => listingEngagementRepository.respondReservation(
            reservationId: 'reservation-1',
            status: ReservationStatus.accepted,
          ),
        ).thenAnswer((_) async {});
      },
      act: (cubit) async {
        await authenticate();
        final responded = await cubit.respond(
          'reservation-1',
          ReservationStatus.accepted,
        );
        expect(responded, isTrue);
      },
      expect: () => const [
        ReservationRequestsState(isLoading: true),
        ReservationRequestsState(isLoading: true, isMutating: true),
        ReservationRequestsState(isLoading: true),
      ],
      verify: (cubit) {
        verify(
          () => listingEngagementRepository.respondReservation(
            reservationId: 'reservation-1',
            status: ReservationStatus.accepted,
          ),
        ).called(1);
        expect(cubit.state.actionErrorKey, isNull);
      },
    );

    blocTest<ReservationRequestsCubit, ReservationRequestsState>(
      'returns false without an authenticated session',
      build: buildCubit,
      act: (cubit) async {
        final responded = await cubit.respond(
          'reservation-1',
          ReservationStatus.rejected,
        );
        expect(responded, isFalse);
      },
      expect: () => const [
        ReservationRequestsState(
          isLoading: true,
          actionErrorKey: 'reservation_session_missing',
        ),
      ],
    );

    blocTest<ReservationRequestsCubit, ReservationRequestsState>(
      'exposes an action error when responding fails',
      build: buildCubit,
      setUp: () {
        when(
          () => listingEngagementRepository.respondReservation(
            reservationId: any(named: 'reservationId'),
            status: any(named: 'status'),
          ),
        ).thenAnswer((_) async => throw Exception('network failed'));
      },
      act: (cubit) async {
        await authenticate();
        final responded = await cubit.respond(
          'reservation-1',
          ReservationStatus.rejected,
        );
        expect(responded, isFalse);
      },
      expect: () => const [
        ReservationRequestsState(isLoading: true),
        ReservationRequestsState(isLoading: true, isMutating: true),
        ReservationRequestsState(
          isLoading: true,
          actionErrorKey: 'network_error',
        ),
      ],
    );

    blocTest<ReservationRequestsCubit, ReservationRequestsState>(
      'clears the action error',
      build: buildCubit,
      act: (cubit) async {
        await cubit.respond('reservation-1', ReservationStatus.accepted);
        cubit.clearActionError();
      },
      expect: () => const [
        ReservationRequestsState(
          isLoading: true,
          actionErrorKey: 'reservation_session_missing',
        ),
        ReservationRequestsState(isLoading: true),
      ],
    );
  });
}
