import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Raw transport access to the current user's marketplace conversations.
/// Preview mode keeps the same row shape in memory so the UI works before the
/// `supabase` stage.
abstract class ConversationDataSource {
  Stream<List<Map<String, dynamic>>> watchConversations(String userId);

  Stream<List<Map<String, dynamic>>> watchMessages(String conversationId);

  Future<void> sendMessage({
    required String buyerId,
    required String sellerId,
    required String listingId,
    required String listingTitle,
    required String message,
  });

  Future<void> sendMessageToConversation({
    required String conversationId,
    required String senderId,
    required String message,
  });
}

class SupabaseConversationDataSource implements ConversationDataSource {
  SupabaseConversationDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__conversations';
  static const _messagesTable = 'dzieciecylublin__messages';

  final SupabaseClient _supabaseClient;

  @override
  Stream<List<Map<String, dynamic>>> watchConversations(String userId) {
    debugPrint('ℹ️ [ConversationDataSource] watchConversations userId=$userId');
    final asBuyer = _supabaseClient
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('buyer_id', userId);
    final asSeller = _supabaseClient
        .from(_table)
        .stream(primaryKey: ['id'])
        .eq('seller_id', userId);

    return Rx.combineLatest2(
      asBuyer,
      asSeller,
      (buyerRows, sellerRows) => _mergeConversations(
        buyerRows,
        sellerRows,
      ),
    );
  }

  List<Map<String, dynamic>> _mergeConversations(
    List<Map<String, dynamic>> buyerRows,
    List<Map<String, dynamic>> sellerRows,
  ) {
    final byId = <String, Map<String, dynamic>>{};
    for (final row in [...buyerRows, ...sellerRows]) {
      final mapped = Map<String, dynamic>.from(row);
      byId[mapped['id'] as String? ?? ''] = mapped;
    }
    final merged = byId.values.toList();
    merged.sort(
      (a, b) => (b['last_message_at'] as String? ?? '').compareTo(
        a['last_message_at'] as String? ?? '',
      ),
    );
    return merged;
  }

  @override
  Stream<List<Map<String, dynamic>>> watchMessages(String conversationId) {
    debugPrint(
      'ℹ️ [ConversationDataSource] watchMessages conversationId=$conversationId',
    );
    return _supabaseClient
        .from(_messagesTable)
        .stream(primaryKey: ['id'])
        .eq('conversation_id', conversationId)
        .order('created_at')
        .map(
          (rows) => rows.map(Map<String, dynamic>.from).toList(growable: false),
        );
  }

  @override
  Future<void> sendMessage({
    required String buyerId,
    required String sellerId,
    required String listingId,
    required String listingTitle,
    required String message,
  }) async {
    try {
      final conversationId = await _ensureConversation(
        buyerId: buyerId,
        sellerId: sellerId,
        listingId: listingId,
        listingTitle: listingTitle,
      );
      await sendMessageToConversation(
        conversationId: conversationId,
        senderId: buyerId,
        message: message,
      );
    } catch (error) {
      debugPrint('❌ [ConversationDataSource] sendMessage error: $error');
      rethrow;
    }
  }

  @override
  Future<void> sendMessageToConversation({
    required String conversationId,
    required String senderId,
    required String message,
  }) async {
    final now = DateTime.now().toUtc().toIso8601String();
    try {
      await _supabaseClient.from(_messagesTable).insert({
        'conversation_id': conversationId,
        'sender_id': senderId,
        'body': message,
        'created_at': now,
      });
      await _supabaseClient
          .from(_table)
          .update({
            'last_message': message,
            'last_message_at': now,
            'is_archived': false,
          })
          .eq('id', conversationId);
    } catch (error) {
      debugPrint(
        '❌ [ConversationDataSource] sendMessageToConversation error: $error',
      );
      rethrow;
    }
  }

  Future<String> _ensureConversation({
    required String buyerId,
    required String sellerId,
    required String listingId,
    required String listingTitle,
  }) async {
    final existing = await _supabaseClient
        .from(_table)
        .select('id')
        .eq('buyer_id', buyerId)
        .eq('listing_id', listingId)
        .limit(1);

    if (existing.isNotEmpty) return existing.first['id'] as String;

    final created = await _supabaseClient
        .from(_table)
        .insert({
          'buyer_id': buyerId,
          'seller_id': sellerId,
          'listing_id': listingId,
          'peer_name': '',
          'listing_title': listingTitle,
          'last_message': '',
          'last_message_at': DateTime.now().toUtc().toIso8601String(),
          'unread_count': 0,
          'is_archived': false,
        })
        .select('id')
        .single();
    return created['id'] as String;
  }
}

class PreviewConversationDataSource implements ConversationDataSource {
  final _controllers = <String, BehaviorSubject<List<Map<String, dynamic>>>>{};
  final _messageControllers =
      <String, BehaviorSubject<List<Map<String, dynamic>>>>{};

  @override
  Stream<List<Map<String, dynamic>>> watchConversations(String userId) {
    debugPrint(
      'ℹ️ [PreviewConversationDataSource] watchConversations userId=$userId',
    );
    return _controllerFor(userId).stream.map(
      (rows) => rows
          .where(
            (row) => row['buyer_id'] == userId || row['seller_id'] == userId,
          )
          .toList(growable: false),
    );
  }

  @override
  Stream<List<Map<String, dynamic>>> watchMessages(String conversationId) {
    debugPrint(
      'ℹ️ [PreviewConversationDataSource] watchMessages '
      'conversationId=$conversationId',
    );
    return _messagesFor(conversationId).stream;
  }

