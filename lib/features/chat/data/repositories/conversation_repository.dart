import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../../models/conversation_model.dart';
import '../datasources/conversation_data_source.dart';

abstract class ConversationRepository {
  Stream<List<ConversationModel>> watchConversations(String userId);

  Future<void> sendMessage({
    required String buyerId,
    required String sellerId,
    required String listingId,
    required String listingTitle,
    required String message,
  });
}

@LazySingleton(as: ConversationRepository)
class ConversationRepositoryImpl implements ConversationRepository {
  ConversationRepositoryImpl(this._dataSource);

  final ConversationDataSource _dataSource;

  @override
  Stream<List<ConversationModel>> watchConversations(String userId) {
    try {
      return _dataSource.watchConversations(userId).map(
        (rows) => rows.map(_mapConversation).toList(growable: false),
      );
    } catch (error) {
      debugPrint('❌ [ConversationRepository] watchConversations error: $error');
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

  ConversationModel _mapConversation(Map<String, dynamic> raw) {
    return ConversationModel(
      id: raw['id'] as String? ?? '',
      peerName: raw['peer_name'] as String? ?? '',
      listingTitle: raw['listing_title'] as String? ?? '',
      lastMessage: raw['last_message'] as String? ?? '',
      lastMessageAt:
          DateTime.tryParse(raw['last_message_at'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
      unreadCount: (raw['unread_count'] as num?)?.toInt() ?? 0,
      isArchived: raw['is_archived'] as bool? ?? false,
    );
  }
}
