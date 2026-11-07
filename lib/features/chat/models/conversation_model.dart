import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversation_model.freezed.dart';

@freezed
abstract class ConversationModel with _$ConversationModel {
  const factory ConversationModel({
    required String id,
    required String peerName,
    required String listingTitle,
    required String lastMessage,
    required DateTime lastMessageAt,
    @Default('') String buyerId,
    @Default('') String sellerId,
    @Default('') String listingId,
    @Default(0) int unreadCount,
    @Default(false) bool isArchived,
  }) = _ConversationModel;

  const ConversationModel._();

  /// The other participant's id from [currentUserId]'s perspective.
  String peerId(String currentUserId) =>
      buyerId == currentUserId ? sellerId : buyerId;
}
