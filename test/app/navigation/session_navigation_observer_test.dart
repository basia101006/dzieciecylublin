import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/app/navigation/session_navigation_observer.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/app/session/presentation/cubit/session_cubit.dart';

void main() {
  group('sessionIdentityChanged', () {
    SessionState authenticated({
      required String userId,
      bool isAnonymous = false,
    }) {
      return SessionState.authenticated(
        session: UserSessionModel(
          userId: userId,
          email: null,
          isAnonymous: isAnonymous,
          sharedUser: null,
          isPro: false,
        ),
      );
    }

    const initial = SessionState.initial();
    const unauthenticated = SessionState.unauthenticated();
    const error = SessionState.error(errorKey: 'network_error');

    test('ignores transitions involving the initial state', () {
      expect(sessionIdentityChanged(initial, unauthenticated), isFalse);
      expect(
        sessionIdentityChanged(initial, authenticated(userId: 'a')),
        isFalse,
      );
      expect(sessionIdentityChanged(unauthenticated, initial), isFalse);
    });

    test(
      'same status kind without a user change is not an identity change',
      () {
        expect(
          sessionIdentityChanged(unauthenticated, unauthenticated),
          isFalse,
        );
        expect(sessionIdentityChanged(error, error), isFalse);
        expect(
          sessionIdentityChanged(
            authenticated(userId: 'a'),
            authenticated(userId: 'a'),
          ),
          isFalse,
        );
      },
    );

    test('guest upgrade (same userId, isAnonymous flips) is NOT a change', () {
      expect(
        sessionIdentityChanged(
          authenticated(userId: 'a', isAnonymous: true),
          authenticated(userId: 'a'),
        ),
        isFalse,
      );
    });

    test(
      'authenticated -> authenticated with a different userId IS a change',
      () {
        expect(
          sessionIdentityChanged(
            authenticated(userId: 'guest-1', isAnonymous: true),
            authenticated(userId: 'account-2'),
          ),
          isTrue,
        );
      },
    );

    test('signing in and signing out are identity changes', () {
      expect(
        sessionIdentityChanged(unauthenticated, authenticated(userId: 'a')),
        isTrue,
      );
      expect(
        sessionIdentityChanged(authenticated(userId: 'a'), unauthenticated),
        isTrue,
      );
    });

    test('session errors swap the root, so they count as identity changes', () {
      expect(sessionIdentityChanged(authenticated(userId: 'a'), error), isTrue);
      expect(sessionIdentityChanged(error, authenticated(userId: 'a')), isTrue);
      expect(sessionIdentityChanged(unauthenticated, error), isTrue);
    });
  });
}
