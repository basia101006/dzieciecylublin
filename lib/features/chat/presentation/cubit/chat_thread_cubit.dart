import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/conversation_repository.dart';
import '../../models/chat_message_model.dart';

part 'chat_thread_cubit.freezed.dart';

@freezed
abstract class ChatThreadState with _$ChatThreadState {
  const factory ChatThreadState({
    @Default('') String userId,
    @Default(true) bool isLoading,
    @Default(<ChatMessageModel>[]) List<ChatMessageModel> messages,
    @Default(false) bool isSending,
    @Default(false) bool deleted,
    String? errorKey,
    String? sendErrorKey,
  }) = _ChatThreadState;
}

/// Per-conversation cubit. Subscribes to the message stream so both
/// participants see new messages without manual refresh.
@injectable
class ChatThreadCubit extends Cubit<ChatThreadState> {
  ChatThreadCubit(
    @factoryParam this.conversationId,
    this._sessionRepository,
    this._conversationRepository,
  ) : super(const ChatThreadState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [ChatThreadCubit] session stream error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final String conversationId;
  final SessionRepository _sessionRepository;
  final ConversationRepository _conversationRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<List<ChatMessageModel>>? _messagesSubscription;
  String? _userId;
  bool _isAnonymous = false;

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    _isAnonymous = status.sessionOrNull?.isAnonymous ?? false;
    if (userId == _userId && _messagesSubscription != null) return;

    _userId = userId;
    _messagesSubscription?.cancel();
    _messagesSubscription = null;

    if (userId == null) {
      emit(const ChatThreadState(isLoading: false));
      return;
    }

    emit(state.copyWith(userId: userId));
    _subscribeToMessages();
    unawaited(_markRead(userId));
  }

  void _subscribeToMessages() {
    emit(state.copyWith(isLoading: true, errorKey: null, messages: const []));
    _messagesSubscription = _conversationRepository
        .watchMessages(conversationId)
        .listen(
          (messages) {
            emit(
              state.copyWith(
                isLoading: false,
                messages: messages,
                errorKey: null,
              ),
            );
            final userId = _userId;
            // Keep the peer's badge cleared while the thread stays open.
            if (userId != null &&
                messages.isNotEmpty &&
                messages.last.senderId != userId) {
              unawaited(_markRead(userId));
            }
          },
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [ChatThreadCubit] messages stream error: $error');
            emit(
              state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)),
            );
          },
        );
  }

  Future<void> _markRead(String userId) async {
    try {
      await _conversationRepository.markConversationRead(
        conversationId: conversationId,
        userId: userId,
      );
    } catch (error) {
      debugPrint('❌ [ChatThreadCubit] markConversationRead error: $error');
    }
  }

  /// Returns `true` when the message was stored, so the UI can clear the
  /// input only after a successful write.
  Future<bool> sendMessage(String text) async {
    final message = text.trim();
    if (message.isEmpty || state.isSending) return false;

    final userId = _userId;
    if (userId == null) {
      emit(state.copyWith(sendErrorKey: 'chat_thread_session_missing'));
      return false;
    }
    if (_isAnonymous) {
      emit(state.copyWith(sendErrorKey: 'guest_action_requires_account'));
      return false;
    }

    emit(state.copyWith(isSending: true, sendErrorKey: null));
    try {
      await _conversationRepository.sendMessageToConversation(
        conversationId: conversationId,
        senderId: userId,
        message: message,
      );
      if (!isClosed) emit(state.copyWith(isSending: false));
      return true;
    } catch (error, stackTrace) {
      debugPrint('❌ [ChatThreadCubit] sendMessage error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!isClosed) {
        emit(
          state.copyWith(isSending: false, sendErrorKey: mapErrorToKey(error)),
        );
      }
      return false;
    }
  }

  /// Uploads a photo and stores a message that references it. The upload is
  /// completed before the message row exists, so a failed upload never leaves
  /// an empty bubble in the thread.
  Future<bool> sendPhoto(Uint8List bytes, String fileExtension) async {
    if (state.isSending) return false;

    final userId = _userId;
    if (userId == null) {
      emit(state.copyWith(sendErrorKey: 'chat_thread_session_missing'));
      return false;
    }
    if (_isAnonymous) {
      emit(state.copyWith(sendErrorKey: 'guest_action_requires_account'));
      return false;
    }

    emit(state.copyWith(isSending: true, sendErrorKey: null));
    try {
      final path = await _conversationRepository.uploadAttachment(
        userId: userId,
        conversationId: conversationId,
        bytes: bytes,
        fileExtension: fileExtension,
      );
      await _conversationRepository.sendMessageToConversation(
        conversationId: conversationId,
        senderId: userId,
        message: '',
        attachmentPath: path,
      );
      if (!isClosed) emit(state.copyWith(isSending: false));
      return true;
    } catch (error, stackTrace) {
      debugPrint('❌ [ChatThreadCubit] sendPhoto error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!isClosed) {
        emit(
          state.copyWith(
            isSending: false,
            sendErrorKey: 'chat_attachment_upload_failed',
          ),
        );
      }
      return false;
    }
  }

  /// Shown inline when the picker or byte read fails before an upload starts.
  void reportAttachmentError() {
    if (isClosed) return;
    emit(state.copyWith(sendErrorKey: 'chat_attachment_upload_failed'));
  }

  Future<void> deleteConversation() async {
    final userId = _userId;
    if (userId == null) {
      emit(state.copyWith(sendErrorKey: 'chat_thread_session_missing'));
      return;
    }

    try {
      await _conversationRepository.deleteConversation(
        conversationId: conversationId,
        userId: userId,
      );
      if (!isClosed) emit(state.copyWith(deleted: true));
    } catch (error) {
      debugPrint('❌ [ChatThreadCubit] deleteConversation error: $error');
      if (!isClosed) {
        emit(state.copyWith(sendErrorKey: mapErrorToKey(error)));
      }
    }
  }

  /// Safe to call repeatedly: cancels the previous subscription first.
  void retry() {
    final userId = _userId;
    if (userId == null) return;

    _messagesSubscription?.cancel();
    _messagesSubscription = null;
    _subscribeToMessages();
  }

  @override
  Future<void> close() {
    _sessionSubscription?.cancel();
    _messagesSubscription?.cancel();
    return super.close();
  }
}
