import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/features/notifications/data/datasources/notification_preferences_data_source.dart';
import 'package:myapp/features/notifications/data/repositories/notification_preferences_repository.dart';
import 'package:myapp/features/notifications/models/notification_channel.dart';
import 'package:myapp/features/notifications/models/notification_preferences_model.dart';

class _MockNotificationPreferencesDataSource extends Mock
    implements NotificationPreferencesDataSource {}

Map<String, dynamic> _row({
  String? messages = 'inApp',
  String? listings = 'inApp',
  String? watched = 'inApp',
  String? reservations = 'inApp',
}) {
  return {
    'messages_channel': messages,
    'listings_channel': listings,
    'watched_channel': watched,
    'reservations_channel': reservations,
  };
}

void main() {
  late NotificationPreferencesDataSource dataSource;
  late NotificationPreferencesRepository repository;

  setUp(() {
    dataSource = _MockNotificationPreferencesDataSource();
    repository = NotificationPreferencesRepositoryImpl(dataSource);
  });

  group('watchPreferences', () {
    test('defaults to in-app channels when no row exists', () async {
      when(
        () => dataSource.watchPreferences(any()),
      ).thenAnswer((_) => Stream.value(null));

      final preferences = await repository.watchPreferences('user-1').first;

      expect(preferences, const NotificationPreferences());
    });

    test('maps stored in-app and off channels', () async {
      when(() => dataSource.watchPreferences(any())).thenAnswer(
        (_) => Stream.value(
          _row(
            messages: 'off',
            listings: 'inApp',
            watched: 'off',
            reservations: 'inApp',
          ),
        ),
      );

      final preferences = await repository.watchPreferences('user-1').first;

      expect(preferences.messages, NotificationChannel.off);
      expect(preferences.listings, NotificationChannel.inApp);
      expect(preferences.watched, NotificationChannel.off);
      expect(preferences.reservations, NotificationChannel.inApp);
    });

    test('maps legacy both to in-app and legacy email to off', () async {
      when(() => dataSource.watchPreferences(any())).thenAnswer(
        (_) => Stream.value(
          _row(
            messages: 'both',
            listings: 'email',
            watched: 'off',
            reservations: 'inApp',
          ),
        ),
      );

      final preferences = await repository.watchPreferences('user-1').first;

      expect(preferences.messages, NotificationChannel.inApp);
      expect(preferences.listings, NotificationChannel.off);
      expect(preferences.watched, NotificationChannel.off);
      expect(preferences.reservations, NotificationChannel.inApp);
    });

    test('falls back to in-app for unknown or missing values', () async {
      when(() => dataSource.watchPreferences(any())).thenAnswer(
        (_) => Stream.value(
          _row(
            messages: null,
            listings: 'unknown',
            watched: 'inApp',
            reservations: null,
          ),
        ),
      );

      final preferences = await repository.watchPreferences('user-1').first;

      expect(preferences.messages, NotificationChannel.inApp);
      expect(preferences.listings, NotificationChannel.inApp);
      expect(preferences.watched, NotificationChannel.inApp);
      expect(preferences.reservations, NotificationChannel.inApp);
    });

    test('propagates data source errors', () {
      final error = Exception('stream failed');
      when(
        () => dataSource.watchPreferences(any()),
      ).thenAnswer((_) => Stream.error(error));

      expectLater(
        repository.watchPreferences('user-1'),
        emitsError(same(error)),
      );
    });
  });

  group('savePreferences', () {
    test('writes each channel as a row value for the user', () async {
      when(
        () => dataSource.upsertPreferences(any(), any()),
      ).thenAnswer((_) async {});

      await repository.savePreferences(
        'user-1',
        const NotificationPreferences(
          messages: NotificationChannel.off,
          listings: NotificationChannel.inApp,
          watched: NotificationChannel.off,
          reservations: NotificationChannel.inApp,
        ),
      );

      final fields =
          verify(
                () => dataSource.upsertPreferences('user-1', captureAny()),
              ).captured.single
              as Map<String, dynamic>;
      expect(fields, {
        'messages_channel': 'off',
        'listings_channel': 'inApp',
        'watched_channel': 'off',
        'reservations_channel': 'inApp',
      });
    });

    test('rethrows data source errors', () async {
      final error = Exception('upsert failed');
      when(
        () => dataSource.upsertPreferences(any(), any()),
      ).thenAnswer((_) async => throw error);

      await expectLater(
        repository.savePreferences('user-1', const NotificationPreferences()),
        throwsA(same(error)),
      );
    });
  });
}
