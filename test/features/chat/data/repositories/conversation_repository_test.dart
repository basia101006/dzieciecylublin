import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/chat/data/datasources/conversation_data_source.dart';
import 'package:myapp/features/chat/data/repositories/conversation_repository.dart';

class _MockConversationDataSource extends Mock
    implements ConversationDataSource {}

void main() {
  setUpAll(() => registerFallbackValue(Uint8List(0)));

  late ConversationDataSource dataSource;
  late ConversationRepository repository;

  final rows = [
    {
      'id': 'conversation-1',
      'buyer_id': 'buyer-1',
      'seller_id': 'seller-1',
      'buyer_name': 'Anna',
      'seller_name': 'Marta',
      'listing_title': 'Wózek',
      'last_message': 'Cześć',
      'last_message_at': '2026-01-01T12:00:00Z',
      'buyer_unread_count': 2,
      'seller_unread_count': 5,
      'is_archived': false,
    },
  ];

  setUp(() {
    dataSource = _MockConversationDataSource();
    repository = ConversationRepositoryImpl(dataSource);
    when(
      () => dataSource.watchConversations(any()),
    ).thenAnswer((_) => Stream.value(rows));
  });

  test('maps the seller name and seller unread count for the buyer', () async {
    final conversation =
        (await repository.watchConversations('buyer-1').first).single;

    expect(conversation.peerName, 'Marta');
    expect(conversation.unreadCount, 2);
  });

  test('maps the buyer name and buyer unread count for the seller', () async {
    final conversation =
        (await repository.watchConversations('seller-1').first).single;

    expect(conversation.peerName, 'Anna');
    expect(conversation.unreadCount, 5);
  });

  test('falls back to the legacy peer name when names are missing', () async {
    when(() => dataSource.watchConversations(any())).thenAnswer(
      (_) => Stream.value([
        {
          'id': 'conversation-1',
          'buyer_id': 'buyer-1',
          'seller_id': 'seller-1',
          'peer_name': 'Marta',
          'last_message_at': '2026-01-01T12:00:00Z',
        },
      ]),
    );

    final conversation =
        (await repository.watchConversations('buyer-1').first).single;

    expect(conversation.peerName, 'Marta');
    expect(conversation.unreadCount, 0);
  });

  test('uploadAttachment returns the storage path instead of a URL', () async {
    when(
      () => dataSource.uploadAttachment(
        userId: any(named: 'userId'),
        conversationId: any(named: 'conversationId'),
        bytes: any(named: 'bytes'),
        fileExtension: any(named: 'fileExtension'),
      ),
    ).thenAnswer((_) async => 'buyer-1/conversation-1/photo.jpg');

    final path = await repository.uploadAttachment(
      userId: 'buyer-1',
      conversationId: 'conversation-1',
      bytes: Uint8List.fromList([1, 2, 3]),
      fileExtension: 'jpg',
    );

    expect(path, 'buyer-1/conversation-1/photo.jpg');
  });

  test('sendMessageToConversation forwards the attachment path', () async {
    when(
      () => dataSource.sendMessageToConversation(
        conversationId: any(named: 'conversationId'),
        senderId: any(named: 'senderId'),
        message: any(named: 'message'),
        attachmentPath: any(named: 'attachmentPath'),
      ),
    ).thenAnswer((_) async {});

    await repository.sendMessageToConversation(
      conversationId: 'conversation-1',
      senderId: 'buyer-1',
      message: '',
      attachmentPath: 'buyer-1/conversation-1/photo.jpg',
    );

    verify(
      () => dataSource.sendMessageToConversation(
        conversationId: 'conversation-1',
        senderId: 'buyer-1',
        message: '',
        attachmentPath: 'buyer-1/conversation-1/photo.jpg',
      ),
    ).called(1);
  });

  group('watchMessages', () {
    const path = 'buyer-1/conversation-1/photo.jpg';

    Map<String, dynamic> messageRow({String attachment = path}) => {
      'id': 'message-1',
      'conversation_id': 'conversation-1',
      'sender_id': 'buyer-1',
      'body': '',
      'attachment_url': attachment,
      'created_at': '2026-01-01T12:00:00Z',
    };

    setUp(() {
      when(
        () => dataSource.createSignedUrl(any()),
      ).thenAnswer((_) async => 'https://signed.example/$path');
    });

    test('resolves a stored attachment path to a signed URL', () async {
      when(
        () => dataSource.watchMessages('conversation-1'),
      ).thenAnswer((_) => Stream.value([messageRow()]));

      final message = (await repository
          .watchMessages('conversation-1')
          .first).single;

      expect(message.attachmentUrl, 'https://signed.example/$path');
      verify(() => dataSource.createSignedUrl(path)).called(1);
    });

    test('keeps an empty attachment without signing anything', () async {
      when(
        () => dataSource.watchMessages('conversation-1'),
      ).thenAnswer((_) => Stream.value([messageRow(attachment: '')]));

      final message = (await repository
          .watchMessages('conversation-1')
          .first).single;

      expect(message.attachmentUrl, '');
      verifyNever(() => dataSource.createSignedUrl(any()));
    });

    test('reuses the cached signed URL for the same path', () async {
      when(
        () => dataSource.watchMessages('conversation-1'),
      ).thenAnswer((_) => Stream.value([messageRow()]));

      await repository.watchMessages('conversation-1').first;
      await repository.watchMessages('conversation-1').first;

      verify(() => dataSource.createSignedUrl(path)).called(1);
    });
  });
}
