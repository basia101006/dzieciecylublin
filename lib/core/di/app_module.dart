import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../app/moderation/data/datasources/moderation_data_source.dart';
import '../../features/admin/data/datasources/admin_data_source.dart';
import '../../features/auth/data/datasources/auth_data_source.dart';
import '../../features/chat/data/datasources/conversation_data_source.dart';
import '../../features/listings/data/datasources/listing_data_source.dart';
import '../../features/listings/data/datasources/listing_engagement_data_source.dart';
import '../../features/listings/data/datasources/listing_photo_data_source.dart';
import '../../features/listings/data/datasources/listing_suggestion_data_source.dart';
import '../../features/listings/data/datasources/listing_view_data_source.dart';
import '../../features/listings/data/datasources/offer_data_source.dart';
import '../../features/listings/data/datasources/purchase_data_source.dart';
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
  ModerationDataSource get moderationDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewModerationDataSource()
      : SupabaseModerationDataSource(supabaseClient);

  /// Uses real Supabase when API keys are configured. Before the `supabase`
  /// course stage, falls back to preview sources so Home/auth/profile UI can
  /// be tested without backend setup.
  @lazySingleton
  AuthDataSource get authDataSource => AppConfig.usesPreviewDataSources
      ? PreviewAuthDataSource()
      : SupabaseAuthDataSource(supabaseClient);

  @lazySingleton
  SharedUserDataSource get sharedUserDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewSharedUserDataSource()
      : SupabaseSharedUserDataSource(supabaseClient);

  @lazySingleton
  SharedUserAppsDataSource get sharedUserAppsDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewSharedUserAppsDataSource()
      : SupabaseSharedUserAppsDataSource(supabaseClient);

  @lazySingleton
  UserProfileDataSource get userProfileDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewUserProfileDataSource()
      : SupabaseUserProfileDataSource(supabaseClient);

  @lazySingleton
  ListingDataSource get listingDataSource => AppConfig.usesPreviewDataSources
      ? PreviewListingDataSource()
      : SupabaseListingDataSource(supabaseClient);

  @lazySingleton
  ListingPhotoDataSource get listingPhotoDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewListingPhotoDataSource()
      : SupabaseListingPhotoDataSource(supabaseClient);

  @lazySingleton
  ListingSuggestionDataSource get listingSuggestionDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewListingSuggestionDataSource()
      : SupabaseListingSuggestionDataSource(supabaseClient);

  @lazySingleton
  ListingViewDataSource get listingViewDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewListingViewDataSource()
      : SupabaseListingViewDataSource(supabaseClient);

  @lazySingleton
  ListingEngagementDataSource get listingEngagementDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewListingEngagementDataSource()
      : SupabaseListingEngagementDataSource(supabaseClient);

  @lazySingleton
  PurchaseDataSource get purchaseDataSource => AppConfig.usesPreviewDataSources
      ? PreviewPurchaseDataSource()
      : SupabasePurchaseDataSource(supabaseClient);

  @lazySingleton
  OfferDataSource get offerDataSource => AppConfig.usesPreviewDataSources
      ? PreviewOfferDataSource()
      : SupabaseOfferDataSource(supabaseClient);

  @lazySingleton
  SavedSearchDataSource get savedSearchDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewSavedSearchDataSource()
      : SupabaseSavedSearchDataSource(supabaseClient);

  @lazySingleton
  AdminDataSource get adminDataSource => AppConfig.usesPreviewDataSources
      ? PreviewAdminDataSource()
      : SupabaseAdminDataSource(supabaseClient);

  @lazySingleton
  NotificationDataSource get notificationDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewNotificationDataSource()
      : SupabaseNotificationDataSource(supabaseClient);

  @lazySingleton
  NotificationPreferencesDataSource get notificationPreferencesDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewNotificationPreferencesDataSource()
      : SupabaseNotificationPreferencesDataSource(supabaseClient);

  @lazySingleton
  ConversationDataSource get conversationDataSource =>
      AppConfig.usesPreviewDataSources
      ? PreviewConversationDataSource()
      : SupabaseConversationDataSource(supabaseClient);

  /// Uses real RevenueCat when API keys are configured, otherwise falls back
  /// to [FakeSubscriptionDataSource] for development.
  @lazySingleton
  SubscriptionDataSource get subscriptionDataSource =>
      RevenueCatConfig.isEnabled
      ? RevenueCatSubscriptionDataSource()
      : FakeSubscriptionDataSource();
}
