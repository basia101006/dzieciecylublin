import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/auth/data/repositories/auth_repository.dart';
import 'package:myapp/features/auth/presentation/cubit/reset_password_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late AuthRepository authRepository;

  setUp(() {
    authRepository = _MockAuthRepository();
  });

  group('ResetPasswordCubit', () {
    blocTest<ResetPasswordCubit, ResetPasswordState>(
      'emits success when the atomic reset succeeds',
      setUp: () {
        when(
          () => authRepository.resetPasswordWithOtp(
            email: any(named: 'email'),
            code: any(named: 'code'),
            newPassword: any(named: 'newPassword'),
          ),
        ).thenAnswer((_) async {});
      },
      build: () => ResetPasswordCubit(authRepository),
      act: (cubit) => cubit.resetPassword(
        email: ' user@example.com ',
        code: ' 123456 ',
        newPassword: 'newPassword1',
        confirmPassword: 'newPassword1',
      ),
      expect: () => const [
        ResetPasswordState(isLoading: true),
        ResetPasswordState(successKey: 'password_reset_completed'),
      ],
      verify: (_) {
        verify(
          () => authRepository.resetPasswordWithOtp(
            email: 'user@example.com',
            code: '123456',
            newPassword: 'newPassword1',
          ),
        ).called(1);
      },
    );

    blocTest<ResetPasswordCubit, ResetPasswordState>(
      'emits error when the atomic reset fails',
      setUp: () {
        when(
          () => authRepository.resetPasswordWithOtp(
            email: any(named: 'email'),
            code: any(named: 'code'),
            newPassword: any(named: 'newPassword'),
          ),
        ).thenThrow(
          const AuthException(
            'Token has expired or is invalid',
            statusCode: '403',
            code: 'otp_expired',
          ),
        );
      },
      build: () => ResetPasswordCubit(authRepository),
      act: (cubit) => cubit.resetPassword(
        email: 'user@example.com',
        code: '123456',
        newPassword: 'newPassword1',
        confirmPassword: 'newPassword1',
      ),
      expect: () => const [
        ResetPasswordState(isLoading: true),
        ResetPasswordState(errorKey: 'password_reset_code_expired'),
      ],
    );

    blocTest<ResetPasswordCubit, ResetPasswordState>(
      'emits validation error without calling the repository',
      build: () => ResetPasswordCubit(authRepository),
      act: (cubit) => cubit.resetPassword(
        email: 'user@example.com',
        code: '123456',
        newPassword: 'newPassword1',
        confirmPassword: 'different1',
      ),
      expect: () => const [
        ResetPasswordState(errorKey: 'passwords_do_not_match'),
      ],
      verify: (_) {
        verifyZeroInteractions(authRepository);
      },
    );

    test(
      'abandoning the screen before submit does not touch the session',
      () async {
        final cubit = ResetPasswordCubit(authRepository);

        await cubit.close();

        verifyZeroInteractions(authRepository);
      },
    );
  });
}
