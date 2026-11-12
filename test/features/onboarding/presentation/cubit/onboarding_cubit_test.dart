import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/onboarding/data/repositories/onboarding_repository.dart';
import 'package:myapp/features/onboarding/presentation/cubit/onboarding_cubit.dart';

class _MockOnboardingRepository extends Mock implements OnboardingRepository {}

void main() {
  late OnboardingRepository repository;

  setUp(() {
    repository = _MockOnboardingRepository();
    when(() => repository.isCompleted()).thenAnswer((_) async => false);
    when(() => repository.markCompleted()).thenAnswer((_) async {});
  });

  OnboardingCubit buildCubit() => OnboardingCubit(repository);

  group('OnboardingCubit', () {
    blocTest<OnboardingCubit, OnboardingState>(
      'shows onboarding when the flag is not stored yet',
      build: buildCubit,
      expect: () => const [OnboardingState(isLoading: false)],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'skips onboarding when it was already completed',
      build: buildCubit,
      setUp: () {
        when(() => repository.isCompleted()).thenAnswer((_) async => true);
      },
      expect: () => const [
        OnboardingState(isLoading: false, isCompleted: true),
      ],
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'persists completion and unlocks the login screen',
      build: buildCubit,
      act: (cubit) async {
        await cubit.stream.firstWhere((state) => !state.isLoading);
        await cubit.complete();
      },
      expect: () => const [
        OnboardingState(isLoading: false),
        OnboardingState(isLoading: false, isSaving: true),
        OnboardingState(isLoading: false, isCompleted: true),
      ],
      verify: (_) => verify(() => repository.markCompleted()).called(1),
    );

    blocTest<OnboardingCubit, OnboardingState>(
      'surfaces a storage error and keeps the slides visible',
      build: buildCubit,
      setUp: () {
        when(
          () => repository.isCompleted(),
        ).thenAnswer((_) async => throw Exception('storage failed'));
      },
      expect: () => const [
        OnboardingState(isLoading: false, errorKey: 'unknown_error'),
      ],
    );
  });
}
