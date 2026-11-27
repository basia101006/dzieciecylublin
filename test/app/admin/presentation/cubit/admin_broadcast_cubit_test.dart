import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:myapp/app/admin/presentation/cubit/admin_broadcast_cubit.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/admin/data/repositories/admin_repository.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late _MockSessionRepository sessionRepository;
  late _MockAdminRepository adminRepository;

  const session = UserSessionModel(
    userId: 'admin-1',
    email: null,
    isAnonymous: false,
    sharedUser: null,
    isPro: false,
  );

  setUp(() {
    sessionRepository = _MockSessionRepository();
    adminRepository = _MockAdminRepository();
    when(
      () => sessionRepository.current,
    ).thenReturn(const SessionStatusModel.authenticated(session: session));
  });

  AdminBroadcastCubit buildAdminCubit({bool isAdmin = true}) {
    when(
      () => adminRepository.isAdmin('admin-1'),
    ).thenAnswer((_) async => isAdmin);
    when(
      () => adminRepository.broadcastMessage(
        message: any(named: 'message'),
        district: any(named: 'district'),
        category: any(named: 'category'),
      ),
    ).thenAnswer((_) async => 1);
    return AdminBroadcastCubit(sessionRepository, adminRepository);
  }

  blocTest<AdminBroadcastCubit, AdminBroadcastState>(
    'blocks non-admins from sending',
    build: () => buildAdminCubit(isAdmin: false),
    wait: const Duration(milliseconds: 10),
    act: (cubit) async {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      cubit.messageChanged('Hello');
      await cubit.send();
    },
    verify: (cubit) {
      expect(cubit.state.hasAccess, isFalse);
      expect(cubit.state.success, isFalse);
      verifyNever(
        () => adminRepository.broadcastMessage(
          message: any(named: 'message'),
          district: any(named: 'district'),
          category: any(named: 'category'),
        ),
      );
    },
  );

  blocTest<AdminBroadcastCubit, AdminBroadcastState>(
    'requires a message before sending',
    build: buildAdminCubit,
    wait: const Duration(milliseconds: 10),
    act: (cubit) async {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      await cubit.send();
    },
    verify: (cubit) {
      expect(cubit.state.errorKey, 'admin_broadcast_message_required');
      verifyNever(
        () => adminRepository.broadcastMessage(
          message: any(named: 'message'),
          district: any(named: 'district'),
          category: any(named: 'category'),
        ),
      );
    },
  );

  blocTest<AdminBroadcastCubit, AdminBroadcastState>(
    'requires a district when the audience is a district',
    build: buildAdminCubit,
    wait: const Duration(milliseconds: 10),
    act: (cubit) async {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      cubit.messageChanged('Hello');
      cubit.audienceChanged(BroadcastAudience.district);
      return cubit.send();
    },
    verify: (cubit) {
      expect(cubit.state.errorKey, 'admin_broadcast_audience_required');
      verifyNever(
        () => adminRepository.broadcastMessage(
          message: any(named: 'message'),
          district: any(named: 'district'),
          category: any(named: 'category'),
        ),
      );
    },
  );

  blocTest<AdminBroadcastCubit, AdminBroadcastState>(
    'sends to every user by default',
    build: buildAdminCubit,
    wait: const Duration(milliseconds: 10),
    act: (cubit) async {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      cubit.messageChanged('  Hello Mums  ');
      await cubit.send();
    },
    verify: (cubit) {
      expect(cubit.state.success, isTrue);
      expect(cubit.state.isSending, isFalse);
      verify(
        () => adminRepository.broadcastMessage(
          message: 'Hello Mums',
          district: null,
          category: null,
        ),
      ).called(1);
    },
  );

  blocTest<AdminBroadcastCubit, AdminBroadcastState>(
    'sends to a selected district',
    build: buildAdminCubit,
    wait: const Duration(milliseconds: 10),
    act: (cubit) async {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      cubit.messageChanged('Hello Bronowice');
      cubit.audienceChanged(BroadcastAudience.district);
      cubit.districtChanged('Bronowice');
      await cubit.send();
    },
    verify: (cubit) {
      expect(cubit.state.success, isTrue);
      verify(
        () => adminRepository.broadcastMessage(
          message: 'Hello Bronowice',
          district: 'Bronowice',
          category: null,
        ),
      ).called(1);
    },
  );

  blocTest<AdminBroadcastCubit, AdminBroadcastState>(
    'reports a failed send without leaving the form',
    build: () {
      when(
        () => adminRepository.isAdmin('admin-1'),
      ).thenAnswer((_) async => true);
      when(
        () => adminRepository.broadcastMessage(
          message: any(named: 'message'),
          district: any(named: 'district'),
          category: any(named: 'category'),
        ),
      ).thenThrow(Exception('boom'));
      return AdminBroadcastCubit(sessionRepository, adminRepository);
    },
    wait: const Duration(milliseconds: 10),
    act: (cubit) async {
      await Future<void>.delayed(const Duration(milliseconds: 10));
      cubit.messageChanged('Hello');
      await cubit.send();
    },
    verify: (cubit) {
      expect(cubit.state.success, isFalse);
      expect(cubit.state.isSending, isFalse);
      expect(cubit.state.errorKey, 'unknown_error');
    },
  );
}
