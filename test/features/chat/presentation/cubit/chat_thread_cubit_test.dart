import 'dart:typed_data';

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

const _guestStatus = SessionStatusModel.authenticated(
  session: UserSessionModel(
    userId: 'guest-1',
    email: null,
    isAnonymous: true,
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
  setUpAll(() => registerFallbackValue(Uint8List(0)));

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
    when(
      () => conversationRepository.sendMessageToConversation(
        conversationId: any(named: 'conversationId'),
        senderId: any(named: 'senderId'),
        message: any(named: 'message'),
        attachmentPath: any(named: 'attachmentPath'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => conversationRepository.uploadAttachment(
        userId: any(named: 'userId'),
        conversationId: any(named: 'conversationId'),
        bytes: any(named: 'bytes'),
        fileExtension: any(named: 'fileExtension'),
      ),
    ).thenAnswer((_) async => 'user-1/conversation-1/photo.jpg');
    when(
      () => conversationRepository.deleteConversation(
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
      'blocks guests from sending messages',
      build: buildCubit,
      setUp: () {
        when(
          () => sessionRepository.sessionStream,
        ).thenAnswer((_) => Stream.value(_guestStatus));
      },
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        final sent = await cubit.sendMessage('Cześć!');
        expect(sent, isFalse);
      },
      verify: (cubit) {
        expect(cubit.state.sendErrorKey, 'guest_action_requires_account');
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
      'blocks guests from sending photos',
      build: buildCubit,
      setUp: () {
        when(
          () => sessionRepository.sessionStream,
        ).thenAnswer((_) => Stream.value(_guestStatus));
      },
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        final sent = await cubit.sendPhoto(Uint8List.fromList([1, 2, 3]), 'jpg');
        expect(sent, isFalse);
      },
      verify: (cubit) {
        expect(cubit.state.sendErrorKey, 'guest_action_requires_account');
        verifyNever(
          () => conversationRepository.uploadAttachment(
            userId: any(named: 'userId'),
            conversationId: any(named: 'conversationId'),
            bytes: any(named: 'bytes'),
            fileExtension: any(named: 'fileExtension'),
          ),
        );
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
    blocTest<ChatThreadCubit, ChatThreadState>(
      'sendPhoto uploads the image before storing the message',
      build: buildCubit,
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        await cubit.sendPhoto(Uint8List.fromList([1, 2, 3]), 'jpg');
      },
      verify: (_) {
        verify(
          () => conversationRepository.uploadAttachment(
            userId: 'user-1',
            conversationId: 'conversation-1',
            bytes: any(named: 'bytes'),
            fileExtension: 'jpg',
          ),
        ).called(1);
        verify(
          () => conversationRepository.sendMessageToConversation(
            conversationId: 'conversation-1',
            senderId: 'user-1',
            message: '',
            attachmentPath: 'user-1/conversation-1/photo.jpg',
          ),
        ).called(1);
      },
    );

    blocTest<ChatThreadCubit, ChatThreadState>(
      'reportAttachmentError shows the upload failure inline',
      build: buildCubit,
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        cubit.reportAttachmentError();
      },
      verify: (cubit) {
        expect(cubit.state.sendErrorKey, 'chat_attachment_upload_failed');
        expect(cubit.state.isSending, isFalse);
        verifyNever(
          () => conversationRepository.uploadAttachment(
            userId: any(named: 'userId'),
            conversationId: any(named: 'conversationId'),
            bytes: any(named: 'bytes'),
            fileExtension: any(named: 'fileExtension'),
          ),
        );
      },
    );

    blocTest<ChatThreadCubit, ChatThreadState>(
      'sendPhoto reports an upload failure without storing a message',
      build: buildCubit,
      setUp: () {
        when(
          () => conversationRepository.uploadAttachment(
            userId: any(named: 'userId'),
            conversationId: any(named: 'conversationId'),
            bytes: any(named: 'bytes'),
            fileExtension: any(named: 'fileExtension'),
          ),
        ).thenThrow(Exception('upload failed'));
      },
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        await cubit.sendPhoto(Uint8List.fromList([1]), 'png');
      },
      verify: (cubit) {
        expect(cubit.state.sendErrorKey, 'chat_attachment_upload_failed');
      },
    );

    blocTest<ChatThreadCubit, ChatThreadState>(
      'deleteConversation hides the thread for the current user',
      build: buildCubit,
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        await cubit.deleteConversation();
      },
      verify: (cubit) {
        expect(cubit.state.deleted, isTrue);
        verify(
          () => conversationRepository.deleteConversation(
            conversationId: 'conversation-1',
            userId: 'user-1',
          ),
        ).called(1);
      },
    );
  });
}
