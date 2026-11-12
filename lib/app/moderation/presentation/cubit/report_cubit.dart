import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../shared/error_messages.dart';
import '../../../session/data/repositories/session_repository.dart';
import '../../../session/models/session_status_model.dart';
import '../../data/repositories/moderation_repository.dart';

part 'report_cubit.freezed.dart';

@freezed
abstract class ReportState with _$ReportState {
  const factory ReportState({
    @Default(false) bool isSubmitting,
    @Default(false) bool submitted,
    String? errorKey,
  }) = _ReportState;
}

/// Per-dialog cubit for submitting a moderation report. The caller keeps the
/// dialog open until [ReportState.submitted] becomes true.
@injectable
class ReportCubit extends Cubit<ReportState> {
  ReportCubit(this._sessionRepository, this._moderationRepository)
    : super(const ReportState());

  final SessionRepository _sessionRepository;
  final ModerationRepository _moderationRepository;

  Future<bool> submit({
    required String targetType,
    required String targetId,
    required String reason,
    required String details,
  }) async {
    if (state.isSubmitting || state.submitted) return false;

    final reporterId = _sessionRepository.current.sessionOrNull?.userId;
    if (reporterId == null) {
      emit(const ReportState(errorKey: 'report_session_missing'));
      return false;
    }

    emit(const ReportState(isSubmitting: true));
    try {
      await _moderationRepository.submitReport(
        reporterId: reporterId,
        targetType: targetType,
        targetId: targetId,
        reason: reason,
        details: details.trim(),
      );
      if (isClosed) return false;
      emit(const ReportState(submitted: true));
      return true;
    } catch (error) {
      debugPrint('❌ [ReportCubit] submit error: $error');
      if (isClosed) return false;
      emit(ReportState(errorKey: mapErrorToKey(error)));
      return false;
    }
  }
}