  @override
  Future<void> sendMessage({
    required String buyerId,
    required String sellerId,
    required String listingId,
    required String listingTitle,
    required String message,
  }) async {
    final controller = _controllerFor(buyerId);
    final rows = [...controller.value];
    final index = rows.indexWhere(
      (row) => row['buyer_id'] == buyerId && row['listing_id'] == listingId,
    );
    final conversationId = index >= 0
        ? rows[index]['id'] as String
        : '$buyerId-$listingId';

    if (index < 0) {
      rows.insert(0, {
        'id': conversationId,
        'buyer_id': buyerId,
        'seller_id': sellerId,
        'listing_id': listingId,
        'peer_name': '',
        'listing_title': listingTitle,
        'last_message': '',
        'last_message_at': DateTime.now().toIso8601String(),
        'unread_count': 0,
        'is_archived': false,
      });
      controller.add(rows);
    }

    await sendMessageToConversation(
      conversationId: conversationId,
      senderId: buyerId,
      message: message,
    );
  }

  @override
  Future<void> sendMessageToConversation({
    required String conversationId,
    required String senderId,
    required String message,
  }) async {
    final now = DateTime.now().toIso8601String();
    for (final controller in _controllers.values) {
      final rows = [...controller.value];
      final index = rows.indexWhere((row) => row['id'] == conversationId);
      if (index < 0) continue;
      rows[index] = {
        ...rows[index],
        'last_message': message,
        'last_message_at': now,
        'is_archived': false,
      };
      controller.add(rows);
    }

    final messages = [..._messagesFor(conversationId).value];
    messages.add({
      'id': '$conversationId-${DateTime.now().microsecondsSinceEpoch}',
      'conversation_id': conversationId,
      'sender_id': senderId,
      'body': message,
      'created_at': now,
    });
    _messagesFor(conversationId).add(messages);
  }

  BehaviorSubject<List<Map<String, dynamic>>> _controllerFor(String userId) {
    return _controllers.putIfAbsent(
      userId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        _initialConversations(userId),
      ),
    );
  }

  BehaviorSubject<List<Map<String, dynamic>>> _messagesFor(
    String conversationId,
  ) {
    return _messageControllers.putIfAbsent(
      conversationId,
      () => BehaviorSubject<List<Map<String, dynamic>>>.seeded(
        _initialMessages(conversationId),
      ),
    );
  }

  List<Map<String, dynamic>> _initialConversations(String userId) {
    final now = DateTime.now();

    return [
      {
        'id': '$userId-conversation-1',
        'buyer_id': userId,
        'seller_id': '$userId-seller-1',
        'listing_id': '$userId-listing-1',
        'peer_name': 'Marta',
        'listing_title': 'Wózek dziecięcy 3w1',
        'last_message': 'Czy wózek jest jeszcze dostępny?',
        'last_message_at': now
            .subtract(const Duration(minutes: 12))
            .toIso8601String(),
        'unread_count': 2,
        'is_archived': false,
      },
      {
        'id': '$userId-conversation-2',
        'buyer_id': userId,
        'seller_id': '$userId-seller-2',
        'listing_id': '$userId-listing-2',
        'peer_name': 'Kasia',
        'listing_title': 'Klocki LEGO Duplo',
        'last_message': 'Dziękuję, odbieram w sobotę.',
        'last_message_at': now
            .subtract(const Duration(hours: 5))
            .toIso8601String(),
        'unread_count': 0,
        'is_archived': false,
      },
      {
        'id': '$userId-conversation-3',
        'buyer_id': userId,
        'seller_id': '$userId-seller-3',
        'listing_id': '$userId-listing-3',
        'peer_name': 'Ania',
        'listing_title': 'Fotelik samochodowy',
        'last_message': 'Super, do zobaczenia!',
        'last_message_at': now
            .subtract(const Duration(days: 3))
            .toIso8601String(),
        'unread_count': 0,
        'is_archived': true,
      },
    ];
  }

  List<Map<String, dynamic>> _initialMessages(String conversationId) {
    final now = DateTime.now();
    if (conversationId.endsWith('conversation-1')) {
      return [
        {
          'id': '$conversationId-message-1',
          'conversation_id': conversationId,
          'sender_id': conversationId.split('-conversation').first,
          'body': 'Dzień dobry! Czy wózek jest jeszcze dostępny?',
          'created_at': now
              .subtract(const Duration(minutes: 20))
              .toIso8601String(),
        },
        {
          'id': '$conversationId-message-2',
          'conversation_id': conversationId,
          'sender_id':
              '${conversationId.split('-conversation').first}-seller-1',
          'body': 'Tak, jest dostępny. Zapraszam po odbiór.',
          'created_at': now
              .subtract(const Duration(minutes: 12))
              .toIso8601String(),
        },
      ];
    }
    if (conversationId.endsWith('conversation-2')) {
      return [
        {
          'id': '$conversationId-message-1',
          'conversation_id': conversationId,
          'sender_id': conversationId.split('-conversation').first,
          'body': 'Czy klocki są kompletne?',
          'created_at': now
              .subtract(const Duration(hours: 6))
              .toIso8601String(),
        },
        {
          'id': '$conversationId-message-2',
          'conversation_id': conversationId,
          'sender_id':
              '${conversationId.split('-conversation').first}-seller-2',
          'body': 'Tak, wszystkie elementy są w pudełku.',
          'created_at': now
              .subtract(const Duration(hours: 5))
              .toIso8601String(),
        },
      ];
    }
    return const [];
  }
}
