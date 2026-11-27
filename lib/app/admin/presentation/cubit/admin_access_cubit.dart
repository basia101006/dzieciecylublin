import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../app/session/data/repositories/session_repository.dart';
import '../../../../app/session/models/session_status_model.dart';
import '../../../../features/admin/data/repositories/admin_repository.dart';

part 'admin_access_cubit.freezed.dart';

@freezed
abstract class AdminAccessState with _$AdminAccessState {
  const factory AdminAccessState({@Default(false) bool isAdmin}) =
      _AdminAccessState;
}

/// Tracks whether the signed-in user may see creator-only tools. The database
/// remains the source of truth; this only hides UI from regular users.
@injectable
class AdminAccessCubit extends Cubit<AdminAccessState> {
  AdminAccessCubit(this._sessionRepository, this._adminRepository)
    : super(const AdminAccessState()) {
    _subscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
    );
    _onSessionChanged(_sessionRepository.current);
  }

  final SessionRepository _sessionRepository;
  final AdminRepository _adminRepository;

  StreamSubscription<SessionStatusModel>? _subscription;
  String? _checkedUserId;

  Future<void> _onSessionChanged(SessionStatusModel status) async {
    final userId = status.sessionOrNull?.userId;
    if (userId == null) {
      _checkedUserId = null;
      if (!isClosed) emit(const AdminAccessState());
      return;
    }

    if (userId == _checkedUserId) return;
    _checkedUserId = userId;

    try {
      final isAdmin = await _adminRepository.isAdmin(userId);
      if (!isClosed) emit(AdminAccessState(isAdmin: isAdmin));
    } catch (error) {
      debugPrint('❌ [AdminAccessCubit] load error: $error');
      if (!isClosed) emit(const AdminAccessState());
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
