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
    String attachmentPath = '',
  });

  Future<void> markConversationRead({
    required String conversationId,
    required String userId,
  });

  Future<void> deleteConversation({
    required String conversationId,
    required String userId,
  });

  /// Uploads the attachment and returns its path inside the bucket, not a
  /// public URL: the bucket is private and the UI needs a signed URL.
  Future<String> uploadAttachment({
    required String userId,
    required String conversationId,
    required Uint8List bytes,
    required String fileExtension,
  });

  /// Returns a temporary URL for an attachment path.
  Future<String> createSignedUrl(
    String path, {
    Duration expiresIn = const Duration(hours: 1),
  });

  /// Returns the current user's support conversation with the app owner,
  /// creating it on first use.
  Future<Map<String, dynamic>> openSupportConversation(String userId);
}

class SupabaseConversationDataSource implements ConversationDataSource {
  SupabaseConversationDataSource(this._supabaseClient);

  static const _table = 'dzieciecylublin__conversations';
  static const _messagesTable = 'dzieciecylublin__messages';
  static const _attachmentsBucket = 'dzieciecylublin__chat-attachments';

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
      ).where((row) => _isVisibleFor(row, userId)).toList(growable: false),
    );
  }

  bool _isVisibleFor(Map<String, dynamic> row, String userId) {
    final isBuyer = row['buyer_id'] == userId;
    final deletedAt = isBuyer
        ? row['buyer_deleted_at']
        : row['seller_deleted_at'];
    return deletedAt == null;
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
    String attachmentPath = '',
  }) async {
    final now = DateTime.now().toUtc().toIso8601String();
    try {
      await _supabaseClient.from(_messagesTable).insert({
        'conversation_id': conversationId,
        'sender_id': senderId,
        'body': message,
        'attachment_url': attachmentPath,
        'created_at': now,
      });
      final conversation = await _supabaseClient
          .from(_table)
          .select('buyer_id, buyer_unread_count, seller_unread_count')
          .eq('id', conversationId)
          .single();
      final senderIsBuyer = conversation['buyer_id'] == senderId;
      final recipientUnread = senderIsBuyer
          ? (conversation['seller_unread_count'] as num?)?.toInt() ?? 0
          : (conversation['buyer_unread_count'] as num?)?.toInt() ?? 0;
      await _supabaseClient
          .from(_table)
          .update({
            'last_message': message,
            'last_message_at': now,
            'is_archived': false,
            // Only the recipient sees a badge, never the sender.
            if (senderIsBuyer)
              'seller_unread_count': recipientUnread + 1
            else
              'buyer_unread_count': recipientUnread + 1,
          })
          .eq('id', conversationId);
    } catch (error) {
      debugPrint(
        '❌ [ConversationDataSource] sendMessageToConversation error: $error',
      );
      rethrow;
    }
  }

  @override
  Future<void> markConversationRead({
    required String conversationId,
    required String userId,
  }) async {
    try {
      final conversation = await _supabaseClient
          .from(_table)
          .select('buyer_id')
          .eq('id', conversationId)
          .maybeSingle();
      if (conversation == null) return;

      final column = conversation['buyer_id'] == userId
          ? 'buyer_unread_count'
          : 'seller_unread_count';
      await _supabaseClient
          .from(_table)
          .update({column: 0})
          .eq('id', conversationId);
    } catch (error) {
      debugPrint(
        '❌ [ConversationDataSource] markConversationRead error: $error',
      );
      rethrow;
    }
  }

  @override
  Future<void> deleteConversation({
    required String conversationId,
    required String userId,
  }) async {
    try {
      final conversation = await _supabaseClient
          .from(_table)
          .select('buyer_id')
          .eq('id', conversationId)
          .maybeSingle();
      if (conversation == null) return;

      final column = conversation['buyer_id'] == userId
          ? 'buyer_deleted_at'
          : 'seller_deleted_at';
      await _supabaseClient
          .from(_table)
          .update({column: DateTime.now().toUtc().toIso8601String()})
          .eq('id', conversationId);
    } catch (error) {
      debugPrint('❌ [ConversationDataSource] deleteConversation error: $error');
      rethrow;
    }
  }

  @override
  Future<String> uploadAttachment({
    required String userId,
    required String conversationId,
    required Uint8List bytes,
    required String fileExtension,
  }) async {
    try {
      final extension = fileExtension.toLowerCase().replaceAll('.', '');
      final safeExtension = extension.isEmpty ? 'jpg' : extension;
      final path =
          '$userId/$conversationId/${DateTime.now().microsecondsSinceEpoch}.$safeExtension';
      await _supabaseClient.storage
          .from(_attachmentsBucket)
          .uploadBinary(
            path,
            bytes,
            fileOptions: FileOptions(
              contentType: safeExtension == 'jpg'
                  ? 'image/jpeg'
                  : 'image/$safeExtension',
            ),
          );
      return path;
    } catch (error) {
      debugPrint('❌ [ConversationDataSource] uploadAttachment error: $error');
      rethrow;
    }
  }

  @override
  Future<String> createSignedUrl(
    String path, {
    Duration expiresIn = const Duration(hours: 1),
  }) async {
    try {
      return await _supabaseClient.storage
          .from(_attachmentsBucket)
          .createSignedUrl(path, expiresIn.inSeconds);
    } catch (error) {
      debugPrint('❌ [ConversationDataSource] createSignedUrl error: $error');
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

    final names = await _participantNames(buyerId: buyerId, sellerId: sellerId);

    try {
      final created = await _supabaseClient
          .from(_table)
          .insert({
            'buyer_id': buyerId,
            'seller_id': sellerId,
            'listing_id': listingId,
            'buyer_name': names[buyerId] ?? '',
            'seller_name': names[sellerId] ?? '',
            'listing_title': listingTitle,
            'last_message': '',
            'last_message_at': DateTime.now().toUtc().toIso8601String(),
            'unread_count': 0,
            'buyer_unread_count': 0,
            'seller_unread_count': 0,
            'is_archived': false,
          })
          .select('id')
          .single();
      return created['id'] as String;
    } on PostgrestException catch (error) {
      // The unique index on (buyer_id, listing_id) means a parallel insert
      // already created the thread; reuse it instead of failing.
      if (error.code != '23505') rethrow;
      final raced = await _supabaseClient
          .from(_table)
          .select('id')
          .eq('buyer_id', buyerId)
          .eq('listing_id', listingId)
          .limit(1);
      if (raced.isEmpty) rethrow;
      return raced.first['id'] as String;
    }
  }

  Future<Map<String, String>> _participantNames({
    required String buyerId,
    required String sellerId,
  }) async {
    final rows = await _supabaseClient
        .from('shared_users')
        .select('id, first_name')
        .inFilter('id', [buyerId, sellerId]);

    return {
      for (final row in rows)
        row['id'] as String: (row['first_name'] as String?)?.trim() ?? '',
    };
  }

  @override
  Future<Map<String, dynamic>> openSupportConversation(String userId) async {
    try {
      final response = await _supabaseClient.rpc(
        'dzieciecylublin__support_conversation',
      );
      final rows = response as List<dynamic>;
      if (rows.isEmpty) {
        throw Exception('support_unavailable');
      }
      return Map<String, dynamic>.from(rows.first as Map);
    } catch (error) {
      debugPrint(
        '❌ [ConversationDataSource] openSupportConversation error: $error',
      );
      rethrow;
    }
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
            (row) =>
                (row['buyer_id'] == userId || row['seller_id'] == userId) &&
                _isVisibleFor(row, userId),
          )
          .toList(growable: false),
    );
  }

  bool _isVisibleFor(Map<String, dynamic> row, String userId) {
    final isBuyer = row['buyer_id'] == userId;
    final deletedAt = isBuyer
        ? row['buyer_deleted_at']
        : row['seller_deleted_at'];
    return deletedAt == null;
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
        'buyer_name': '',
        'seller_name': '',
        'listing_title': listingTitle,
        'last_message': '',
        'last_message_at': DateTime.now().toIso8601String(),
        'unread_count': 0,
        'buyer_unread_count': 0,
        'seller_unread_count': 0,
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
    String attachmentPath = '',
  }) async {
    final now = DateTime.now().toIso8601String();
    for (final controller in _controllers.values) {
      final rows = [...controller.value];
      final index = rows.indexWhere((row) => row['id'] == conversationId);
      if (index < 0) continue;
      final senderIsBuyer = rows[index]['buyer_id'] == senderId;
      final recipientUnread = senderIsBuyer
          ? (rows[index]['seller_unread_count'] as num?)?.toInt() ?? 0
          : (rows[index]['buyer_unread_count'] as num?)?.toInt() ?? 0;
      rows[index] = {
        ...rows[index],
        'last_message': message,
        'last_message_at': now,
        'is_archived': false,
        if (senderIsBuyer)
          'seller_unread_count': recipientUnread + 1
        else
          'buyer_unread_count': recipientUnread + 1,
      };
      controller.add(rows);
    }

    final messages = [..._messagesFor(conversationId).value];
    messages.add({
      'id': '$conversationId-${DateTime.now().microsecondsSinceEpoch}',
      'conversation_id': conversationId,
      'sender_id': senderId,
      'body': message,
      'attachment_url': attachmentPath,
      'created_at': now,
    });
    _messagesFor(conversationId).add(messages);
  }

  @override
  Future<void> deleteConversation({
    required String conversationId,
    required String userId,
  }) async {
    for (final controller in _controllers.values) {
      final rows = [...controller.value];
      final index = rows.indexWhere((row) => row['id'] == conversationId);
      if (index < 0) continue;
      final isBuyer = rows[index]['buyer_id'] == userId;
      rows[index] = {
        ...rows[index],
        if (isBuyer)
          'buyer_deleted_at': DateTime.now().toUtc().toIso8601String()
        else
          'seller_deleted_at': DateTime.now().toUtc().toIso8601String(),
      };
      controller.add(rows);
    }
  }

  @override
  Future<String> uploadAttachment({
    required String userId,
    required String conversationId,
    required Uint8List bytes,
    required String fileExtension,
  }) async {
    return '';
  }

  /// Preview has no storage, so the path is what the UI can render.
  @override
  Future<String> createSignedUrl(
    String path, {
    Duration expiresIn = const Duration(hours: 1),
  }) async {
    return path;
  }

  @override
  Future<Map<String, dynamic>> openSupportConversation(String userId) async {
    final controller = _controllerFor(userId);
    final id = 'support-$userId';
    final existing = controller.value.where((row) => row['id'] == id);
    if (existing.isNotEmpty) {
      return Map<String, dynamic>.from(existing.first);
    }

    final row = {
      'id': id,
      'buyer_id': userId,
      'seller_id': 'support-admin',
      'peer_id': 'support-admin',
      'peer_name': 'Pomoc',
      'listing_id': null,
      'listing_title': 'Pomoc',
      'last_message': '',
      'last_message_at': DateTime.now().toUtc().toIso8601String(),
      'unread_count': 0,
      'buyer_unread_count': 0,
      'seller_unread_count': 0,
      'is_archived': false,
    };
    controller.add([row, ...controller.value]);
    return Map<String, dynamic>.from(row);
  }

  @override
  Future<void> markConversationRead({
    required String conversationId,
    required String userId,
  }) async {
    for (final controller in _controllers.values) {
      final rows = [...controller.value];
      final index = rows.indexWhere((row) => row['id'] == conversationId);
      if (index < 0) continue;
      final isBuyer = rows[index]['buyer_id'] == userId;
      rows[index] = {
        ...rows[index],
        if (isBuyer) 'buyer_unread_count': 0 else 'seller_unread_count': 0,
      };
      controller.add(rows);
    }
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
        'buyer_name': 'Anna',
        'seller_name': 'Marta',
        'listing_title': 'Wózek dziecięcy 3w1',
        'last_message': 'Czy wózek jest jeszcze dostępny?',
        'last_message_at': now
            .subtract(const Duration(minutes: 12))
            .toIso8601String(),
        'unread_count': 2,
        'buyer_unread_count': 2,
        'seller_unread_count': 0,
        'is_archived': false,
      },
      {
        'id': '$userId-conversation-2',
        'buyer_id': userId,
        'seller_id': '$userId-seller-2',
        'listing_id': '$userId-listing-2',
        'buyer_name': 'Anna',
        'seller_name': 'Kasia',
        'listing_title': 'Klocki LEGO Duplo',
        'last_message': 'Dziękuję, odbieram w sobotę.',
        'last_message_at': now
            .subtract(const Duration(hours: 5))
            .toIso8601String(),
        'unread_count': 0,
        'buyer_unread_count': 0,
        'seller_unread_count': 0,
        'is_archived': false,
      },
      {
        'id': '$userId-conversation-3',
        'buyer_id': userId,
        'seller_id': '$userId-seller-3',
        'listing_id': '$userId-listing-3',
        'buyer_name': 'Anna',
        'seller_name': 'Ania',
        'listing_title': 'Fotelik samochodowy',
        'last_message': 'Super, do zobaczenia!',
        'last_message_at': now
            .subtract(const Duration(days: 3))
            .toIso8601String(),
        'unread_count': 0,
        'buyer_unread_count': 0,
        'seller_unread_count': 0,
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
