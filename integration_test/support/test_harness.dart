import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:myapp/app/session/data/repositories/session_repository.dart';
import 'package:myapp/app/session/models/session_status_model.dart';
import 'package:myapp/app/session/models/user_session_model.dart';
import 'package:myapp/core/di/injection.dart';
import 'package:myapp/features/auth/data/repositories/auth_repository.dart';
import 'package:myapp/features/chat/data/repositories/conversation_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_engagement_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_photo_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_suggestion_repository.dart';
import 'package:myapp/features/listings/data/repositories/listing_view_repository.dart';
import 'package:myapp/features/listings/data/repositories/offer_repository.dart';
import 'package:myapp/features/listings/data/repositories/saved_search_repository.dart';
import 'package:myapp/features/listings/models/listing_draft.dart';
import 'package:myapp/features/notifications/data/repositories/notification_preferences_repository.dart';
import 'package:myapp/features/notifications/data/repositories/notification_repository.dart';
import 'package:myapp/features/onboarding/data/repositories/onboarding_repository.dart';
import 'package:myapp/features/profiles/models/shared_user_model.dart';
import 'package:myapp/l10n/l10n.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockSessionRepository extends Mock implements SessionRepository {}

class MockOnboardingRepository extends Mock implements OnboardingRepository {}

class MockListingRepository extends Mock implements ListingRepository {}

class MockListingViewRepository extends Mock implements ListingViewRepository {}

class MockListingEngagementRepository extends Mock
    implements ListingEngagementRepository {}

class MockSavedSearchRepository extends Mock
    implements SavedSearchRepository {}

class MockListingPhotoRepository extends Mock
    implements ListingPhotoRepository {}

class MockListingSuggestionRepository extends Mock
    implements ListingSuggestionRepository {}

class MockOfferRepository extends Mock implements OfferRepository {}

class MockConversationRepository extends Mock
    implements ConversationRepository {}

class MockNotificationRepository extends Mock
    implements NotificationRepository {}

class MockNotificationPreferencesRepository extends Mock
    implements NotificationPreferencesRepository {}

/// Registers mocktail fallbacks for custom argument types used with `any()`.
void registerIntegrationTestFallbacks() {
  registerFallbackValue(
    const ListingDraft(
      title: 'fallback',
      description: '',
      pricePln: 0,
      district: '',
      category: '',
      condition: '',
      brand: '',
      phone: '',
      color: '',
      photoCount: 0,
    ),
  );
}

Future<void> resetAppGetIt() async {
  await getIt.reset();
}

UserSessionModel testUserSession({
  String userId = 'user-1',
  String? email = 'user@example.com',
  bool isAnonymous = false,
  bool? isPro = false,
  String? firstName = 'Anna',
}) {
  return UserSessionModel(
    userId: userId,
    email: email,
    isAnonymous: isAnonymous,
    sharedUser: SharedUserModel(id: userId, firstName: firstName),
    isPro: isPro,
  );
}

SessionStatusModel testAuthenticatedStatus({
  String userId = 'user-1',
  String? email = 'user@example.com',
  bool isAnonymous = false,
  bool? isPro = false,
  String? firstName = 'Anna',
}) {
  return SessionStatusModel.authenticated(
    session: testUserSession(
      userId: userId,
      email: email,
      isAnonymous: isAnonymous,
      isPro: isPro,
      firstName: firstName,
    ),
  );
}

Future<AppLocalizations> loadEnglishLocalizations() {
  return AppLocalizations.delegate.load(const Locale('en'));
}

Widget wrapWithTestApp({
  required Widget home,
  List<BlocProvider<dynamic>> providers = const [],
}) {
  final Widget child = providers.isEmpty
      ? home
      : MultiBlocProvider(providers: providers, child: home);

  return MaterialApp(
    locale: const Locale('en'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: ThemeData(useMaterial3: true),
    home: child,
  );
}

/// Advances several frames without `pumpAndSettle`, so screens that show a
/// `CircularProgressIndicator` do not block the test with an infinite
/// animation.
Future<void> pumpFrames(
  WidgetTester tester, {
  int times = 8,
  Duration duration = const Duration(milliseconds: 50),
}) async {
  for (var i = 0; i < times; i++) {
    await tester.pump(duration);
  }
}
