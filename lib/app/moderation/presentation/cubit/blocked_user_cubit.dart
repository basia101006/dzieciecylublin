import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../shared/error_messages.dart';
import '../../../session/data/repositories/session_repository.dart';
import '../../../session/models/session_status_model.dart';
import '../../data/repositories/moderation_repository.dart';

part 'blocked_user_cubit.freezed.dart';

@freezed
abstract class BlockedUserState with _$BlockedUserState {
  const factory BlockedUserState({
    @Default(true) bool isLoading,
    @Default(false) bool isBlocked,
    @Default(false) bool isSaving,
    String? errorKey,
  }) = _BlockedUserState;
}

/// Per-thread cubit that tracks whether the current user blocked the peer.
/// Blocking is enforced server-side; this cubit only mirrors the state.
@injectable
class BlockedUserCubit extends Cubit<BlockedUserState> {
  BlockedUserCubit(
    @factoryParam this.blockedUserId,
    this._sessionRepository,
    this._moderationRepository,
  ) : super(const BlockedUserState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [BlockedUserCubit] session stream error: $error');
      },
    );
  }

  final String blockedUserId;
  final SessionRepository _sessionRepository;
  final ModerationRepository _moderationRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<Set<String>>? _blockedSubscription;
  String? _userId;

  void _onSessionChanged(SessionStatusModel status) {
    final userId = status.sessionOrNull?.userId;
    if (userId == _userId && _blockedSubscription != null) return;

    _userId = userId;
    _blockedSubscription?.cancel();
    _blockedSubscription = null;

    if (userId == null) {
      emit(const BlockedUserState(isLoading: false));
      return;
    }

    _blockedSubscription = _moderationRepository
        .watchBlockedUserIds(userId)
        .listen(
          (ids) {
            emit(
              state.copyWith(
                isLoading: false,
                isBlocked: ids.contains(blockedUserId),
                errorKey: null,
              ),
            );
          },
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [BlockedUserCubit] blocked stream error: $error');
            emit(
              state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)),
            );
          },
        );
  }

  Future<void> toggleBlock() async {
    final userId = _userId;
    if (userId == null || state.isSaving) return;

    final target = !state.isBlocked;
    emit(state.copyWith(isSaving: true, isBlocked: target, errorKey: null));
    try {
      await _moderationRepository.setBlocked(
        userId: userId,
        blockedUserId: blockedUserId,
        blocked: target,
      );
      if (!isClosed) emit(state.copyWith(isSaving: false));
    } catch (error) {
      debugPrint('❌ [BlockedUserCubit] toggleBlock error: $error');
      if (!isClosed) {
        emit(
          state.copyWith(
            isSaving: false,
            isBlocked: !target,
            errorKey: mapErrorToKey(error),
          ),
        );
      }
    }
  }

  @override
  Future<void> close() {
    _sessionSubscription?.cancel();
    _blockedSubscription?.cancel();
    return super.close();
  }
}
