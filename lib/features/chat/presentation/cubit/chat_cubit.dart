import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/moderation/data/repositories/moderation_repository.dart';
import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/conversation_repository.dart';
import '../../models/conversation_model.dart';

part 'chat_cubit.freezed.dart';

@freezed
abstract class ChatState with _$ChatState {
  const factory ChatState({
    @Default(true) bool isLoading,
    @Default('') String userId,
    @Default(<ConversationModel>[]) List<ConversationModel> conversations,
    @Default(<String>{}) Set<String> blockedUserIds,
    String? errorKey,
  }) = _ChatState;
}

/// Per-screen cubit for the current user's marketplace conversations. Follows
/// the session stream so the chat list always reflects the signed-in account.
@injectable
class ChatCubit extends Cubit<ChatState> {
  ChatCubit(
    this._sessionRepository,
    this._conversationRepository,
    this._moderationRepository,
  ) : super(const ChatState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [ChatCubit] session stream error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  final ConversationRepository _conversationRepository;
  final ModerationRepository _moderationRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<List<ConversationModel>>? _conversationsSubscription;
  StreamSubscription<Set<String>>? _blockedSubscription;
  String? _userId;

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    if (userId == _userId && _conversationsSubscription != null) return;

    _userId = userId;
    _conversationsSubscription?.cancel();
    _conversationsSubscription = null;
    _blockedSubscription?.cancel();
    _blockedSubscription = null;

    if (userId == null) {
      emit(const ChatState(isLoading: false));
      return;
    }

    emit(state.copyWith(userId: userId));
    _subscribeToConversations(userId);
    _subscribeToBlockedUsers(userId);
  }

  void _subscribeToConversations(String userId) {
    emit(
      state.copyWith(isLoading: true, errorKey: null, conversations: const []),
    );
    _conversationsSubscription = _conversationRepository
        .watchConversations(userId)
        .listen(
          (conversations) => emit(
            state.copyWith(
              isLoading: false,
              conversations: conversations,
              errorKey: null,
            ),
          ),
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [ChatCubit] conversations stream error: $error');
            emit(
              state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)),
            );
          },
        );
  }

  void _subscribeToBlockedUsers(String userId) {
    _blockedSubscription = _moderationRepository
        .watchBlockedUserIds(userId)
        .listen(
          (ids) {
            if (setEquals(ids, state.blockedUserIds)) return;
            emit(state.copyWith(blockedUserIds: ids));
          },
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [ChatCubit] blocked users stream error: $error');
          },
        );
  }

  /// Safe to call repeatedly: cancels the previous subscription first.
  void retry() {
    final userId = _userId;
    if (userId == null) return;

    _conversationsSubscription?.cancel();
    _conversationsSubscription = null;
    _subscribeToConversations(userId);
  }

  @override
  Future<void> close() {
    _sessionSubscription?.cancel();
    _conversationsSubscription?.cancel();
    _blockedSubscription?.cancel();
    return super.close();
  }
}
