import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/auth/data/datasources/auth_data_source.dart';
import 'package:myapp/features/auth/data/repositories/account_bootstrap_repository.dart';
import 'package:myapp/features/auth/data/repositories/auth_repository.dart';

class _MockAuthDataSource extends Mock implements AuthDataSource {}

class _MockAccountBootstrapRepository extends Mock
    implements AccountBootstrapRepository {}

void main() {
  late _MockAuthDataSource dataSource;
  late _MockAccountBootstrapRepository bootstrapRepository;
  late AuthRepositoryImpl repository;

  final guestPrincipal = <String, dynamic>{
    'user_id': 'guest-1',
    'email': null,
    'is_anonymous': true,
  };

  setUp(() {
    dataSource = _MockAuthDataSource();
    bootstrapRepository = _MockAccountBootstrapRepository();
    repository = AuthRepositoryImpl(dataSource, bootstrapRepository);

    when(
      () => bootstrapRepository.bootstrapCurrentUser(
        userId: any(named: 'userId'),
      ),
    ).thenAnswer((_) async {});
  });

  group('registerWithEmail', () {
    test('signs up and bootstraps the new user', () async {
      when(
        () => dataSource.signUpWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async {});
      when(() => dataSource.currentPrincipal).thenReturn({
        'user_id': 'registered-1',
        'email': 'mama@example.com',
        'is_anonymous': false,
      });

      await repository.registerWithEmail(
        email: 'mama@example.com',
        password: 'secret123',
      );

      verify(
        () => dataSource.signUpWithEmail(
          email: 'mama@example.com',
          password: 'secret123',
        ),
      ).called(1);
      verify(
        () => bootstrapRepository.bootstrapCurrentUser(userId: 'registered-1'),
      ).called(1);
    });

    test('rethrows sign-up errors without bootstrapping', () async {
      when(
        () => dataSource.signUpWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(Exception('already registered'));

      await expectLater(
        repository.registerWithEmail(
          email: 'mama@example.com',
          password: 'secret123',
        ),
        throwsException,
      );

      verifyNever(
        () => bootstrapRepository.bootstrapCurrentUser(
          userId: any(named: 'userId'),
        ),
      );
    });
  });

  group('upgradeAnonymousWithEmail', () {
    test(
      'creates a guest session first when registration starts signed out',
      () async {
        Map<String, dynamic>? current;
        when(() => dataSource.currentPrincipal).thenAnswer((_) => current);
        when(() => dataSource.signInAnonymously()).thenAnswer((_) async {
          current = guestPrincipal;
        });
        when(
          () => dataSource.upgradeAnonymousWithEmail(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async {});

        await repository.upgradeAnonymousWithEmail(
          email: 'mama@example.com',
          password: 'secret123',
        );

        verify(() => dataSource.signInAnonymously()).called(1);
        verify(
          () => dataSource.upgradeAnonymousWithEmail(
            email: 'mama@example.com',
            password: 'secret123',
          ),
        ).called(1);
        verify(
          () => bootstrapRepository.bootstrapCurrentUser(userId: 'guest-1'),
        ).called(1);
      },
    );

    test('does not create another session for a signed-in guest', () async {
      when(() => dataSource.currentPrincipal).thenReturn(guestPrincipal);
      when(
        () => dataSource.upgradeAnonymousWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenAnswer((_) async {});

      await repository.upgradeAnonymousWithEmail(
        email: 'mama@example.com',
        password: 'secret123',
      );

      verifyNever(() => dataSource.signInAnonymously());
      verify(
        () => bootstrapRepository.bootstrapCurrentUser(userId: 'guest-1'),
      ).called(1);
    });

    test('signs out the fresh guest session when the upgrade fails', () async {
      when(() => dataSource.currentPrincipal).thenReturn(null);
      when(() => dataSource.signInAnonymously()).thenAnswer((_) async {});
      when(
        () => dataSource.upgradeAnonymousWithEmail(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(Exception('offline'));
      when(() => dataSource.signOut()).thenAnswer((_) async {});

      await expectLater(
        repository.upgradeAnonymousWithEmail(
          email: 'mama@example.com',
          password: 'secret123',
        ),
        throwsException,
      );

      verify(() => dataSource.signOut()).called(1);
      verifyNever(
        () => bootstrapRepository.bootstrapCurrentUser(
          userId: any(named: 'userId'),
        ),
      );
    });
  });
}
