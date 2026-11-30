import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/listings/data/repositories/purchase_repository.dart';
import 'package:myapp/features/listings/models/listing_model.dart';
import 'package:myapp/features/listings/models/purchase_model.dart';
import 'package:myapp/features/listings/presentation/cubit/purchases_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockPurchaseRepository extends Mock implements PurchaseRepository {}

void main() {
  late SessionRepository sessionRepository;
  late PurchaseRepository purchaseRepository;
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<List<PurchaseModel>> purchasesController;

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

  const purchase = PurchaseModel(
    id: 'purchase-1',
    listingId: 'listing-1',
    sellerId: 'seller-1',
    title: 'Wózek dziecięcy 3w1',
    pricePln: 350,
    photoUrl: 'https://cdn/photo.jpg',
    district: 'Śródmieście',
    category: 'children',
  );

  const listing = ListingModel(
    id: 'listing-1',
    title: 'Wózek dziecięcy 3w1',
    pricePln: 350,
    district: 'Śródmieście',
    category: 'children',
    sellerId: 'seller-1',
    photoUrls: ['https://cdn/photo.jpg'],
  );

  setUp(() {
    sessionRepository = _MockSessionRepository();
    purchaseRepository = _MockPurchaseRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    purchasesController = StreamController<List<PurchaseModel>>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => purchaseRepository.watchPurchases(any()),
    ).thenAnswer((_) => purchasesController.stream);
  });

  tearDown(() async {
    await sessionController.close();
    await purchasesController.close();
  });

  PurchasesCubit buildCubit() =>
      PurchasesCubit(sessionRepository, purchaseRepository);

  Future<void> authenticate(PurchasesCubit cubit) async {
    sessionController.add(authenticatedStatus);
    await Future<void>.delayed(Duration.zero);
  }

  group('PurchasesCubit', () {
    blocTest<PurchasesCubit, PurchasesState>(
      'loads purchases for an authenticated session',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        purchasesController.add(const [purchase]);
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        PurchasesState(isLoading: true),
        PurchasesState(isLoading: false, purchases: [purchase]),
      ],
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'emits an error when the purchases stream fails',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        purchasesController.addError(Exception('network failed'));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        PurchasesState(isLoading: true),
        PurchasesState(isLoading: false, errorKey: 'network_error'),
      ],
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'clears purchases when the session signs out',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        purchasesController.add(const [purchase]);
        await Future<void>.delayed(Duration.zero);

        sessionController.add(const SessionStatusModel.unauthenticated());
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        PurchasesState(isLoading: true),
        PurchasesState(isLoading: false, purchases: [purchase]),
        PurchasesState(isLoading: false),
      ],
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'retry re-subscribes to the purchases stream',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        cubit.retry();
        await Future<void>.delayed(Duration.zero);
      },
      verify: (_) {
        verify(() => purchaseRepository.watchPurchases('user-1')).called(2);
      },
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'records the purchase with the listing snapshot',
      build: buildCubit,
      setUp: () {
        when(
          () => purchaseRepository.purchaseListing(
            'user-1',
            'listing-1',
            title: 'Wózek dziecięcy 3w1',
            pricePln: 350,
            photoUrl: 'https://cdn/photo.jpg',
            district: 'Śródmieście',
            category: 'children',
          ),
        ).thenAnswer((_) async {});
      },
      act: (cubit) async {
        await authenticate(cubit);
        await cubit.purchaseListing(listing);
      },
      expect: () => const [
        PurchasesState(isLoading: true),
        PurchasesState(isLoading: true, isMutating: true),
        PurchasesState(isLoading: true),
      ],
      verify: (cubit) {
        verify(
          () => purchaseRepository.purchaseListing(
            'user-1',
            'listing-1',
            title: 'Wózek dziecięcy 3w1',
            pricePln: 350,
            photoUrl: 'https://cdn/photo.jpg',
            district: 'Śródmieście',
            category: 'children',
          ),
        ).called(1);
        expect(cubit.state.actionErrorKey, isNull);
      },
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'returns false without an authenticated session',
      build: buildCubit,
      act: (cubit) async {
        final purchased = await cubit.purchaseListing(listing);
        expect(purchased, isFalse);
      },
      expect: () => const [
        PurchasesState(actionErrorKey: 'purchase_session_missing'),
      ],
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'blocks purchases for guests',
      build: buildCubit,
      act: (cubit) async {
        sessionController.add(guestStatus);
        await Future<void>.delayed(Duration.zero);
        final purchased = await cubit.purchaseListing(listing);
        expect(purchased, isFalse);
      },
      verify: (cubit) {
        expect(cubit.state.actionErrorKey, 'guest_action_requires_account');
        verifyNever(
          () => purchaseRepository.purchaseListing(
            any(),
            any(),
            title: any(named: 'title'),
            pricePln: any(named: 'pricePln'),
            photoUrl: any(named: 'photoUrl'),
            district: any(named: 'district'),
            category: any(named: 'category'),
          ),
        );
      },
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'exposes an action error when the purchase fails',
      build: buildCubit,
      setUp: () {
        when(
          () => purchaseRepository.purchaseListing(
            any(),
            any(),
            title: any(named: 'title'),
            pricePln: any(named: 'pricePln'),
            photoUrl: any(named: 'photoUrl'),
            district: any(named: 'district'),
            category: any(named: 'category'),
          ),
        ).thenAnswer((_) async => throw Exception('network failed'));
      },
      act: (cubit) async {
        await authenticate(cubit);
        final purchased = await cubit.purchaseListing(listing);
        expect(purchased, isFalse);
      },
      expect: () => const [
        PurchasesState(isLoading: true),
        PurchasesState(isLoading: true, isMutating: true),
        PurchasesState(isLoading: true, actionErrorKey: 'network_error'),
      ],
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'cancels a purchase through the repository',
      build: buildCubit,
      setUp: () {
        when(
          () => purchaseRepository.cancelPurchase('user-1', 'listing-1'),
        ).thenAnswer((_) async {});
      },
      act: (cubit) async {
        await authenticate(cubit);
        await cubit.cancelPurchase('listing-1');
      },
      expect: () => const [
        PurchasesState(isLoading: true),
        PurchasesState(isLoading: true, isMutating: true),
        PurchasesState(isLoading: true),
      ],
      verify: (_) {
        verify(
          () => purchaseRepository.cancelPurchase('user-1', 'listing-1'),
        ).called(1);
      },
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'marks a purchase as received',
      build: buildCubit,
      setUp: () {
        when(
          () => purchaseRepository.markReceived('user-1', 'listing-1'),
        ).thenAnswer((_) async {});
      },
      act: (cubit) async {
        await authenticate(cubit);
        await cubit.markReceived('listing-1');
      },
      verify: (_) {
        verify(
          () => purchaseRepository.markReceived('user-1', 'listing-1'),
        ).called(1);
      },
    );

    blocTest<PurchasesCubit, PurchasesState>(
      'exposes an action error when cancelling fails',
      build: buildCubit,
      setUp: () {
        when(
          () => purchaseRepository.cancelPurchase(any(), any()),
        ).thenAnswer((_) async => throw Exception('network failed'));
      },
      act: (cubit) async {
        await authenticate(cubit);
        await cubit.cancelPurchase('listing-1');
      },
      verify: (cubit) {
        expect(cubit.state.actionErrorKey, 'network_error');
      },
    );
  });
}
