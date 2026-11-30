import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:myapp/app/notifications/ui/notifications_screen.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/features/listings/models/listing_model.dart';
import 'package:myapp/features/listings/models/saved_search_model.dart';
import 'package:myapp/features/notifications/models/app_notification_model.dart';
import 'package:myapp/features/notifications/models/notification_preferences_model.dart';
import 'package:rxdart/rxdart.dart';

import 'support/test_harness.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  late MockSessionRepository sessionRepository;
  late MockNotificationRepository notificationRepository;
  late MockNotificationPreferencesRepository preferencesRepository;
  late MockSavedSearchRepository savedSearchRepository;
  late MockListingRepository listingRepository;
  late BehaviorSubject<SessionStatusModel> sessionSubject;
  late BehaviorSubject<List<AppNotification>> notificationsSubject;

  final unreadNotification = AppNotification(
    id: 'n1',
    type: AppNotificationType.message,
    createdAt: DateTime(2026, 1, 1, 10),
    isRead: false,
    peerName: 'Anna',
    listingTitle: 'Rower dziecięcy',
    conversationId: 'c1',
  );
  final readNotification = AppNotification(
    id: 'n2',
    type: AppNotificationType.listingMatch,
    createdAt: DateTime(2026, 1, 1, 9),
    isRead: true,
    listingTitle: 'Wózek spacerowy',
    listingId: 'l3',
  );

  setUpAll(() {
    registerIntegrationTestFallbacks();
  });

  setUp(() async {
    await resetAppGetIt();
    sessionRepository = MockSessionRepository();
    notificationRepository = MockNotificationRepository();
    preferencesRepository = MockNotificationPreferencesRepository();
    savedSearchRepository = MockSavedSearchRepository();
    listingRepository = MockListingRepository();
    sessionSubject = BehaviorSubject<SessionStatusModel>.seeded(
      testAuthenticatedStatus(),
    );
    notificationsSubject = BehaviorSubject<List<AppNotification>>.seeded([
      unreadNotification,
      readNotification,
    ]);

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionSubject.stream);
    when(
      () => sessionRepository.current,
    ).thenReturn(testAuthenticatedStatus());
    when(() => sessionRepository.refresh()).thenAnswer((_) async {});
    when(
      () => notificationRepository.watchNotifications(any()),
    ).thenAnswer((_) => notificationsSubject.stream);
    when(
      () => preferencesRepository.watchPreferences(any()),
    ).thenAnswer(
      (_) => Stream<NotificationPreferences>.value(
        const NotificationPreferences(),
      ),
    );
    when(
      () => savedSearchRepository.watchSavedSearches(any()),
    ).thenAnswer((_) => const Stream<List<SavedSearch>>.empty());
    when(
      () => listingRepository.watchActiveListings(),
    ).thenAnswer((_) => const Stream<List<ListingModel>>.empty());
  });

  tearDown(() async {
    await notificationsSubject.close();
    await sessionSubject.close();
    await resetAppGetIt();
  });

  testWidgets(
    'notifications screen marks every notification as read',
    (tester) async {
      when(() => notificationRepository.markAllRead(any())).thenAnswer((
        _,
      ) async {
        notificationsSubject.add([
          unreadNotification.copyWith(isRead: true),
          readNotification,
        ]);
      });

      final cubit = NotificationsCubit(
        sessionRepository,
        notificationRepository,
        preferencesRepository,
        savedSearchRepository,
        listingRepository,
      );
      addTearDown(cubit.close);

      await tester.pumpWidget(
        wrapWithTestApp(
          home: const NotificationsScreen(),
          providers: [BlocProvider<NotificationsCubit>.value(value: cubit)],
        ),
      );
      await pumpFrames(tester);

      expect(
        find.byKey(const ValueKey('notifications-item-n1')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('notifications-item-n2')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('notifications-mark-all')), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('notifications-mark-all')));
      await pumpFrames(tester);

      verify(() => notificationRepository.markAllRead('user-1')).called(1);
      expect(find.byKey(const ValueKey('notifications-mark-all')), findsNothing);
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );
}
