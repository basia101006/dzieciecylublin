import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/router/app_gate.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/presentation/cubit/session_cubit.dart';
import 'package:myapp/core/di/injection.dart';
import 'package:myapp/features/auth/presentation/cubit/login_cubit.dart';
import 'package:myapp/features/auth/presentation/cubit/welcome_cubit.dart';
import 'package:myapp/features/auth/presentation/ui/login_screen.dart';
import 'package:myapp/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:myapp/l10n/l10n.dart';
import 'package:myapp/shared/error_messages.dart';
import 'package:rxdart/rxdart.dart';

import 'support/test_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late AppLocalizations en;
  late MockSessionRepository sessionRepository;
  late BehaviorSubject<SessionStatusModel> sessionSubject;

  setUpAll(() async {
    en = await loadEnglishLocalizations();
    registerIntegrationTestFallbacks();
  });

  setUp(() async {
    await resetAppGetIt();
    sessionRepository = MockSessionRepository();
    sessionSubject = BehaviorSubject<SessionStatusModel>.seeded(
      const SessionStatusModel.unauthenticated(),
    );

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionSubject.stream);
    when(
      () => sessionRepository.current,
    ).thenReturn(const SessionStatusModel.unauthenticated());
    when(() => sessionRepository.refresh()).thenAnswer((_) async {});
  });

  tearDown(() async {
    await sessionSubject.close();
    await resetAppGetIt();
  });

  SessionCubit registerSessionCubit() {
    final cubit = SessionCubit(sessionRepository);
    getIt.registerSingleton<SessionCubit>(cubit);
    return cubit;
  }

  testWidgets(
    'completing onboarding reaches Welcome with all entry actions',
    (tester) async {
      final onboardingRepository = MockOnboardingRepository();
      final authRepository = MockAuthRepository();

      when(
        () => onboardingRepository.isCompleted(),
      ).thenAnswer((_) async => false);
      when(
        () => onboardingRepository.markCompleted(),
      ).thenAnswer((_) async {});

      getIt.registerFactory<OnboardingCubit>(
        () => OnboardingCubit(onboardingRepository),
      );
      getIt.registerFactory<WelcomeCubit>(
        () => WelcomeCubit(authRepository),
      );
      final sessionCubit = registerSessionCubit();

      await tester.pumpWidget(
        wrapWithTestApp(
          home: const AppGate(),
          providers: [BlocProvider<SessionCubit>.value(value: sessionCubit)],
        ),
      );
      await pumpFrames(tester);

      expect(find.text(en.onboardingSkip), findsOneWidget);

      await tester.tap(find.text(en.onboardingSkip));
      await pumpFrames(tester);

      verify(() => onboardingRepository.markCompleted()).called(1);
      expect(find.byKey(const ValueKey('welcome-login')), findsOneWidget);
      expect(find.byKey(const ValueKey('welcome-guest')), findsOneWidget);
      expect(find.byKey(const ValueKey('welcome-register')), findsOneWidget);
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );

  testWidgets(
    'continuing as guest lands on Home with three marketplace modes',
    (tester) async {
      final onboardingRepository = MockOnboardingRepository();
      final authRepository = MockAuthRepository();

      when(
        () => onboardingRepository.isCompleted(),
      ).thenAnswer((_) async => true);
      when(
        () => authRepository.continueAsGuest(),
      ).thenAnswer((_) async {});

      getIt.registerFactory<OnboardingCubit>(
        () => OnboardingCubit(onboardingRepository),
      );
      getIt.registerFactory<WelcomeCubit>(
        () => WelcomeCubit(authRepository),
      );
      final sessionCubit = registerSessionCubit();

      await tester.pumpWidget(
        wrapWithTestApp(
          home: const AppGate(),
          providers: [BlocProvider<SessionCubit>.value(value: sessionCubit)],
        ),
      );
      await pumpFrames(tester);

      expect(find.byKey(const ValueKey('welcome-guest')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('welcome-guest')));
      await pumpFrames(tester);

      verify(() => authRepository.continueAsGuest()).called(1);

      sessionSubject.add(testAuthenticatedStatus(isAnonymous: true));
      await pumpFrames(tester);

      expect(find.byKey(const ValueKey('home-mode-sell')), findsOneWidget);
      expect(find.byKey(const ValueKey('home-mode-give')), findsOneWidget);
      expect(find.byKey(const ValueKey('home-mode-buy')), findsOneWidget);
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );

  testWidgets(
    'invalid login shows an inline error and keeps the form open',
    (tester) async {
      final authRepository = MockAuthRepository();

      when(
        () => authRepository.loginWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(Exception('invalid login credentials'));

      getIt.registerFactory<LoginCubit>(
        () => LoginCubit(authRepository),
      );
      registerSessionCubit();

      await tester.pumpWidget(wrapWithTestApp(home: const LoginScreen()));
      await pumpFrames(tester);

      final emailField = find.descendant(
        of: find.byKey(const ValueKey('login-email')),
        matching: find.byType(TextField),
      );
      final passwordField = find.descendant(
        of: find.byKey(const ValueKey('login-password')),
        matching: find.byType(TextField),
      );

      await tester.enterText(emailField, 'user@example.com');
      await tester.enterText(passwordField, 'wrong-password');
      await tester.tap(find.byKey(const ValueKey('login-submit')));
      await pumpFrames(tester);

      expect(
        find.text(messageForErrorKey(en, 'invalid_credentials')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('login-submit')), findsOneWidget);
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );
}
