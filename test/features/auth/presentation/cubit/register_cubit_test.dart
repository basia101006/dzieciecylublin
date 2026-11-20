import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/auth/data/repositories/auth_repository.dart';
import 'package:myapp/features/auth/models/auth_principal_model.dart';
import 'package:myapp/features/auth/presentation/cubit/register_cubit.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

const _guestPrincipal = AuthPrincipalModel(
  userId: 'guest-1',
  email: null,
  isAnonymous: true,
);

void main() {
  late AuthRepository authRepository;

  setUp(() {
    authRepository = _MockAuthRepository();
    when(() => authRepository.currentPrincipal).thenReturn(_guestPrincipal);
  });

  group('RegisterCubit', () {
    blocTest<RegisterCubit, RegisterState>(
      'emits loading and idle when guest upgrade succeeds',
      setUp: () {
        when(
          () => authRepository.upgradeAnonymousWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async {});
      },
      build: () => RegisterCubit(authRepository),
      act: (cubit) =>
          cubit.register(email: ' user@example.com ', password: 'secret123'),
      expect: () => const [RegisterState(isLoading: true), RegisterState()],
      verify: (_) {
        verify(
          () => authRepository.upgradeAnonymousWithEmail(
            email: 'user@example.com',
            password: 'secret123',
          ),
        ).called(1);
      },
    );

    blocTest<RegisterCubit, RegisterState>(
      'emits email_already_registered when the email belongs to an account',
      setUp: () {
        when(
          () => authRepository.upgradeAnonymousWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenThrow(
          const AuthException(
            'User already registered',
            statusCode: '422',
            code: 'user_already_exists',
          ),
        );
      },
      build: () => RegisterCubit(authRepository),
      act: (cubit) =>
          cubit.register(email: 'user@example.com', password: 'secret123'),
      expect: () => const [
        RegisterState(isLoading: true),
        RegisterState(errorKey: 'email_already_registered'),
      ],
    );

    blocTest<RegisterCubit, RegisterState>(
      'emits error when guest upgrade fails',
      setUp: () {
        when(
          () => authRepository.upgradeAnonymousWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenThrow(Exception('password is too weak'));
      },
      build: () => RegisterCubit(authRepository),
      act: (cubit) =>
          cubit.register(email: 'user@example.com', password: '123'),
      expect: () => const [
        RegisterState(isLoading: true),
        RegisterState(errorKey: 'password_too_short'),
      ],
    );

    blocTest<RegisterCubit, RegisterState>(
      'creates a new account when registering from a signed-out session',
      setUp: () {
        when(() => authRepository.currentPrincipal).thenReturn(null);
        when(
          () => authRepository.registerWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async {});
      },
      build: () => RegisterCubit(authRepository),
      act: (cubit) =>
          cubit.register(email: ' user@example.com ', password: 'secret123'),
      expect: () => const [RegisterState(isLoading: true), RegisterState()],
      verify: (_) {
        verify(
          () => authRepository.registerWithEmail(
            email: 'user@example.com',
            password: 'secret123',
          ),
        ).called(1);
        verifyNever(
          () => authRepository.upgradeAnonymousWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        );
      },
    );

    blocTest<_CompletingRegisterCubit, RegisterState>(
      'ignores duplicate guest upgrade while loading',
      build: () {
        final completer = Completer<void>();
        when(
          () => authRepository.upgradeAnonymousWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) => completer.future);

        return _CompletingRegisterCubit(authRepository, completer);
      },
      act: (cubit) async {
        final firstRegistration = cubit.register(
          email: 'user@example.com',
          password: 'secret123',
        );
        await cubit.register(email: 'other@example.com', password: 'secret123');
        cubit.completeRegistration();
        await firstRegistration;
      },
      expect: () => const [RegisterState(isLoading: true), RegisterState()],
      verify: (_) {
        verify(
          () => authRepository.upgradeAnonymousWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).called(1);
      },
    );
  });
}

class _CompletingRegisterCubit extends RegisterCubit {
  _CompletingRegisterCubit(super.authRepository, this._completer);

  final Completer<void> _completer;

  void completeRegistration() => _completer.complete();
}
