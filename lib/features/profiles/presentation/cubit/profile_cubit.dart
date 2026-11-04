import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/shared_user_repository.dart';
import '../../data/repositories/user_profile_repository.dart';
import '../../models/user_profile_model.dart';

part 'profile_cubit.freezed.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(true) bool isLoading,
    @Default(false) bool isSaving,
    UserProfileModel? profile,
    String? errorKey,
    String? successKey,
  }) = _ProfileState;
}

/// Session-global profile state: follows the current user and the app-specific
/// profile row so every profile screen sees the same data. Registered as a
/// singleton because it is session state, not per-screen UI state.
@lazySingleton
class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit(
    this._sessionRepository,
    this._userProfileRepository,
    this._sharedUserRepository,
  ) : super(const ProfileState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [ProfileCubit] session stream error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  final UserProfileRepository _userProfileRepository;
  final SharedUserRepository _sharedUserRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<UserProfileModel>? _profileSubscription;
  String? _userId;

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    if (userId == _userId && _profileSubscription != null) return;

    _userId = userId;
    _profileSubscription?.cancel();
    _profileSubscription = null;

    if (userId == null) {
      emit(const ProfileState(isLoading: false));
      return;
    }

    _subscribeToProfile(userId);
  }

  void _subscribeToProfile(String userId) {
    emit(state.copyWith(isLoading: true, errorKey: null, profile: null));
    _profileSubscription = _userProfileRepository
        .watchProfile(userId)
        .listen(
          (profile) => emit(
            state.copyWith(
              isLoading: false,
              profile: profile,
              errorKey: null,
            ),
          ),
          onError: (Object error, StackTrace stackTrace) {
            debugPrint('❌ [ProfileCubit] profile stream error: $error');
            emit(
              state.copyWith(
                isLoading: false,
                errorKey: mapErrorToKey(error),
              ),
            );
          },
        );
  }

  /// Safe to call repeatedly: cancels the previous subscription first.
  void retry() {
    final userId = _userId;
    if (userId == null) return;

    _profileSubscription?.cancel();
    _profileSubscription = null;
    _subscribeToProfile(userId);
  }

  Future<void> save({
    required String firstName,
    required String lastName,
    required String district,
    required String phone,
    required String childrenInfo,
    required String avatarEmoji,
    required String gender,
  }) async {
    if (state.isSaving) return;

    final userId = _userId;
    if (userId == null) {
      emit(state.copyWith(errorKey: 'profile_session_missing'));
      return;
    }

    emit(state.copyWith(isSaving: true, errorKey: null, successKey: null));

    try {
      // `first_name` stays in the shared cross-app table; the rest is
      // app-specific and lives in the app profile row.
      await _sharedUserRepository.updateFirstName(
        userId: userId,
        firstName: firstName,
      );
      await _userProfileRepository.saveProfile(
        userId: userId,
        lastName: lastName,
        district: district,
        phone: phone,
        childrenInfo: childrenInfo,
        avatarEmoji: avatarEmoji,
        gender: gender,
      );
      emit(state.copyWith(isSaving: false, successKey: 'profile_saved'));
    } catch (error) {
      debugPrint('❌ [ProfileCubit] save error: $error');
      emit(state.copyWith(isSaving: false, errorKey: mapErrorToKey(error)));
    }
  }

  void clearFeedback() {
    if (state.errorKey == null && state.successKey == null) return;
    emit(state.copyWith(errorKey: null, successKey: null));
  }

  @override
  Future<void> close() {
    _sessionSubscription?.cancel();
    _profileSubscription?.cancel();
    return super.close();
  }
}
