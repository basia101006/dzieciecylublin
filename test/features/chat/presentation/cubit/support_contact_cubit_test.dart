import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/chat/data/repositories/conversation_repository.dart';
import 'package:myapp/features/chat/models/conversation_model.dart';
import 'package:myapp/features/chat/presentation/cubit/support_contact_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

void main() {
  late SessionRepository sessionRepository;
  late ConversationRepository conversationRepository;
  late Completer<({ConversationModel conversation, String peerId})>
  completer;

  const authenticatedStatus = SessionStatusModel.authenticated(
    session: UserSessionModel(
      userId: 'user-1',
      email: 'anna@example.com',
      isAnonymous: false,
      sharedUser: null,
      isPro: false,
    ),
  );

  final conversation = ConversationModel(
    id: 'support-1',
    peerName: 'Basia',
    listingTitle: '',
    lastMessage: '',
    lastMessageAt: DateTime(2026),
    buyerId: 'user-1',
    sellerId: 'admin-1',
  );

  setUp(() {
    sessionRepository = _MockSessionRepository();
    conversationRepository = _MockConversationRepository();
    when(() => sessionRepository.current).thenReturn(authenticatedStatus);
  });

  SupportContactCubit buildCubit() =>
      SupportContactCubit(sessionRepository, conversationRepository);

  group('SupportContactCubit', () {
    blocTest<SupportContactCubit, SupportContactState>(
      'opens the support conversation',
      build: buildCubit,
      setUp: () {
        when(
          () => conversationRepository.openSupportConversation('user-1'),
        ).thenAnswer(
          (_) async => (conversation: conversation, peerId: 'admin-1'),
        );
      },
      act: (cubit) async {
        final result = await cubit.open();
        expect(result?.conversation, conversation);
        expect(result?.peerId, 'admin-1');
      },
      expect: () => const [
        SupportContactState(isOpening: true),
        SupportContactState(),
      ],
    );

    blocTest<SupportContactCubit, SupportContactState>(
      'reports a missing session without calling the repository',
      build: buildCubit,
      setUp: () {
        when(
          () => sessionRepository.current,
        ).thenReturn(const SessionStatusModel.unauthenticated());
      },
      act: (cubit) async {
        final result = await cubit.open();
        expect(result, isNull);
      },
      expect: () => const [
        SupportContactState(errorKey: 'support_session_missing'),
      ],
      verify: (_) {
        verifyNever(
          () => conversationRepository.openSupportConversation(any()),
        );
      },
    );

    blocTest<SupportContactCubit, SupportContactState>(
      'exposes an error when the conversation cannot be opened',
      build: buildCubit,
      setUp: () {
        when(
          () => conversationRepository.openSupportConversation('user-1'),
        ).thenAnswer((_) async => throw Exception('network failed'));
      },
      act: (cubit) async {
        final result = await cubit.open();
        expect(result, isNull);
      },
      expect: () => const [
        SupportContactState(isOpening: true),
        SupportContactState(errorKey: 'network_error'),
      ],
    );

    blocTest<SupportContactCubit, SupportContactState>(
      'ignores a second tap while the first request is running',
      build: buildCubit,
      setUp: () {
        completer =
            Completer<({ConversationModel conversation, String peerId})>();
        when(
          () => conversationRepository.openSupportConversation('user-1'),
        ).thenAnswer((_) => completer.future);
      },
      act: (cubit) async {
        final first = cubit.open();
        final second = await cubit.open();
        expect(second, isNull);
        expect(cubit.state.isOpening, isTrue);
        completer.complete(
          (conversation: conversation, peerId: 'admin-1'),
        );
        await first;
      },
      expect: () => const [
        SupportContactState(isOpening: true),
        SupportContactState(),
      ],
    );
  });
}
