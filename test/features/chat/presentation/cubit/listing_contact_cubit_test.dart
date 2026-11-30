import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/chat/data/repositories/conversation_repository.dart';
import 'package:myapp/features/chat/presentation/cubit/listing_contact_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

void main() {
  late SessionRepository sessionRepository;
  late ConversationRepository conversationRepository;

  const authenticatedStatus = SessionStatusModel.authenticated(
    session: UserSessionModel(
      userId: 'buyer-1',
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

  setUp(() {
    sessionRepository = _MockSessionRepository();
    conversationRepository = _MockConversationRepository();
    when(() => sessionRepository.current).thenReturn(authenticatedStatus);
    when(
      () => conversationRepository.sendMessage(
        buyerId: any(named: 'buyerId'),
        sellerId: any(named: 'sellerId'),
        listingId: any(named: 'listingId'),
        listingTitle: any(named: 'listingTitle'),
        message: any(named: 'message'),
      ),
    ).thenAnswer((_) async {});
  });

  ListingContactCubit buildCubit() =>
      ListingContactCubit(sessionRepository, conversationRepository);

  Future<void> send(ListingContactCubit cubit) {
    return cubit.sendBuyNowMessage(
      sellerId: 'seller-1',
      listingId: 'listing-1',
      listingTitle: 'Wózek dziecięcy 3w1',
      message: 'Witam, proszę o kontakt.',
    );
  }

  group('ListingContactCubit', () {
    blocTest<ListingContactCubit, ListingContactState>(
      'sends the buy-now message for the current buyer',
      build: buildCubit,
      act: send,
      expect: () => const [
        ListingContactState(isSending: true),
        ListingContactState(isSent: true),
      ],
      verify: (_) {
        verify(
          () => conversationRepository.sendMessage(
            buyerId: 'buyer-1',
            sellerId: 'seller-1',
            listingId: 'listing-1',
            listingTitle: 'Wózek dziecięcy 3w1',
            message: 'Witam, proszę o kontakt.',
          ),
        ).called(1);
      },
    );

    blocTest<ListingContactCubit, ListingContactState>(
      'rejects buying from your own listing',
      build: buildCubit,
      act: (cubit) => cubit.sendBuyNowMessage(
        sellerId: 'buyer-1',
        listingId: 'listing-1',
        listingTitle: 'Wózek dziecięcy 3w1',
        message: 'Witam, proszę o kontakt.',
      ),
      expect: () => const [
        ListingContactState(errorKey: 'listing_contact_own_listing'),
      ],
      verify: (_) {
        verifyNever(
          () => conversationRepository.sendMessage(
            buyerId: any(named: 'buyerId'),
            sellerId: any(named: 'sellerId'),
            listingId: any(named: 'listingId'),
            listingTitle: any(named: 'listingTitle'),
            message: any(named: 'message'),
          ),
        );
      },
    );

    blocTest<ListingContactCubit, ListingContactState>(
      'requires an authenticated session',
      build: buildCubit,
      setUp: () {
        when(
          () => sessionRepository.current,
        ).thenReturn(const SessionStatusModel.unauthenticated());
      },
      act: send,
      expect: () => const [
        ListingContactState(errorKey: 'listing_contact_session_missing'),
      ],
    );

    blocTest<ListingContactCubit, ListingContactState>(
      'blocks buy-now messages for guests',
      build: buildCubit,
      setUp: () {
        when(() => sessionRepository.current).thenReturn(guestStatus);
      },
      act: send,
      expect: () => const [
        ListingContactState(errorKey: 'guest_action_requires_account'),
      ],
      verify: (_) {
        verifyNever(
          () => conversationRepository.sendMessage(
            buyerId: any(named: 'buyerId'),
            sellerId: any(named: 'sellerId'),
            listingId: any(named: 'listingId'),
            listingTitle: any(named: 'listingTitle'),
            message: any(named: 'message'),
          ),
        );
      },
    );

    blocTest<ListingContactCubit, ListingContactState>(
      'emits an error when sending fails',
      build: buildCubit,
      setUp: () {
        when(
          () => conversationRepository.sendMessage(
            buyerId: any(named: 'buyerId'),
            sellerId: any(named: 'sellerId'),
            listingId: any(named: 'listingId'),
            listingTitle: any(named: 'listingTitle'),
            message: any(named: 'message'),
          ),
        ).thenThrow(Exception('network failed'));
      },
      act: send,
      expect: () => const [
        ListingContactState(isSending: true),
        ListingContactState(errorKey: 'network_error'),
      ],
    );

    blocTest<ListingContactCubit, ListingContactState>(
      'ignores a second tap while the first message is in flight',
      build: buildCubit,
      setUp: () {
        final completer = Completer<void>();
        when(
          () => conversationRepository.sendMessage(
            buyerId: any(named: 'buyerId'),
            sellerId: any(named: 'sellerId'),
            listingId: any(named: 'listingId'),
            listingTitle: any(named: 'listingTitle'),
            message: any(named: 'message'),
          ),
        ).thenAnswer((_) => completer.future);
      },
      act: (cubit) async {
        final first = send(cubit);
        final second = send(cubit);
        await second;
        await first.timeout(const Duration(milliseconds: 50), onTimeout: () {});
      },
      expect: () => const [ListingContactState(isSending: true)],
      verify: (_) {
        verify(
          () => conversationRepository.sendMessage(
            buyerId: any(named: 'buyerId'),
            sellerId: any(named: 'sellerId'),
            listingId: any(named: 'listingId'),
            listingTitle: any(named: 'listingTitle'),
            message: any(named: 'message'),
          ),
        ).called(1);
      },
    );
  });
}
