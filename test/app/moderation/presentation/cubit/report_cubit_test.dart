import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/moderation/data/repositories/moderation_repository.dart';
import 'package:myapp/app/moderation/presentation/cubit/report_cubit.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockModerationRepository extends Mock implements ModerationRepository {}

const _authenticatedStatus = SessionStatusModel.authenticated(
  session: UserSessionModel(
    userId: 'user-1',
    email: 'anna@example.com',
    isAnonymous: false,
    sharedUser: null,
    isPro: false,
  ),
);

void main() {
  late SessionRepository sessionRepository;
  late ModerationRepository moderationRepository;

  setUp(() {
    sessionRepository = _MockSessionRepository();
    moderationRepository = _MockModerationRepository();
    when(() => sessionRepository.current).thenReturn(_authenticatedStatus);
    when(
      () => moderationRepository.submitReport(
        reporterId: any(named: 'reporterId'),
        targetType: any(named: 'targetType'),
        targetId: any(named: 'targetId'),
        reason: any(named: 'reason'),
        details: any(named: 'details'),
      ),
    ).thenAnswer((_) async {});
  });

  ReportCubit buildCubit() =>
      ReportCubit(sessionRepository, moderationRepository);

  Future<bool> submit(ReportCubit cubit) => cubit.submit(
    targetType: 'listing',
    targetId: 'listing-1',
    reason: 'Spam',
    details: '  Powtarzające się ogłoszenie  ',
  );

  group('ReportCubit', () {
    blocTest<ReportCubit, ReportState>(
      'submits a report for the signed-in user',
      build: buildCubit,
      act: (cubit) => submit(cubit),
      expect: () => const [
        ReportState(isSubmitting: true),
        ReportState(submitted: true),
      ],
      verify: (_) {
        verify(
          () => moderationRepository.submitReport(
            reporterId: 'user-1',
            targetType: 'listing',
            targetId: 'listing-1',
            reason: 'Spam',
            details: 'Powtarzające się ogłoszenie',
          ),
        ).called(1);
      },
    );

    blocTest<ReportCubit, ReportState>(
      'reports a missing session without calling the repository',
      build: buildCubit,
      setUp: () {
        when(
          () => sessionRepository.current,
        ).thenReturn(const SessionStatusModel.unauthenticated());
      },
      act: (cubit) => submit(cubit),
      expect: () => const [ReportState(errorKey: 'report_session_missing')],
      verify: (_) {
        verifyNever(
          () => moderationRepository.submitReport(
            reporterId: any(named: 'reporterId'),
            targetType: any(named: 'targetType'),
            targetId: any(named: 'targetId'),
            reason: any(named: 'reason'),
            details: any(named: 'details'),
          ),
        );
      },
    );

    blocTest<ReportCubit, ReportState>(
      'surfaces repository errors',
      build: buildCubit,
      setUp: () {
        when(
          () => moderationRepository.submitReport(
            reporterId: any(named: 'reporterId'),
            targetType: any(named: 'targetType'),
            targetId: any(named: 'targetId'),
            reason: any(named: 'reason'),
            details: any(named: 'details'),
          ),
        ).thenAnswer((_) async {
          throw Exception('network failed');
        });
      },
      act: (cubit) => submit(cubit),
      expect: () => const [
        ReportState(isSubmitting: true),
        ReportState(errorKey: 'network_error'),
      ],
    );
  });
}
