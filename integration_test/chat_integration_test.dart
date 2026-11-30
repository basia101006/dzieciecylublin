import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/presentation/cubit/session_cubit.dart';
import 'package:myapp/core/di/injection.dart';
import 'package:myapp/features/chat/models/chat_message_model.dart';
import 'package:myapp/features/chat/models/conversation_model.dart';
import 'package:myapp/features/chat/presentation/cubit/chat_thread_cubit.dart';
import 'package:myapp/features/chat/presentation/ui/chat_thread_screen.dart';
import 'package:rxdart/rxdart.dart';

import 'support/test_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late MockSessionRepository sessionRepository;
  late MockConversationRepository conversationRepository;
  late BehaviorSubject<SessionStatusModel> sessionSubject;
  late BehaviorSubject<List<ChatMessageModel>> messagesSubject;

  final conversation = ConversationModel(
    id: 'c1',
    peerName: 'Anna',
    listingTitle: 'Rower dziecięcy',
    lastMessage: '',
    lastMessageAt: DateTime(2026, 1, 1),
  );

  setUpAll(() {
    registerIntegrationTestFallbacks();
  });

  setUp(() async {
    await resetAppGetIt();
    sessionRepository = MockSessionRepository();
    conversationRepository = MockConversationRepository();
    sessionSubject = BehaviorSubject<SessionStatusModel>.seeded(
      testAuthenticatedStatus(),
    );
    messagesSubject = BehaviorSubject<List<ChatMessageModel>>.seeded(
      const <ChatMessageModel>[],
    );

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionSubject.stream);
    when(
      () => sessionRepository.current,
    ).thenReturn(testAuthenticatedStatus());
    when(() => sessionRepository.refresh()).thenAnswer((_) async {});
    when(
      () => conversationRepository.watchMessages(any()),
    ).thenAnswer((_) => messagesSubject.stream);
    when(
      () => conversationRepository.markConversationRead(
        conversationId: any(named: 'conversationId'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async {});

    final sessionCubit = SessionCubit(sessionRepository);
    getIt.registerSingleton<SessionCubit>(sessionCubit);
    getIt.registerFactoryParam<ChatThreadCubit, String, void>(
      (conversationId, _) => ChatThreadCubit(
        conversationId,
        sessionRepository,
        conversationRepository,
      ),
    );
  });

  tearDown(() async {
    await messagesSubject.close();
    await sessionSubject.close();
    await resetAppGetIt();
  });

  testWidgets(
    'chat thread sends a message and renders the new bubble reactively',
    (tester) async {
      when(
        () => conversationRepository.sendMessageToConversation(
          conversationId: 'c1',
          senderId: 'user-1',
          message: 'Cześć, czy rower jest dostępny?',
        ),
      ).thenAnswer((_) async {
        messagesSubject.add([
          ChatMessageModel(
            id: 'm1',
            conversationId: 'c1',
            senderId: 'user-1',
            body: 'Cześć, czy rower jest dostępny?',
            createdAt: DateTime(2026, 1, 1, 12),
          ),
        ]);
      });

      await tester.pumpWidget(
        wrapWithTestApp(home: ChatThreadScreen(conversation: conversation)),
      );
      await pumpFrames(tester);

      expect(find.byKey(const ValueKey('chat-thread-empty')), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('chat-input')),
        'Cześć, czy rower jest dostępny?',
      );
      await pumpFrames(tester);
      await tester.tap(find.byKey(const ValueKey('chat-send')));
      await pumpFrames(tester);

      verify(
        () => conversationRepository.sendMessageToConversation(
          conversationId: 'c1',
          senderId: 'user-1',
          message: 'Cześć, czy rower jest dostępny?',
        ),
      ).called(1);
      expect(
        find.text('Cześć, czy rower jest dostępny?'),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('chat-thread-empty')), findsNothing);
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );
}
