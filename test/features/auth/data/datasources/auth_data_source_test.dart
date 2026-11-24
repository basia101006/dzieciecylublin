import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/auth/data/datasources/auth_data_source.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _MockSupabaseClient extends Mock implements SupabaseClient {}

class _MockGoTrueClient extends Mock implements GoTrueClient {}

class _MockFunctionsClient extends Mock implements FunctionsClient {}

class _FakeUserResponse extends Fake implements UserResponse {}

class _FakeFunctionResponse extends Fake implements FunctionResponse {}

void main() {
  late SupabaseClient supabaseClient;
  late GoTrueClient auth;
  late FunctionsClient functions;
  late StreamController<AuthState> authStateController;
  late SupabaseAuthDataSource dataSource;

  final guestUser = User(
    id: 'guest-1',
    appMetadata: const {},
    userMetadata: const {},
    aud: 'authenticated',
    createdAt: '2026-01-01T00:00:00Z',
    isAnonymous: true,
  );
  final guestSession = Session(
    accessToken: 'guest-token',
    tokenType: 'bearer',
    user: guestUser,
  );
  final recoveredUser = User(
    id: 'recovered-1',
    appMetadata: const {},
    userMetadata: const {},
    aud: 'authenticated',
    createdAt: '2026-01-01T00:00:00Z',
    email: 'user@example.com',
  );
  final recoverySession = Session(
    accessToken: 'recovery-token',
    tokenType: 'bearer',
    user: recoveredUser,
  );
  final registeredUser = User(
    id: 'registered-1',
    appMetadata: const {},
    userMetadata: const {},
    aud: 'authenticated',
    createdAt: '2026-01-01T00:00:00Z',
    email: 'mama@example.com',
  );
  final registeredSession = Session(
    accessToken: 'registered-token',
    tokenType: 'bearer',
    user: registeredUser,
  );

  User? currentUser;
  Session? currentSession;

  setUpAll(() {
    registerFallbackValue(OtpType.recovery);
    registerFallbackValue(UserAttributes());
    registerFallbackValue(SignOutScope.local);
  });

  setUp(() {
    supabaseClient = _MockSupabaseClient();
    auth = _MockGoTrueClient();
    functions = _MockFunctionsClient();
    // Sync controller so suspended auth events hit the filter while the
    // suspension window is still open, like gotrue's synchronous notify.
    authStateController = StreamController<AuthState>.broadcast(sync: true);
    currentUser = guestUser;
    currentSession = guestSession;

    when(() => supabaseClient.auth).thenReturn(auth);
    when(() => supabaseClient.functions).thenReturn(functions);
    when(
      () => functions.invoke(any()),
    ).thenAnswer((_) async => _FakeFunctionResponse());
    when(
      () => auth.onAuthStateChange,
    ).thenAnswer((_) => authStateController.stream);
    when(() => auth.currentUser).thenAnswer((_) => currentUser);
    when(() => auth.currentSession).thenAnswer((_) => currentSession);
    when(() => auth.signOut()).thenAnswer((_) async {
      currentUser = null;
      currentSession = null;
    });

    dataSource = SupabaseAuthDataSource(supabaseClient);
  });

  tearDown(() async {
    await authStateController.close();
  });

  void stubVerifyOtpSuccess() {
    when(
      () => auth.verifyOTP(
        email: any(named: 'email'),
        token: any(named: 'token'),
        type: any(named: 'type'),
      ),
    ).thenAnswer((_) async {
      currentUser = recoveredUser;
      currentSession = recoverySession;
      // gotrue notifies listeners as soon as the recovery session replaces
      // the previous one; the data source must keep suppressing it.
      authStateController.add(
        AuthState(AuthChangeEvent.passwordRecovery, recoverySession),
      );
      return AuthResponse(session: recoverySession);
    });
  }

  group('SupabaseAuthDataSource.resetPasswordWithOtp', () {
    test('verifies code and sets password atomically, '
        'emitting only the final principal', () async {
      stubVerifyOtpSuccess();
      when(
        () => auth.updateUser(any()),
      ).thenAnswer((_) async => _FakeUserResponse());

      final emissions = <Map<String, dynamic>?>[];
      final subscription = dataSource.watchPrincipal().listen(emissions.add);

      await dataSource.resetPasswordWithOtp(
        email: 'user@example.com',
        code: '123456',
        newPassword: 'newPassword1',
      );
      // Flush the microtask that emits the manual principal event.
      await Future<void>.delayed(Duration.zero);
      await subscription.cancel();

      verify(
        () => auth.verifyOTP(
          email: 'user@example.com',
          token: '123456',
          type: OtpType.recovery,
        ),
      ).called(1);
      final attributes =
          verify(() => auth.updateUser(captureAny())).captured.single
              as UserAttributes;
      expect(attributes.password, 'newPassword1');
      verifyNever(() => auth.signOut());

      // Initial guest principal, then the recovered account; the intermediate
      // passwordRecovery auth event stays suppressed.
      expect(emissions, [
        {'user_id': 'guest-1', 'email': null, 'is_anonymous': true},
        {
          'user_id': 'recovered-1',
          'email': 'user@example.com',
          'is_anonymous': false,
        },
      ]);
    });

    test('signs out and rethrows when setting the password fails '
        'after a verified code', () async {
      stubVerifyOtpSuccess();
      final updateError = const AuthException(
        'New password should be different from the old password.',
        statusCode: '422',
        code: 'same_password',
      );
      when(() => auth.updateUser(any())).thenThrow(updateError);

      final emissions = <Map<String, dynamic>?>[];
      final subscription = dataSource.watchPrincipal().listen(emissions.add);

      await expectLater(
        dataSource.resetPasswordWithOtp(
          email: 'user@example.com',
          code: '123456',
          newPassword: 'newPassword1',
        ),
        throwsA(same(updateError)),
      );
      await Future<void>.delayed(Duration.zero);
      await subscription.cancel();

      verify(() => auth.signOut()).called(1);

      // The half-completed recovery session is gone, so the final manual
      // emission reports a signed-out principal.
      expect(emissions, [
        {'user_id': 'guest-1', 'email': null, 'is_anonymous': true},
        null,
      ]);
    });

    test('forces a signed-out principal even when sign-out itself fails '
        'after the password update fails', () async {
      stubVerifyOtpSuccess();
      final updateError = const AuthException(
        'New password should be different from the old password.',
        statusCode: '422',
        code: 'same_password',
      );
      when(() => auth.updateUser(any())).thenThrow(updateError);
      // The default sign-out fails (e.g. the revoke network call), so the
      // local session is not cleared and currentUser still resolves to the
      // recovered account.
      final signOutError = const AuthException(
        'network error',
        statusCode: '500',
      );
      when(() => auth.signOut()).thenThrow(signOutError);
      // The local-scope fallback fails too, but currentUser must still never
      // surface as a recovered principal.
      when(
        () => auth.signOut(scope: any(named: 'scope')),
      ).thenThrow(signOutError);

      final emissions = <Map<String, dynamic>?>[];
      final subscription = dataSource.watchPrincipal().listen(emissions.add);

      await expectLater(
        dataSource.resetPasswordWithOtp(
          email: 'user@example.com',
          code: '123456',
          newPassword: 'newPassword1',
        ),
        throwsA(same(updateError)),
      );
      await Future<void>.delayed(Duration.zero);
      await subscription.cancel();

      // Both the default sign-out and the local-scope fallback were attempted.
      verify(() => auth.signOut()).called(2);

      // Even though sign-out failed and currentUser is still the recovered
      // account, the final emission is forced to null so the half-completed
      // recovery principal never leaks.
      expect(emissions, [
        {'user_id': 'guest-1', 'email': null, 'is_anonymous': true},
        null,
      ]);
    });

    test(
      'keeps the current session untouched when code verification fails',
      () async {
        final verifyError = const AuthException(
          'Token has expired or is invalid',
          statusCode: '403',
          code: 'otp_expired',
        );
        when(
          () => auth.verifyOTP(
            email: any(named: 'email'),
            token: any(named: 'token'),
            type: any(named: 'type'),
          ),
        ).thenThrow(verifyError);

        final emissions = <Map<String, dynamic>?>[];
        final subscription = dataSource.watchPrincipal().listen(emissions.add);

        await expectLater(
          dataSource.resetPasswordWithOtp(
            email: 'user@example.com',
            code: '123456',
            newPassword: 'newPassword1',
          ),
          throwsA(same(verifyError)),
        );
        await Future<void>.delayed(Duration.zero);
        await subscription.cancel();

        verifyNever(() => auth.updateUser(any()));
        verifyNever(() => auth.signOut());

        // Only the initial guest principal: the session did not change, so no
        // manual emission happens either.
        expect(emissions, [
          {'user_id': 'guest-1', 'email': null, 'is_anonymous': true},
        ]);
      },
    );
  });

  group('SupabaseAuthDataSource.signUpWithEmail', () {
    setUp(() {
      when(
        () => auth.signUp(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async {
        currentUser = registeredUser;
        currentSession = registeredSession;
        return AuthResponse(session: registeredSession);
      });
    });

    test('sends the welcome mail for the new account', () async {
      await dataSource.signUpWithEmail(
        email: 'mama@example.com',
        password: 'secret123',
      );

      verify(() => functions.invoke('send-welcome-email')).called(1);
    });

    test('keeps the account when the welcome mail fails', () async {
      when(() => functions.invoke(any())).thenThrow(
        const FunctionException(status: 503, details: 'email_not_configured'),
      );

      await dataSource.signUpWithEmail(
        email: 'mama@example.com',
        password: 'secret123',
      );

      verify(() => functions.invoke('send-welcome-email')).called(1);
    });

    test('skips the welcome mail when e-mail confirmation is required',
        () async {
      when(
        () => auth.signUp(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async {
        currentUser = null;
        currentSession = null;
        return AuthResponse();
      });

      await expectLater(
        dataSource.signUpWithEmail(
          email: 'mama@example.com',
          password: 'secret123',
        ),
        throwsA(
          isA<StateError>().having(
            (error) => error.message,
            'message',
            'email_confirmation_required',
          ),
        ),
      );

      verifyNever(() => functions.invoke(any()));
    });
  });
}
