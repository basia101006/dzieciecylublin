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

  /// Returns (and creates on first use) the user's chat with the app owner.
  Future<({ConversationModel conversation, String peerId})>
  openSupportConversation(String userId);

  Future<String> uploadAttachment({
    required String userId,
    required String conversationId,
    required Uint8List bytes,
    required String fileExtension,
  });
}

class _SignedUrlEntry {
  const _SignedUrlEntry(this.url, this.expiresAt);

  final String url;
  final DateTime expiresAt;

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}

@LazySingleton(as: ConversationRepository)
class ConversationRepositoryImpl implements ConversationRepository {
  ConversationRepositoryImpl(this._dataSource);

  // Signed URLs stay valid for an hour; the cache drops them five minutes
  // earlier so a URL cannot expire while it is being displayed.
  static const _signedUrlCacheTtl = Duration(minutes: 55);
  static const _signedUrlCacheLimit = 256;

  final ConversationDataSource _dataSource;

  /// Insertion-ordered, so the oldest entry is evicted first when the cap is
  /// reached. Only non-empty paths are cached.
  final Map<String, _SignedUrlEntry> _signedUrlCache = {};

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
          .asyncMap(
            (rows) => Future.wait(rows.map(_mapMessage)),
          );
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
    String attachmentPath = '',
  }) async {
    try {
      await _dataSource.sendMessageToConversation(
        conversationId: conversationId,
        senderId: senderId,
        message: message,
        attachmentPath: attachmentPath,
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

  @override
  Future<({ConversationModel conversation, String peerId})>
  openSupportConversation(String userId) async {
    try {
      final raw = await _dataSource.openSupportConversation(userId);
      final peerId =
          raw['peer_id'] as String? ?? raw['seller_id'] as String? ?? '';
      return (
        conversation: ConversationModel(
          id:
              raw['conversation_id'] as String? ??
              raw['id'] as String? ??
              '',
          peerName: raw['peer_name'] as String? ?? '',
          listingTitle: '',
          lastMessage: '',
          lastMessageAt: DateTime.now(),
          buyerId: userId,
          sellerId: peerId,
          listingId: '',
        ),
        peerId: peerId,
      );
    } catch (error) {
      debugPrint(
        '❌ [ConversationRepository] openSupportConversation error: $error',
      );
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

  Future<ChatMessageModel> _mapMessage(Map<String, dynamic> raw) async {
    final path = raw['attachment_url'] as String? ?? '';
    return ChatMessageModel(
      id: raw['id'] as String? ?? '',
      conversationId: raw['conversation_id'] as String? ?? '',
      senderId: raw['sender_id'] as String? ?? '',
      body: raw['body'] as String? ?? '',
      // The column keeps the storage path; the model exposes a URL the UI can
      // render, so a private bucket works without leaking a permanent link.
      attachmentUrl: path.isEmpty ? '' : await _signedUrlFor(path),
      createdAt:
          DateTime.tryParse(raw['created_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  Future<String> _signedUrlFor(String path) async {
    _signedUrlCache.removeWhere((_, entry) => entry.isExpired);
    final cached = _signedUrlCache[path];
    if (cached != null) return cached.url;

    try {
      final url = await _dataSource.createSignedUrl(path);
      _signedUrlCache[path] = _SignedUrlEntry(
        url,
        DateTime.now().add(_signedUrlCacheTtl),
      );
      if (_signedUrlCache.length > _signedUrlCacheLimit) {
        _signedUrlCache.remove(_signedUrlCache.keys.first);
      }
      return url;
    } catch (error) {
      debugPrint('❌ [ConversationRepository] createSignedUrl error: $error');
      rethrow;
    }
  }
}
