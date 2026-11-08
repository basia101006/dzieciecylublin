import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/chat/data/repositories/conversation_repository.dart';
import 'package:myapp/features/chat/models/chat_message_model.dart';
import 'package:myapp/features/chat/presentation/cubit/chat_thread_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

const _authenticatedStatus = SessionStatusModel.authenticated(
  session: UserSessionModel(
    userId: 'user-1',
    email: 'anna@example.com',
    isAnonymous: false,
    sharedUser: null,
    isPro: false,
  ),
);

final _message = ChatMessageModel(
  id: 'message-1',
  conversationId: 'conversation-1',
  senderId: 'seller-1',
  body: 'Tak, jest dostępny.',
  createdAt: DateTime(2026, 1, 1, 12),
);

void main() {
  late SessionRepository sessionRepository;
  late ConversationRepository conversationRepository;

  setUp(() {
    sessionRepository = _MockSessionRepository();
    conversationRepository = _MockConversationRepository();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => Stream.value(_authenticatedStatus));
    when(
      () => conversationRepository.watchMessages('conversation-1'),
    ).thenAnswer((_) => Stream.value([_message]));
    when(
      () => conversationRepository.markConversationRead(
        conversationId: any(named: 'conversationId'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async {});
  });

  ChatThreadCubit buildCubit() => ChatThreadCubit(
    'conversation-1',
    sessionRepository,
    conversationRepository,
  );

  group('ChatThreadCubit', () {
    blocTest<ChatThreadCubit, ChatThreadState>(
      'loads messages for the signed-in user',
      build: buildCubit,
      act: (cubit) async {
        await cubit.stream.firstWhere(
          (state) => !state.isLoading && state.messages.isNotEmpty,
        );
      },
      verify: (cubit) {
        expect(cubit.state.userId, 'user-1');
        expect(cubit.state.messages, hasLength(1));
        expect(cubit.state.messages.single.body, 'Tak, jest dostępny.');
      },
    );

    blocTest<ChatThreadCubit, ChatThreadState>(
      'sendMessage stores the message as the current user',
      build: buildCubit,
      setUp: () {
        when(
          () => conversationRepository.sendMessageToConversation(
            conversationId: any(named: 'conversationId'),
            senderId: any(named: 'senderId'),
            message: any(named: 'message'),
          ),
        ).thenAnswer((_) async {});
      },
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        final sent = await cubit.sendMessage('  Cześć!  ');
        expect(sent, isTrue);
      },
      verify: (cubit) {
        expect(cubit.state.isSending, isFalse);
        expect(cubit.state.sendErrorKey, isNull);
        verify(
          () => conversationRepository.sendMessageToConversation(
            conversationId: 'conversation-1',
            senderId: 'user-1',
            message: 'Cześć!',
          ),
        ).called(1);
      },
    );

    blocTest<ChatThreadCubit, ChatThreadState>(
      'sendMessage ignores an empty message',
      build: buildCubit,
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        final sent = await cubit.sendMessage('   ');
        expect(sent, isFalse);
      },
      verify: (cubit) {
        verifyNever(
          () => conversationRepository.sendMessageToConversation(
            conversationId: any(named: 'conversationId'),
            senderId: any(named: 'senderId'),
            message: any(named: 'message'),
          ),
        );
      },
    );

    blocTest<ChatThreadCubit, ChatThreadState>(
      'sendMessage surfaces repository errors',
      build: buildCubit,
      setUp: () {
        when(
          () => conversationRepository.sendMessageToConversation(
            conversationId: any(named: 'conversationId'),
            senderId: any(named: 'senderId'),
            message: any(named: 'message'),
          ),
        ).thenAnswer((_) async {
          throw Exception('network failed');
        });
      },
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        await cubit.sendMessage('Cześć!');
      },
      verify: (cubit) {
        expect(cubit.state.isSending, isFalse);
        expect(cubit.state.sendErrorKey, 'network_error');
      },
    );
  });
}
