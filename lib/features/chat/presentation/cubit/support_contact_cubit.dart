import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/conversation_repository.dart';
import '../../models/conversation_model.dart';

part 'support_contact_cubit.freezed.dart';

@freezed
abstract class SupportContactState with _$SupportContactState {
  const factory SupportContactState({
    @Default(false) bool isOpening,
    String? errorKey,
  }) = _SupportContactState;
}

/// Opens the "contact the app owner" chat. The conversation is a regular chat
/// thread without a listing, created once per user by an RPC.
@injectable
class SupportContactCubit extends Cubit<SupportContactState> {
  SupportContactCubit(this._sessionRepository, this._conversationRepository)
    : super(const SupportContactState());

  final SessionRepository _sessionRepository;
  final ConversationRepository _conversationRepository;

  Future<({ConversationModel conversation, String peerId})?> open() async {
    if (state.isOpening) return null;

    final userId = _sessionRepository.current.sessionOrNull?.userId;
    if (userId == null) {
      emit(state.copyWith(errorKey: 'support_session_missing'));
      return null;
    }

    emit(state.copyWith(isOpening: true, errorKey: null));
    try {
      final result = await _conversationRepository.openSupportConversation(
        userId,
      );
      if (!isClosed) emit(state.copyWith(isOpening: false));
      return result;
    } catch (error, stackTrace) {
      debugPrint('❌ [SupportContactCubit] open error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!isClosed) {
        emit(
          state.copyWith(isOpening: false, errorKey: mapErrorToKey(error)),
        );
      }
      return null;
    }
  }
}
