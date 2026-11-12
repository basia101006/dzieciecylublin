import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/moderation/data/repositories/moderation_repository.dart';
import 'package:myapp/app/moderation/presentation/cubit/blocked_user_cubit.dart';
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
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<Set<String>> blockedUsersController;

  setUp(() {
    sessionRepository = _MockSessionRepository();
    moderationRepository = _MockModerationRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    blockedUsersController = StreamController<Set<String>>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => moderationRepository.watchBlockedUserIds(any()),
    ).thenAnswer((_) => blockedUsersController.stream);
    when(
      () => moderationRepository.setBlocked(
        userId: any(named: 'userId'),
        blockedUserId: any(named: 'blockedUserId'),
        blocked: any(named: 'blocked'),
      ),
    ).thenAnswer((_) async {});
  });

  tearDown(() async {
    await sessionController.close();
    await blockedUsersController.close();
  });

  BlockedUserCubit buildCubit() =>
      BlockedUserCubit('peer-1', sessionRepository, moderationRepository);

  Future<void> authenticate() async {
    sessionController.add(_authenticatedStatus);
    await Future<void>.delayed(Duration.zero);
  }

  group('BlockedUserCubit', () {
    blocTest<BlockedUserCubit, BlockedUserState>(
      'mirrors the blocked list for the peer',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        blockedUsersController.add({'peer-1'});
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [BlockedUserState(isLoading: false, isBlocked: true)],
    );

    blocTest<BlockedUserCubit, BlockedUserState>(
      'blocks the peer optimistically',
      build: buildCubit,
      act: (cubit) async {
        await authenticate();
        blockedUsersController.add({});
        await Future<void>.delayed(Duration.zero);
        await cubit.toggleBlock();
      },
      skip: 0,
      expect: () => const [
        BlockedUserState(isLoading: false),
        BlockedUserState(isLoading: false, isBlocked: true, isSaving: true),
        BlockedUserState(isLoading: false, isBlocked: true),
      ],
      verify: (_) {
        verify(
          () => moderationRepository.setBlocked(
            userId: 'user-1',
            blockedUserId: 'peer-1',
            blocked: true,
          ),
        ).called(1);
      },
    );

    blocTest<BlockedUserCubit, BlockedUserState>(
      'rolls back when blocking fails',
      build: buildCubit,
      setUp: () {
        when(
          () => moderationRepository.setBlocked(
            userId: any(named: 'userId'),
            blockedUserId: any(named: 'blockedUserId'),
            blocked: any(named: 'blocked'),
          ),
        ).thenAnswer((_) async {
          throw Exception('network failed');
        });
      },
      act: (cubit) async {
        await authenticate();
        blockedUsersController.add({});
        await Future<void>.delayed(Duration.zero);
        await cubit.toggleBlock();
      },
      skip: 0,
      expect: () => const [
        BlockedUserState(isLoading: false),
        BlockedUserState(isLoading: false, isBlocked: true, isSaving: true),
        BlockedUserState(isLoading: false, errorKey: 'network_error'),
      ],
    );
  });
}
