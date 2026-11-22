import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/notifications/presentation/cubit/notifications_cubit.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/features/listings/data/repositories/listing_repository.dart';
import 'package:myapp/features/listings/data/repositories/saved_search_repository.dart';
import 'package:myapp/features/listings/models/listing_model.dart';
import 'package:myapp/features/listings/models/saved_search_model.dart';
import 'package:myapp/features/notifications/data/repositories/notification_preferences_repository.dart';
import 'package:myapp/features/notifications/data/repositories/notification_repository.dart';
import 'package:myapp/features/notifications/models/app_notification_model.dart';
import 'package:myapp/features/notifications/models/notification_channel.dart';
import 'package:myapp/features/notifications/models/notification_preferences_model.dart';

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockNotificationRepository extends Mock
    implements NotificationRepository {}

class _MockNotificationPreferencesRepository extends Mock
    implements NotificationPreferencesRepository {}

class _MockSavedSearchRepository extends Mock
    implements SavedSearchRepository {}

class _MockListingRepository extends Mock implements ListingRepository {}

void main() {
  late SessionRepository sessionRepository;
  late NotificationRepository notificationRepository;
  late NotificationPreferencesRepository preferencesRepository;
  late SavedSearchRepository savedSearchRepository;
  late ListingRepository listingRepository;

  late StreamController<SessionStatusModel> sessionController;
  late StreamController<List<AppNotification>> notificationsController;
  late StreamController<NotificationPreferences> preferencesController;
  late StreamController<List<SavedSearch>> searchesController;
  late StreamController<List<ListingModel>> listingsController;

  const userId = 'user-1';
  final now = DateTime(2026, 10, 31, 12);
  final session = UserSessionModel(
    userId: userId,
    email: null,
    isAnonymous: true,
    sharedUser: null,
    isPro: null,
  );
  final authenticated = SessionStatusModel.authenticated(session: session);
  final search = SavedSearch(
    id: 'search-1',
    userId: userId,
    query: 'wózek',
    createdAt: now.subtract(const Duration(days: 2)),
  );
  final listing = ListingModel(
    id: 'listing-1',
    title: 'Wózek dziecięcy',
    pricePln: 100,
    district: 'LSM',
    createdAt: now.subtract(const Duration(days: 1)),
  );

  setUpAll(() {
    registerFallbackValue(
      AppNotification(
        id: 'fallback',
        type: AppNotificationType.message,
        createdAt: DateTime(2026),
      ),
    );
  });

  setUp(() {
    sessionRepository = _MockSessionRepository();
    notificationRepository = _MockNotificationRepository();
    preferencesRepository = _MockNotificationPreferencesRepository();
    savedSearchRepository = _MockSavedSearchRepository();
    listingRepository = _MockListingRepository();

    sessionController = StreamController<SessionStatusModel>.broadcast();
    notificationsController =
        StreamController<List<AppNotification>>.broadcast();
    preferencesController =
        StreamController<NotificationPreferences>.broadcast();
    searchesController = StreamController<List<SavedSearch>>.broadcast();
    listingsController = StreamController<List<ListingModel>>.broadcast();

    when(
      () => sessionRepository.sessionStream,
    ).thenAnswer((_) => sessionController.stream);
    when(
      () => notificationRepository.watchNotifications(any()),
    ).thenAnswer((_) => notificationsController.stream);
    when(
      () => preferencesRepository.watchPreferences(any()),
    ).thenAnswer((_) => preferencesController.stream);
    when(
      () => savedSearchRepository.watchSavedSearches(any()),
    ).thenAnswer((_) => searchesController.stream);
    when(
      () => listingRepository.watchActiveListings(),
    ).thenAnswer((_) => listingsController.stream);

    when(
      () => notificationRepository.addNotification(any(), any()),
    ).thenAnswer((_) async {});
    when(
      () => notificationRepository.markRead(any(), any()),
    ).thenAnswer((_) async {});
    when(
      () => notificationRepository.markAllRead(any()),
    ).thenAnswer((_) async {});
  });

  tearDown(() async {
    await sessionController.close();
    await notificationsController.close();
    await preferencesController.close();
    await searchesController.close();
    await listingsController.close();
  });

  NotificationsCubit buildCubit() => NotificationsCubit(
    sessionRepository,
    notificationRepository,
    preferencesRepository,
    savedSearchRepository,
    listingRepository,
  );

  Future<void> signIn() async {
    sessionController.add(authenticated);
    await Future<void>.delayed(Duration.zero);
  }

  Future<void> settle() async {
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
  }

  Matcher notificationWithId(String id) => isA<AppNotification>().having(
    (notification) => notification.id,
    'id',
    id,
  );

  group('NotificationsCubit', () {
    blocTest<NotificationsCubit, NotificationsState>(
      'notifies about a new listing that matches a watched search',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        preferencesController.add(
          const NotificationPreferences(listings: NotificationChannel.inApp),
        );
        await settle();
        searchesController.add([search]);
        await settle();
        listingsController.add([listing]);
        await settle();
      },
      verify: (_) {
        verify(
          () => notificationRepository.addNotification(
            userId,
            any(that: notificationWithId('listing-search-1-listing-1')),
          ),
        ).called(1);
      },
    );

    blocTest<NotificationsCubit, NotificationsState>(
      'does not notify about listings older than the watched search',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        preferencesController.add(
          const NotificationPreferences(listings: NotificationChannel.inApp),
        );
        await settle();
        searchesController.add([search.copyWith(createdAt: now)]);
        await settle();
        listingsController.add([listing]);
        await settle();
      },
      verify: (_) {
        verifyNever(() => notificationRepository.addNotification(any(), any()));
      },
    );

    blocTest<NotificationsCubit, NotificationsState>(
      'respects a disabled listings channel',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        preferencesController.add(
          const NotificationPreferences(listings: NotificationChannel.off),
        );
        await settle();
        searchesController.add([search]);
        await settle();
        listingsController.add([listing]);
        await settle();
      },
      verify: (_) {
        verifyNever(() => notificationRepository.addNotification(any(), any()));
      },
    );

    blocTest<NotificationsCubit, NotificationsState>(
      'exposes the unread count from the notification stream',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        notificationsController.add([
          AppNotification(
            id: 'notification-1',
            type: AppNotificationType.message,
            createdAt: now,
          ),
          AppNotification(
            id: 'notification-2',
            type: AppNotificationType.listingMatch,
            createdAt: now,
            isRead: true,
          ),
        ]);
        await settle();
      },
      verify: (cubit) {
        expect(cubit.state.notifications, hasLength(2));
        expect(cubit.state.unreadCount, 1);
      },
    );

    blocTest<NotificationsCubit, NotificationsState>(
      'marks all notifications as read',
      build: buildCubit,
      act: (cubit) async {
        await signIn();
        await cubit.markAllRead();
      },
      verify: (_) {
        verify(() => notificationRepository.markAllRead(userId)).called(1);
      },
    );

  });
}
