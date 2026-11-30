import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/conversation_repository.dart';

part 'listing_contact_cubit.freezed.dart';

@freezed
abstract class ListingContactState with _$ListingContactState {
  const factory ListingContactState({
    @Default(false) bool isSending,
    @Default(false) bool isSent,
    String? errorKey,
  }) = _ListingContactState;
}

/// Sends the automatic "buy now" message to a listing's seller. The message
/// text is provided by the UI so this cubit never owns user-facing copy.
@injectable
class ListingContactCubit extends Cubit<ListingContactState> {
  ListingContactCubit(this._sessionRepository, this._conversationRepository)
    : super(const ListingContactState());

  final SessionRepository _sessionRepository;
  final ConversationRepository _conversationRepository;

  Future<void> sendBuyNowMessage({
    required String sellerId,
    required String listingId,
    required String listingTitle,
    required String message,
  }) async {
    if (state.isSending) return;

    final session = _sessionRepository.current.sessionOrNull;
    final userId = session?.userId;
    if (userId == null) {
      emit(state.copyWith(errorKey: 'listing_contact_session_missing'));
      return;
    }
    if (session?.isAnonymous ?? false) {
      emit(state.copyWith(errorKey: 'guest_action_requires_account'));
      return;
    }

    // A seller cannot buy from themselves, so block it before touching the
    // conversation stream.
    if (sellerId.isEmpty || sellerId == userId) {
      emit(state.copyWith(errorKey: 'listing_contact_own_listing'));
      return;
    }

    emit(state.copyWith(isSending: true, errorKey: null));
    try {
      await _conversationRepository.sendMessage(
        buyerId: userId,
        sellerId: sellerId,
        listingId: listingId,
        listingTitle: listingTitle,
        message: message,
      );
      if (!isClosed) {
        emit(state.copyWith(isSending: false, isSent: true));
      }
    } catch (error) {
      debugPrint('❌ [ListingContactCubit] sendBuyNowMessage error: $error');
      if (!isClosed) {
        emit(state.copyWith(isSending: false, errorKey: mapErrorToKey(error)));
      }
    }
  }
}
