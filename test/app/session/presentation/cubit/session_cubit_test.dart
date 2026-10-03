import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/app/session/models/user_tier.dart';
import 'package:myapp/app/session/presentation/cubit/session_cubit.dart';

class _FakeSessionRepository implements SessionRepository {
  final _controller = StreamController<SessionStatusModel>.broadcast();
  var _current = const SessionStatusModel.loading();
  var refreshCount = 0;

  @override
  Stream<SessionStatusModel> get sessionStream => _controller.stream;

  @override
  SessionStatusModel get current => _current;

  @override
  Future<void> refresh() async {
    refreshCount++;
  }

  @override
  void dispose() {
    _controller.close();
  }

  void emitStatus(SessionStatusModel status) {
    _current = status;
    _controller.add(status);
  }

  void emitError(Object error) {
    _controller.addError(error, StackTrace.current);
  }
}

void main() {
  group('SessionCubit', () {
    late _FakeSessionRepository sessionRepository;

    setUp(() {
      sessionRepository = _FakeSessionRepository();
    });

    blocTest<SessionCubit, SessionState>(
      'emits unauthenticated when repository reports no session',
      build: () => SessionCubit(sessionRepository),
      act: (_) => sessionRepository.emitStatus(
        const SessionStatusModel.unauthenticated(),
      ),
      expect: () => const [SessionState.unauthenticated()],
    );

    blocTest<SessionCubit, SessionState>(
      'emits authenticated when repository reports a session',
      build: () => SessionCubit(sessionRepository),
      act: (_) => sessionRepository.emitStatus(
        const SessionStatusModel.authenticated(
          session: UserSessionModel(
            userId: 'user-1',
            email: null,
            isAnonymous: true,
            sharedUser: null,
            // Cold-start shape: the entitlement fetch has not resolved yet.
            isPro: null,
          ),
        ),
      ),
      expect: () => const [
        SessionState.authenticated(
          session: UserSessionModel(
            userId: 'user-1',
            email: null,
            isAnonymous: true,
            sharedUser: null,
            isPro: null,
          ),
        ),
      ],
    );

    group('tri-state pro getters', () {
      SessionState authenticatedWith({required bool? isPro}) {
        return SessionState.authenticated(
          session: UserSessionModel(
            userId: 'user-1',
            email: null,
            isAnonymous: true,
            sharedUser: null,
            isPro: isPro,
          ),
        );
      }

      test('undetermined entitlement is neither pro nor free', () {
        final state = authenticatedWith(isPro: null);

        expect(state.isProOrNull, isNull);
        expect(state.isProUser, isFalse);
        expect(state.isProResolved, isFalse);
        // Neutral loading tier: neither free-tier CTAs nor Pro UI may gate
        // on this window.
        expect(state.limitAccessState, isNull);
        expect(state.shouldShowProtectProBanner, isFalse);
      });

      test('resolved false maps to the account-kind tier', () {
        final state = authenticatedWith(isPro: false);

        expect(state.isProOrNull, isFalse);
        expect(state.isProUser, isFalse);
        expect(state.isProResolved, isTrue);
        expect(state.limitAccessState, LimitAccessState.guest);
      });

      test('resolved true maps to pro tier and protect banner for guests', () {
        final state = authenticatedWith(isPro: true);

        expect(state.isProUser, isTrue);
        expect(state.isProResolved, isTrue);
        expect(state.limitAccessState, LimitAccessState.pro);
        expect(state.shouldShowProtectProBanner, isTrue);
      });
    });

    blocTest<SessionCubit, SessionState>(
      'emits error when repository stream fails',
      build: () => SessionCubit(sessionRepository),
      act: (_) => sessionRepository.emitError(Exception('network failed')),
      expect: () => const [SessionState.error(errorKey: 'network_error')],
    );

    test('refresh delegates to repository', () async {
      final cubit = SessionCubit(sessionRepository);

      await cubit.refresh();

      expect(sessionRepository.refreshCount, 1);
      await cubit.close();
      sessionRepository.dispose();
    });
  });
}
