import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/notification_preferences_repository.dart';
import '../../models/notification_channel.dart';
import '../../models/notification_preferences_model.dart';

part 'notification_preferences_cubit.freezed.dart';

@freezed
abstract class NotificationPreferencesState
    with _$NotificationPreferencesState {
  const factory NotificationPreferencesState({
    @Default(true) bool isLoading,
    @Default(NotificationPreferences()) NotificationPreferences preferences,
    @Default(false) bool isSaving,
    String? errorKey,
  }) = _NotificationPreferencesState;
}

/// Per-screen cubit for the notification channel settings on the profile.
@injectable
class NotificationPreferencesCubit extends Cubit<NotificationPreferencesState> {
  NotificationPreferencesCubit(
    this._sessionRepository,
    this._preferencesRepository,
  ) : super(const NotificationPreferencesState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [NotificationPreferencesCubit] session error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  final NotificationPreferencesRepository _preferencesRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<NotificationPreferences>? _preferencesSubscription;
  String? _userId;

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    if (userId == _userId && _preferencesSubscription != null) return;

    _userId = userId;
    _preferencesSubscription?.cancel();
    _preferencesSubscription = null;

    if (userId == null) {
      emit(const NotificationPreferencesState(isLoading: false));
      return;
    }

    _subscribeToPreferences(userId);
  }

  void _subscribeToPreferences(String userId) {
    emit(
      state.copyWith(
        isLoading: true,
        errorKey: null,
        preferences: const NotificationPreferences(),
      ),
    );
    _preferencesSubscription = _preferencesRepository
        .watchPreferences(userId)
        .listen(
          (preferences) => emit(
            state.copyWith(
              isLoading: false,
              preferences: preferences,
              errorKey: null,
            ),
          ),
          onError: (Object error, StackTrace stackTrace) {
            debugPrint(
              '❌ [NotificationPreferencesCubit] preferences error: $error',
            );
            emit(
              state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)),
            );
          },
        );
  }

  Future<bool> setMessages(NotificationChannel channel) {
    return _save(state.preferences.copyWith(messages: channel));
  }

  Future<bool> setListings(NotificationChannel channel) {
    return _save(state.preferences.copyWith(listings: channel));
  }

  Future<bool> setWatched(NotificationChannel channel) {
    return _save(state.preferences.copyWith(watched: channel));
  }

  Future<bool> setReservations(NotificationChannel channel) {
    return _save(state.preferences.copyWith(reservations: channel));
  }

  Future<bool> _save(NotificationPreferences next) async {
    final userId = _userId;
    if (userId == null || state.isSaving) return false;
    if (next == state.preferences) return true;

    final previous = state.preferences;
    emit(state.copyWith(preferences: next, isSaving: true, errorKey: null));
    try {
      await _preferencesRepository.savePreferences(userId, next);
      if (!isClosed) emit(state.copyWith(isSaving: false));
      return true;
    } catch (error, stackTrace) {
      debugPrint('❌ [NotificationPreferencesCubit] save error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!isClosed) {
        emit(
          state.copyWith(
            preferences: previous,
            isSaving: false,
            errorKey: mapErrorToKey(error),
          ),
        );
      }
      return false;
    }
  }

  /// Safe to call repeatedly: cancels the previous subscription first.
  void retry() {
    final userId = _userId;
    if (userId == null) return;

    _preferencesSubscription?.cancel();
    _preferencesSubscription = null;
    _subscribeToPreferences(userId);
  }

  @override
  Future<void> close() {
    _sessionSubscription?.cancel();
    _preferencesSubscription?.cancel();
    return super.close();
  }
}
