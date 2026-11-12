import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/chat_message_model.dart';
import '../../models/conversation_model.dart';
import '../datasources/conversation_data_source.dart';

abstract class ConversationRepository {
  Stream<List<ConversationModel>> watchConversations(String userId);

  Stream<List<ChatMessageModel>> watchMessages(String conversationId);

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
    String attachmentUrl = '',
  });

  Future<void> markConversationRead({
    required String conversationId,
    required String userId,
  });

  Future<void> deleteConversation({
    required String conversationId,
    required String userId,
  });

  Future<String> uploadAttachment({
    required String userId,
    required String conversationId,
    required Uint8List bytes,
    required String fileExtension,
  });
}

@LazySingleton(as: ConversationRepository)
class ConversationRepositoryImpl implements ConversationRepository {
  ConversationRepositoryImpl(this._dataSource);

  final ConversationDataSource _dataSource;

  @override
  Stream<List<ConversationModel>> watchConversations(String userId) {
    try {
      return _dataSource
          .watchConversations(userId)
          .map(
            (rows) => rows
                .map((row) => _mapConversation(row, userId))
                .toList(growable: false),
          );
    } catch (error) {
      debugPrint('❌ [ConversationRepository] watchConversations error: $error');
      rethrow;
    }
  }

  @override
  Stream<List<ChatMessageModel>> watchMessages(String conversationId) {
    try {
      return _dataSource
          .watchMessages(conversationId)
          .map((rows) => rows.map(_mapMessage).toList(growable: false));
    } catch (error) {
      debugPrint('❌ [ConversationRepository] watchMessages error: $error');
      rethrow;
    }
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
      await _dataSource.sendMessage(
        buyerId: buyerId,
        sellerId: sellerId,
        listingId: listingId,
        listingTitle: listingTitle,
        message: message,
      );
    } catch (error) {
      debugPrint('❌ [ConversationRepository] sendMessage error: $error');
      rethrow;
    }
  }

  @override
  Future<void> sendMessageToConversation({
    required String conversationId,
    required String senderId,
    required String message,
    String attachmentUrl = '',
  }) async {
    try {
      await _dataSource.sendMessageToConversation(
        conversationId: conversationId,
        senderId: senderId,
        message: message,
        attachmentUrl: attachmentUrl,
      );
    } catch (error) {
      debugPrint(
        '❌ [ConversationRepository] sendMessageToConversation error: $error',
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
      await _dataSource.markConversationRead(
        conversationId: conversationId,
        userId: userId,
      );
    } catch (error) {
      debugPrint(
        '❌ [ConversationRepository] markConversationRead error: $error',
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
      await _dataSource.deleteConversation(
        conversationId: conversationId,
        userId: userId,
      );
    } catch (error) {
      debugPrint('❌ [ConversationRepository] deleteConversation error: $error');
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
      return await _dataSource.uploadAttachment(
        userId: userId,
        conversationId: conversationId,
        bytes: bytes,
        fileExtension: fileExtension,
      );
    } catch (error) {
      debugPrint('❌ [ConversationRepository] uploadAttachment error: $error');
      rethrow;
    }
  }

  ConversationModel _mapConversation(Map<String, dynamic> raw, String userId) {
    final buyerId = raw['buyer_id'] as String? ?? '';
    final isBuyer = buyerId == userId;
    final buyerName = (raw['buyer_name'] as String? ?? '').trim();
    final sellerName = (raw['seller_name'] as String? ?? '').trim();
    final peerName = isBuyer ? sellerName : buyerName;

    return ConversationModel(
      id: raw['id'] as String? ?? '',
      // Legacy rows only stored the seller name; keep it as a fallback.
      peerName: peerName.isNotEmpty
          ? peerName
          : (raw['peer_name'] as String? ?? ''),
      listingTitle: raw['listing_title'] as String? ?? '',
      lastMessage: raw['last_message'] as String? ?? '',
      lastMessageAt:
          DateTime.tryParse(raw['last_message_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      buyerId: buyerId,
      sellerId: raw['seller_id'] as String? ?? '',
      listingId: raw['listing_id'] as String? ?? '',
      unreadCount:
          ((isBuyer ? raw['buyer_unread_count'] : raw['seller_unread_count'])
                  as num?)
              ?.toInt() ??
          0,
      isArchived: raw['is_archived'] as bool? ?? false,
    );
  }

  ChatMessageModel _mapMessage(Map<String, dynamic> raw) {
    return ChatMessageModel(
      id: raw['id'] as String? ?? '',
      conversationId: raw['conversation_id'] as String? ?? '',
      senderId: raw['sender_id'] as String? ?? '',
      body: raw['body'] as String? ?? '',
      attachmentUrl: raw['attachment_url'] as String? ?? '',
      createdAt:
          DateTime.tryParse(raw['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }
}
