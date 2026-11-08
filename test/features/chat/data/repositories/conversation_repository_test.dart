import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/chat/data/datasources/conversation_data_source.dart';
import 'package:myapp/features/chat/data/repositories/conversation_repository.dart';

class _MockConversationDataSource extends Mock
    implements ConversationDataSource {}

void main() {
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
}
