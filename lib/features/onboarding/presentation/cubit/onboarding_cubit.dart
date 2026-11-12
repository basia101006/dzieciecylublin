import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../shared/error_messages.dart';
import '../../data/repositories/onboarding_repository.dart';

part 'onboarding_cubit.freezed.dart';

@freezed
abstract class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    @Default(true) bool isLoading,
    @Default(false) bool isCompleted,
    @Default(false) bool isSaving,
    String? errorKey,
  }) = _OnboardingState;
}

/// Decides whether the first-launch onboarding slides should be shown. The
/// flag is stored locally, so guests and signed-in users share one experience.
@injectable
class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._repository) : super(const OnboardingState()) {
    _load();
  }

  final OnboardingRepository _repository;

  Future<void> _load() async {
    try {
      final completed = await _repository.isCompleted();
      if (!isClosed) {
        emit(OnboardingState(isLoading: false, isCompleted: completed));
      }
    } catch (error) {
      debugPrint('❌ [OnboardingCubit] load error: $error');
      if (!isClosed) {
        emit(OnboardingState(isLoading: false, errorKey: mapErrorToKey(error)));
      }
    }
  }

  Future<void> complete() async {
    if (state.isSaving) return;

    emit(state.copyWith(isSaving: true, errorKey: null));
    try {
      await _repository.markCompleted();
      if (!isClosed) {
        emit(const OnboardingState(isLoading: false, isCompleted: true));
      }
    } catch (error) {
      debugPrint('❌ [OnboardingCubit] complete error: $error');
      if (!isClosed) {
        emit(state.copyWith(isSaving: false, errorKey: mapErrorToKey(error)));
      }
    }
  }

  /// Safe to call repeatedly: reloads the persisted flag.
  Future<void> retry() async {
    emit(const OnboardingState());
    await _load();
  }
}
