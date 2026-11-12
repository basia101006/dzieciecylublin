import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/moderation/data/repositories/moderation_repository.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/chat/data/repositories/conversation_repository.dart';
import 'package:myapp/features/chat/models/conversation_model.dart';
import 'package:myapp/features/chat/presentation/cubit/chat_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockConversationRepository extends Mock
    implements ConversationRepository {}

class _MockModerationRepository extends Mock implements ModerationRepository {}

void main() {
  late SessionRepository sessionRepository;
  late ConversationRepository conversationRepository;
  late ModerationRepository moderationRepository;
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<List<ConversationModel>> conversationsController;
  late StreamController<Set<String>> blockedUsersController;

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
    id: 'conversation-1',
    peerName: 'Marta',
    listingTitle: 'Wózek dziecięcy 3w1',
    lastMessage: 'Czy wózek jest jeszcze dostępny?',
    lastMessageAt: DateTime(2026, 10, 28, 12),
    unreadCount: 2,
  );

  setUp(() {
    sessionRepository = _MockSessionRepository();
    conversationRepository = _MockConversationRepository();
    moderationRepository = _MockModerationRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    conversationsController =
        StreamController<List<ConversationModel>>.broadcast();
    blockedUsersController = StreamController<Set<String>>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => conversationRepository.watchConversations(any()),
    ).thenAnswer((_) => conversationsController.stream);
    when(
      () => moderationRepository.watchBlockedUserIds(any()),
    ).thenAnswer((_) => blockedUsersController.stream);
  });

  tearDown(() async {
    await sessionController.close();
    await conversationsController.close();
    await blockedUsersController.close();
  });

  ChatCubit buildCubit() => ChatCubit(
    sessionRepository,
    conversationRepository,
    moderationRepository,
  );

  Future<void> authenticate(ChatCubit cubit) async {
    sessionController.add(authenticatedStatus);
    await Future<void>.delayed(Duration.zero);
  }

  group('ChatCubit', () {
    blocTest<ChatCubit, ChatState>(
      'loads conversations for an authenticated session',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        conversationsController.add([conversation]);
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => [
        const ChatState(userId: 'user-1'),
        ChatState(
          isLoading: false,
          userId: 'user-1',
          conversations: [conversation],
        ),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'emits an error when the conversations stream fails',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        conversationsController.addError(Exception('network failed'));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        ChatState(userId: 'user-1'),
        ChatState(
          isLoading: false,
          userId: 'user-1',
          errorKey: 'network_error',
        ),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'clears conversations when the session signs out',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        conversationsController.add([conversation]);
        await Future<void>.delayed(Duration.zero);

        sessionController.add(const SessionStatusModel.unauthenticated());
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => [
        const ChatState(userId: 'user-1'),
        ChatState(
          isLoading: false,
          userId: 'user-1',
          conversations: [conversation],
        ),
        const ChatState(isLoading: false),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'tracks blocked users so the UI can hide their conversations',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        blockedUsersController.add({'blocked-1'});
        await Future<void>.delayed(Duration.zero);
      },
      skip: 1,
      expect: () => [
        const ChatState(userId: 'user-1', blockedUserIds: {'blocked-1'}),
      ],
    );

    blocTest<ChatCubit, ChatState>(
      'retry re-subscribes to the conversations stream',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        cubit.retry();
        await Future<void>.delayed(Duration.zero);
      },
      verify: (_) {
        verify(
          () => conversationRepository.watchConversations('user-1'),
        ).called(2);
      },
    );
  });
}
