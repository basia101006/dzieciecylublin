import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../features/admin/data/repositories/admin_repository.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';

part 'admin_broadcast_cubit.freezed.dart';

enum BroadcastAudience { all, district, category }

@freezed
abstract class AdminBroadcastState with _$AdminBroadcastState {
  const factory AdminBroadcastState({
    @Default(true) bool isCheckingAccess,
    @Default(false) bool hasAccess,
    @Default(false) bool isSending,
    @Default('') String message,
    @Default(BroadcastAudience.all) BroadcastAudience audience,
    @Default('') String district,
    @Default('') String category,
    @Default(false) bool success,
    String? errorKey,
  }) = _AdminBroadcastState;
}

/// Sends a creator message to every user or to a narrower audience. Access and
/// delivery are validated again by the database function.
@injectable
class AdminBroadcastCubit extends Cubit<AdminBroadcastState> {
  AdminBroadcastCubit(this._sessionRepository, this._adminRepository)
    : super(const AdminBroadcastState()) {
    _loadAccess();
  }

  final SessionRepository _sessionRepository;
  final AdminRepository _adminRepository;

  Future<void> _loadAccess() async {
    final userId = _sessionRepository.current.sessionOrNull?.userId;
    if (userId == null) {
      emit(
        state.copyWith(
          isCheckingAccess: false,
          hasAccess: false,
          errorKey: 'admin_broadcast_forbidden',
        ),
      );
      return;
    }

    try {
      final isAdmin = await _adminRepository.isAdmin(userId);
      if (isClosed) return;
      emit(
        state.copyWith(
          isCheckingAccess: false,
          hasAccess: isAdmin,
          errorKey: isAdmin ? null : 'admin_broadcast_forbidden',
        ),
      );
    } catch (error) {
      debugPrint('❌ [AdminBroadcastCubit] access error: $error');
      if (!isClosed) {
        emit(
          state.copyWith(
            isCheckingAccess: false,
            hasAccess: false,
            errorKey: mapErrorToKey(error),
          ),
        );
      }
    }
  }

  void retry() {
    if (state.isSending) return;
    emit(state.copyWith(isCheckingAccess: true, errorKey: null));
    _loadAccess();
  }

  void messageChanged(String value) {
    emit(state.copyWith(message: value, errorKey: null));
  }

  void audienceChanged(BroadcastAudience value) {
    emit(
      state.copyWith(
        audience: value,
        district: '',
        category: '',
        errorKey: null,
      ),
    );
  }

  void districtChanged(String value) {
    emit(state.copyWith(district: value, errorKey: null));
  }

  void categoryChanged(String value) {
    emit(state.copyWith(category: value, errorKey: null));
  }

  Future<void> send() async {
    if (state.isSending || !state.hasAccess || state.success) return;

    final message = state.message.trim();
    if (message.isEmpty) {
      emit(state.copyWith(errorKey: 'admin_broadcast_message_required'));
      return;
    }

    if (state.audience == BroadcastAudience.district &&
        state.district.isEmpty) {
      emit(state.copyWith(errorKey: 'admin_broadcast_audience_required'));
      return;
    }
    if (state.audience == BroadcastAudience.category &&
        state.category.isEmpty) {
      emit(state.copyWith(errorKey: 'admin_broadcast_audience_required'));
      return;
    }

    final district = state.audience == BroadcastAudience.district
        ? state.district
        : null;
    final category = state.audience == BroadcastAudience.category
        ? state.category
        : null;

    emit(state.copyWith(isSending: true, errorKey: null));

    try {
      await _adminRepository.broadcastMessage(
        message: message,
        district: district,
        category: category,
      );
      if (!isClosed) emit(state.copyWith(isSending: false, success: true));
    } catch (error) {
      debugPrint('❌ [AdminBroadcastCubit] send error: $error');
      if (!isClosed) {
        emit(state.copyWith(isSending: false, errorKey: mapErrorToKey(error)));
      }
    }
  }
}

/// Keeps the compiler honest when new audiences are added.
String broadcastAudienceLabel(AppLocalizations l10n, BroadcastAudience value) {
  return switch (value) {
    BroadcastAudience.all => l10n.adminBroadcastAudienceAll,
    BroadcastAudience.district => l10n.adminBroadcastAudienceDistrict,
    BroadcastAudience.category => l10n.adminBroadcastAudienceCategory,
  };
}
