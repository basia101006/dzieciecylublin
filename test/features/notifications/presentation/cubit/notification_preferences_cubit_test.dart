import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/notifications/data/repositories/notification_preferences_repository.dart';
import 'package:myapp/features/notifications/models/notification_channel.dart';
import 'package:myapp/features/notifications/models/notification_preferences_model.dart';
import 'package:myapp/features/notifications/presentation/cubit/notification_preferences_cubit.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockNotificationPreferencesRepository extends Mock
    implements NotificationPreferencesRepository {}

void main() {
  late SessionRepository sessionRepository;
  late NotificationPreferencesRepository preferencesRepository;
  late StreamController<SessionStatusModel> sessionController;
  late StreamController<NotificationPreferences> preferencesController;

  const userId = 'user-1';
  final session = UserSessionModel(
    userId: userId,
    email: null,
    isAnonymous: true,
    sharedUser: null,
    isPro: null,
  );
  final authenticated = SessionStatusModel.authenticated(session: session);

  setUpAll(() {
    registerFallbackValue(const NotificationPreferences());
  });

  setUp(() {
    sessionRepository = _MockSessionRepository();
    preferencesRepository = _MockNotificationPreferencesRepository();
    sessionController = StreamController<SessionStatusModel>.broadcast();
    preferencesController =
        StreamController<NotificationPreferences>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => preferencesRepository.watchPreferences(any()),
    ).thenAnswer((_) => preferencesController.stream);
    when(
      () => preferencesRepository.savePreferences(any(), any()),
    ).thenAnswer((_) async {});
  });

  tearDown(() async {
    await sessionController.close();
    await preferencesController.close();
  });

  NotificationPreferencesCubit buildCubit() =>
      NotificationPreferencesCubit(sessionRepository, preferencesRepository);

  Future<void> signIn() async {
    sessionController.add(authenticated);
    await Future<void>.delayed(Duration.zero);
  }

  group('NotificationPreferencesCubit', () {
    blocTest<NotificationPreferencesCubit, NotificationPreferencesState>(
      'loads the saved notification channels',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        preferencesController.add(
          const NotificationPreferences(
            messages: NotificationChannel.both,
            listings: NotificationChannel.email,
          ),
        );
        await Future<void>.delayed(Duration.zero);
      },
      verify: (cubit) {
        expect(cubit.state.preferences.messages, NotificationChannel.both);
        expect(cubit.state.preferences.listings, NotificationChannel.email);
        expect(cubit.state.isLoading, isFalse);
      },
    );

    blocTest<NotificationPreferencesCubit, NotificationPreferencesState>(
      'persists a new messages channel',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        final saved = await cubit.setMessages(NotificationChannel.email);
        expect(saved, isTrue);
      },
      verify: (_) {
        verify(
          () => preferencesRepository.savePreferences(
            userId,
            const NotificationPreferences(messages: NotificationChannel.email),
          ),
        ).called(1);
      },
    );

    blocTest<NotificationPreferencesCubit, NotificationPreferencesState>(
      'persists a new reservations channel',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        final saved = await cubit.setReservations(NotificationChannel.both);
        expect(saved, isTrue);
      },
      verify: (_) {
        verify(
          () => preferencesRepository.savePreferences(
            userId,
            const NotificationPreferences(
              reservations: NotificationChannel.both,
            ),
          ),
        ).called(1);
      },
    );

    blocTest<NotificationPreferencesCubit, NotificationPreferencesState>(
      'reverts and reports a failed save',
      build: buildCubit,
      setUp: () {
        when(
          () => preferencesRepository.savePreferences(any(), any()),
        ).thenThrow(Exception('offline'));
      },
      act: (cubit) async {
        await signIn();
        final saved = await cubit.setListings(NotificationChannel.off);
        expect(saved, isFalse);
      },
      verify: (cubit) {
        expect(cubit.state.preferences.listings, NotificationChannel.inApp);
        expect(cubit.state.errorKey, isNotNull);
      },
    );
  });
}
