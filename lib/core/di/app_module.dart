import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../app/moderation/data/datasources/moderation_data_source.dart';
import '../../features/auth/data/datasources/auth_data_source.dart';
import '../../features/chat/data/datasources/conversation_data_source.dart';
import '../../features/listings/data/datasources/listing_data_source.dart';
import '../../features/listings/data/datasources/listing_engagement_data_source.dart';
import '../../features/listings/data/datasources/listing_photo_data_source.dart';
import '../../features/listings/data/datasources/listing_view_data_source.dart';
import '../../features/listings/data/datasources/saved_search_data_source.dart';
import '../../features/notifications/data/datasources/notification_data_source.dart';
import '../../features/notifications/data/datasources/notification_preferences_data_source.dart';
import '../../features/profiles/data/datasources/shared_user_apps_data_source.dart';
import '../../features/profiles/data/datasources/shared_user_data_source.dart';
import '../../features/profiles/data/datasources/user_profile_data_source.dart';
import '../../features/subscription/data/datasources/revenuecat_subscription_data_source.dart';
import '../../features/subscription/data/datasources/subscription_data_source.dart';
import '../account/account_files_data_source.dart';
import '../config/app_config.dart';
import '../config/revenuecat_config.dart';

@module
abstract class AppModule {
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();

  @lazySingleton
  SupabaseClient get supabaseClient => Supabase.instance.client;

  @lazySingleton
  InternetConnection get internetConnection => InternetConnection();

  @lazySingleton
  AccountFilesDataSource get accountFilesDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewAccountFilesDataSource()
      : SupabaseAccountFilesDataSource(supabaseClient);

  @lazySingleton
  ModerationDataSource get moderationDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseModerationDataSource(supabaseClient)
      : PreviewModerationDataSource();

  /// Uses real Supabase when API keys are configured. Before the `supabase`
  /// course stage, falls back to preview sources so Home/auth/profile UI can
  /// be tested without backend setup.
  @lazySingleton
  AuthDataSource get authDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseAuthDataSource(supabaseClient)
      : PreviewAuthDataSource();

  @lazySingleton
  SharedUserDataSource get sharedUserDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseSharedUserDataSource(supabaseClient)
      : PreviewSharedUserDataSource();

  @lazySingleton
  SharedUserAppsDataSource get sharedUserAppsDataSource =>
      AppConfig.hasSupabaseKeys
      ? SupabaseSharedUserAppsDataSource(supabaseClient)
      : PreviewSharedUserAppsDataSource();

  @lazySingleton
  UserProfileDataSource get userProfileDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseUserProfileDataSource(supabaseClient)
      : PreviewUserProfileDataSource();

  @lazySingleton
  ListingDataSource get listingDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseListingDataSource(supabaseClient)
      : PreviewListingDataSource();

  @lazySingleton
  ListingPhotoDataSource get listingPhotoDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseListingPhotoDataSource(supabaseClient)
      : PreviewListingPhotoDataSource();

  @lazySingleton
  ListingViewDataSource get listingViewDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseListingViewDataSource(supabaseClient)
      : PreviewListingViewDataSource();

  @lazySingleton
  ListingEngagementDataSource get listingEngagementDataSource =>
      AppConfig.hasSupabaseKeys
      ? SupabaseListingEngagementDataSource(supabaseClient)
      : PreviewListingEngagementDataSource();

  @lazySingleton
  SavedSearchDataSource get savedSearchDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseSavedSearchDataSource(supabaseClient)
      : PreviewSavedSearchDataSource();

  @lazySingleton
  NotificationDataSource get notificationDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseNotificationDataSource(supabaseClient)
      : PreviewNotificationDataSource();

  @lazySingleton
  NotificationPreferencesDataSource get notificationPreferencesDataSource =>
      AppConfig.hasSupabaseKeys
      ? SupabaseNotificationPreferencesDataSource(supabaseClient)
      : PreviewNotificationPreferencesDataSource();

  @lazySingleton
  ConversationDataSource get conversationDataSource => AppConfig.hasSupabaseKeys
      ? SupabaseConversationDataSource(supabaseClient)
      : PreviewConversationDataSource();

  /// Uses real RevenueCat when API keys are configured, otherwise falls back
  /// to [FakeSubscriptionDataSource] for development.
  @lazySingleton
  SubscriptionDataSource get subscriptionDataSource =>
      RevenueCatConfig.isEnabled
      ? RevenueCatSubscriptionDataSource()
      : FakeSubscriptionDataSource();
}
