import 'package:freezed_annotation/freezed_annotation.dart';

part 'chat_message_model.freezed.dart';

/// A single message inside a marketplace conversation.
@freezed
abstract class ChatMessageModel with _$ChatMessageModel {
  const factory ChatMessageModel({
    required String id,
    required String conversationId,
    required String senderId,
    required String body,
    required DateTime createdAt,
    @Default('') String attachmentUrl,
  }) = _ChatMessageModel;
}
