import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:myapp/app/admin/presentation/cubit/admin_access_cubit.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/admin/data/repositories/admin_repository.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late _MockSessionRepository sessionRepository;
  late _MockAdminRepository adminRepository;
  late StreamController<SessionStatusModel> sessionController;

  SessionStatusModel authenticated(String userId) {
    return SessionStatusModel.authenticated(
      session: UserSessionModel(
        userId: userId,
        email: null,
        isAnonymous: false,
        sharedUser: null,
        isPro: false,
      ),
    );
  }

  setUp(() {
    sessionRepository = _MockSessionRepository();
    adminRepository = _MockAdminRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => sessionRepository.current,
    ).thenReturn(authenticated('user-1'));
  });

  tearDown(() => sessionController.close());

  blocTest<AdminAccessCubit, AdminAccessState>(
    'grants access when the repository confirms the admin',
    build: () {
      when(
        () => adminRepository.isAdmin('user-1'),
      ).thenAnswer((_) async => true);
      return AdminAccessCubit(sessionRepository, adminRepository);
    },
    wait: const Duration(milliseconds: 10),
    verify: (cubit) => expect(cubit.state.isAdmin, isTrue),
  );

  blocTest<AdminAccessCubit, AdminAccessState>(
    'keeps access hidden for regular users',
    build: () {
      when(
        () => adminRepository.isAdmin('user-1'),
      ).thenAnswer((_) async => false);
      return AdminAccessCubit(sessionRepository, adminRepository);
    },
    wait: const Duration(milliseconds: 10),
    verify: (cubit) => expect(cubit.state.isAdmin, isFalse),
  );

  blocTest<AdminAccessCubit, AdminAccessState>(
    're-checks access when the signed-in user changes',
    build: () {
      when(
        () => adminRepository.isAdmin('user-1'),
      ).thenAnswer((_) async => true);
      when(
        () => adminRepository.isAdmin('user-2'),
      ).thenAnswer((_) async => false);
      return AdminAccessCubit(sessionRepository, adminRepository);
    },
    act: (cubit) async {
      await Future<void>.delayed(Duration.zero);
      sessionController.add(authenticated('user-2'));
      await Future<void>.delayed(const Duration(milliseconds: 10));
    },
    verify: (cubit) {
      expect(cubit.state.isAdmin, isFalse);
      verify(() => adminRepository.isAdmin('user-2')).called(1);
    },
  );
}
