import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../features/profiles/models/shared_user_model.dart';
import '../../../../shared/error_messages.dart';
import '../../data/repositories/session_repository.dart';
import '../../models/session_status_model.dart';
import '../../models/user_session_model.dart';
import '../../models/user_tier.dart';

part 'session_cubit.freezed.dart';

@freezed
sealed class SessionState with _$SessionState {
  const SessionState._();

  const factory SessionState.initial() = SessionInitial;

  const factory SessionState.unauthenticated() = SessionUnauthenticated;

  const factory SessionState.authenticated({
    required UserSessionModel session,
  }) = SessionAuthenticated;

  const factory SessionState.error({required String errorKey}) = SessionError;

  bool get isInitial => this is SessionInitial;

  bool get isUnauthenticated => this is SessionUnauthenticated;

  bool get isAuthenticated => this is SessionAuthenticated;

  UserSessionModel? get sessionOrNull => switch (this) {
    SessionAuthenticated(:final session) => session,
    SessionInitial() || SessionUnauthenticated() || SessionError() => null,
  };

  String? get userIdOrNull => sessionOrNull?.userId;

  String? get emailOrNull => sessionOrNull?.email;

  SharedUserModel? get sharedUserOrNull => sessionOrNull?.sharedUser;

  bool get isAnonymousUser => sessionOrNull?.isAnonymous ?? false;

  /// Raw tri-state Pro entitlement: `null` while undetermined (or when there
  /// is no session). Use it to gate free-tier CTAs (`isProOrNull == false`)
  /// so the undetermined window shows neither free CTAs nor Pro UI.
  bool? get isProOrNull => sessionOrNull?.isPro;

  /// True only for a confirmed Pro entitlement — `null` (undetermined) is
  /// not Pro yet.
  bool get isProUser => sessionOrNull?.isPro == true;

  /// True once the subscription status of the current session is known.
  bool get isProResolved => sessionOrNull?.isPro != null;

  AccountKind get accountKind =>
      sessionOrNull?.accountKind ?? AccountKind.guest;

  /// `null` while the authenticated session's entitlement is undetermined.
  /// Without a session the most restrictive tier (guest) applies, as before.
  LimitAccessState? get limitAccessState {
    final session = sessionOrNull;
    if (session == null) return LimitAccessState.guest;
    return session.limitAccessState;
  }

  String? get displayNameOrNull => sessionOrNull?.displayNameOrNull;

  bool get shouldShowRegisterCTA =>
      sessionOrNull?.shouldShowRegisterCTA ?? false;

  bool get shouldShowProtectProBanner =>
      sessionOrNull?.shouldShowProtectProBanner ?? false;

  String? get errorKeyOrNull => switch (this) {
    SessionError(:final errorKey) => errorKey,
    SessionInitial() ||
    SessionUnauthenticated() ||
    SessionAuthenticated() => null,
  };
}

@LazySingleton()
class SessionCubit extends Cubit<SessionState> {
  SessionCubit(this._sessionRepository) : super(const SessionState.initial()) {
    _subscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [SessionCubit] Stream error: $error');
        emit(SessionState.error(errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  StreamSubscription<SessionStatusModel>? _subscription;

  Future<void> refresh() => _sessionRepository.refresh();

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(const SessionState.initial());
      return;
    }

    if (status.isUnauthenticated) {
      emit(const SessionState.unauthenticated());
      return;
    }

    emit(SessionState.authenticated(session: status.sessionOrNull!));
  }
}
