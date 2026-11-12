import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/auth/data/repositories/auth_repository.dart';
import 'package:myapp/features/auth/presentation/cubit/forgot_password_cubit.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late AuthRepository authRepository;

  setUp(() {
    authRepository = _MockAuthRepository();
  });

  group('ForgotPasswordCubit', () {
    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'sends a reset code for a valid email',
      setUp: () {
        when(
          () =>
              authRepository.sendPasswordResetCode(email: any(named: 'email')),
        ).thenAnswer((_) async {});
      },
      build: () => ForgotPasswordCubit(authRepository),
      act: (cubit) => cubit.sendCode(email: ' user@example.com '),
      expect: () => const [
        ForgotPasswordState(
          isLoading: true,
          submittedEmail: 'user@example.com',
        ),
        ForgotPasswordState(
          submittedEmail: 'user@example.com',
          successKey: 'password_reset_code_sent',
        ),
      ],
      verify: (_) {
        verify(
          () => authRepository.sendPasswordResetCode(email: 'user@example.com'),
        ).called(1);
      },
    );

    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'rejects an invalid email without calling the repository',
      build: () => ForgotPasswordCubit(authRepository),
      act: (cubit) => cubit.sendCode(email: 'not-an-email'),
      expect: () => const [
        ForgotPasswordState(
          submittedEmail: 'not-an-email',
          errorKey: 'email_error',
        ),
      ],
      verify: (_) {
        verifyZeroInteractions(authRepository);
      },
    );

    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'maps a repository failure to an error key',
      setUp: () {
        when(
          () =>
              authRepository.sendPasswordResetCode(email: any(named: 'email')),
        ).thenThrow(Exception('boom'));
      },
      build: () => ForgotPasswordCubit(authRepository),
      act: (cubit) => cubit.sendCode(email: 'user@example.com'),
      expect: () => const [
        ForgotPasswordState(
          isLoading: true,
          submittedEmail: 'user@example.com',
        ),
        ForgotPasswordState(
          submittedEmail: 'user@example.com',
          errorKey: 'unknown_error',
        ),
      ],
    );

    blocTest<ForgotPasswordCubit, ForgotPasswordState>(
      'clearFeedback removes a previous error',
      build: () => ForgotPasswordCubit(authRepository),
      seed: () => const ForgotPasswordState(errorKey: 'email_error'),
      act: (cubit) => cubit.clearFeedback(),
      expect: () => const [ForgotPasswordState()],
    );

    test('does not send while a request is already running', () async {
      final cubit = ForgotPasswordCubit(authRepository);
      cubit.emit(
        const ForgotPasswordState(
          isLoading: true,
          submittedEmail: 'user@example.com',
        ),
      );

      await cubit.sendCode(email: 'user@example.com');

      verifyZeroInteractions(authRepository);
      await cubit.close();
    });
  });
}
