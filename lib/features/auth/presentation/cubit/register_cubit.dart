import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../shared/error_messages.dart';
import '../../data/repositories/auth_repository.dart';

part 'register_cubit.freezed.dart';

@freezed
abstract class RegisterState with _$RegisterState {
  const factory RegisterState({
    @Default(false) bool isLoading,
    String? errorKey,
  }) = _RegisterState;
}

@injectable
class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this._authRepository) : super(const RegisterState());

  final AuthRepository _authRepository;

  Future<void> register({
    required String email,
    required String password,
  }) async {
    if (state.isLoading) return;

    emit(state.copyWith(isLoading: true, errorKey: null));

    // A guest registering from the profile upgrades the same `user.id`; a
    // signed-out user creating an account from login gets a brand-new user.
    final isGuestUpgrade =
        _authRepository.currentPrincipal?.isAnonymous ?? false;

    try {
      if (isGuestUpgrade) {
        await _authRepository.upgradeAnonymousWithEmail(
          email: email.trim(),
          password: password,
        );
      } else {
        await _authRepository.registerWithEmail(
          email: email.trim(),
          password: password,
        );
      }
      // The upgrade changes session details and can close this screen before
      // the repository call finishes.
      if (isClosed) return;

      emit(state.copyWith(isLoading: false));
    } catch (error) {
      debugPrint('❌ [RegisterCubit] register error: $error');
      if (isClosed) return;

      emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
    }
  }
}
