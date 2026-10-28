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
    @Default(0) int unreadCount,
    @Default(false) bool isArchived,
  }) = _ConversationModel;
}
