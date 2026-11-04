import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/profiles/data/repositories/shared_user_repository.dart';
import 'package:myapp/features/profiles/data/repositories/user_profile_repository.dart';
import 'package:myapp/features/profiles/models/user_profile_model.dart';
import 'package:myapp/features/profiles/presentation/cubit/profile_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockUserProfileRepository extends Mock
    implements UserProfileRepository {}

class _MockSharedUserRepository extends Mock implements SharedUserRepository {}

void main() {
  late SessionRepository sessionRepository;
  late UserProfileRepository userProfileRepository;
  late SharedUserRepository sharedUserRepository;
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<UserProfileModel> profileController;
  late Completer<void> pendingSave;

  const authenticatedStatus = SessionStatusModel.authenticated(
    session: UserSessionModel(
      userId: 'user-1',
      email: 'anna@example.com',
      isAnonymous: false,
      sharedUser: null,
      isPro: false,
    ),
  );

  setUpAll(() {
    registerFallbackValue(const UserProfileModel(userId: 'user-1'));
  });

  setUp(() {
    sessionRepository = _MockSessionRepository();
    userProfileRepository = _MockUserProfileRepository();
    sharedUserRepository = _MockSharedUserRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    profileController = StreamController<UserProfileModel>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => userProfileRepository.watchProfile(any()),
    ).thenAnswer((_) => profileController.stream);
    when(
      () => sharedUserRepository.updateFirstName(
        userId: any(named: 'userId'),
        firstName: any(named: 'firstName'),
      ),
    ).thenAnswer((_) async {});
    when(
      () => userProfileRepository.saveProfile(
        userId: any(named: 'userId'),
        lastName: any(named: 'lastName'),
        district: any(named: 'district'),
        phone: any(named: 'phone'),
        childrenInfo: any(named: 'childrenInfo'),
        avatarEmoji: any(named: 'avatarEmoji'),
        gender: any(named: 'gender'),
      ),
    ).thenAnswer((_) async {});
  });

  tearDown(() async {
    await sessionController.close();
    await profileController.close();
  });

  ProfileCubit buildCubit() => ProfileCubit(
    sessionRepository,
    userProfileRepository,
    sharedUserRepository,
  );

  Future<void> authenticate(ProfileCubit cubit) async {
    sessionController.add(authenticatedStatus);
    await Future<void>.delayed(Duration.zero);
  }

  group('ProfileCubit', () {
    blocTest<ProfileCubit, ProfileState>(
      'loads the app profile for an authenticated session',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        profileController.add(
          const UserProfileModel(
            userId: 'user-1',
            lastName: 'Kowalska',
            district: 'LSM',
          ),
        );
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        ProfileState(isLoading: true),
        ProfileState(
          isLoading: false,
          profile: UserProfileModel(
            userId: 'user-1',
            lastName: 'Kowalska',
            district: 'LSM',
          ),
        ),
      ],
    );

    blocTest<ProfileCubit, ProfileState>(
      'saves shared first name and app-specific profile fields',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        profileController.add(const UserProfileModel(userId: 'user-1'));
        await Future<void>.delayed(Duration.zero);

        await cubit.save(
          firstName: 'Anna',
          lastName: 'Kowalska',
          district: 'LSM',
          phone: '123456789',
          childrenInfo: 'Antoś 5 lat',
          avatarEmoji: '🌸',
          gender: 'female',
        );
      },
      expect: () => const [
        ProfileState(isLoading: true),
        ProfileState(
          isLoading: false,
          profile: UserProfileModel(userId: 'user-1'),
        ),
        ProfileState(
          isLoading: false,
          isSaving: true,
          profile: UserProfileModel(userId: 'user-1'),
        ),
        ProfileState(
          isLoading: false,
          profile: UserProfileModel(userId: 'user-1'),
          successKey: 'profile_saved',
        ),
      ],
      verify: (_) {
        verify(
          () => sharedUserRepository.updateFirstName(
            userId: 'user-1',
            firstName: 'Anna',
          ),
        ).called(1);
        verify(
          () => userProfileRepository.saveProfile(
            userId: 'user-1',
            lastName: 'Kowalska',
            district: 'LSM',
            phone: '123456789',
            childrenInfo: 'Antoś 5 lat',
            avatarEmoji: '🌸',
            gender: 'female',
          ),
        ).called(1);
      },
    );

    blocTest<ProfileCubit, ProfileState>(
      'emits an error when saving fails',
      setUp: () {
        when(
          () => sharedUserRepository.updateFirstName(
            userId: any(named: 'userId'),
            firstName: any(named: 'firstName'),
          ),
        ).thenThrow(Exception('network failed'));
      },
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        profileController.add(const UserProfileModel(userId: 'user-1'));
        await Future<void>.delayed(Duration.zero);

        await cubit.save(
          firstName: 'Anna',
          lastName: 'Kowalska',
          district: 'LSM',
          phone: '',
          childrenInfo: '',
          avatarEmoji: '',
          gender: '',
        );
      },
      expect: () => const [
        ProfileState(isLoading: true),
        ProfileState(
          isLoading: false,
          profile: UserProfileModel(userId: 'user-1'),
        ),
        ProfileState(
          isLoading: false,
          isSaving: true,
          profile: UserProfileModel(userId: 'user-1'),
        ),
        ProfileState(
          isLoading: false,
          profile: UserProfileModel(userId: 'user-1'),
          errorKey: 'network_error',
        ),
      ],
    );

    blocTest<ProfileCubit, ProfileState>(
      'ignores duplicate save while saving',
      setUp: () {
        pendingSave = Completer<void>();
        when(
          () => sharedUserRepository.updateFirstName(
            userId: any(named: 'userId'),
            firstName: any(named: 'firstName'),
          ),
        ).thenAnswer((_) => pendingSave.future);
      },
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        profileController.add(const UserProfileModel(userId: 'user-1'));
        await Future<void>.delayed(Duration.zero);

        final firstSave = cubit.save(
          firstName: 'Anna',
          lastName: '',
          district: '',
          phone: '',
          childrenInfo: '',
          avatarEmoji: '',
          gender: '',
        );
        await cubit.save(
          firstName: 'Ewa',
          lastName: '',
          district: '',
          phone: '',
          childrenInfo: '',
          avatarEmoji: '',
          gender: '',
        );
        pendingSave.complete();
        await firstSave;
      },
      expect: () => const [
        ProfileState(isLoading: true),
        ProfileState(
          isLoading: false,
          profile: UserProfileModel(userId: 'user-1'),
        ),
        ProfileState(
          isLoading: false,
          isSaving: true,
          profile: UserProfileModel(userId: 'user-1'),
        ),
        ProfileState(
          isLoading: false,
          profile: UserProfileModel(userId: 'user-1'),
          successKey: 'profile_saved',
        ),
      ],
      verify: (_) {
        verify(
          () => sharedUserRepository.updateFirstName(
            userId: any(named: 'userId'),
            firstName: any(named: 'firstName'),
          ),
        ).called(1);
      },
    );

    blocTest<ProfileCubit, ProfileState>(
      'retry re-subscribes to the profile stream',
      build: buildCubit,
      act: (cubit) async {
        await authenticate(cubit);
        cubit.retry();
        await Future<void>.delayed(Duration.zero);
      },
      verify: (_) {
        verify(
          () => userProfileRepository.watchProfile('user-1'),
        ).called(2);
      },
    );

    blocTest<ProfileCubit, ProfileState>(
      'clears feedback',
      build: buildCubit,
      seed: () => const ProfileState(successKey: 'profile_saved'),
      act: (cubit) => cubit.clearFeedback(),
      expect: () => const [ProfileState()],
    );

    blocTest<ProfileCubit, ProfileState>(
      'does not emit when clearing empty feedback',
      build: buildCubit,
      act: (cubit) => cubit.clearFeedback(),
      expect: () => const <ProfileState>[],
    );
  });
}
