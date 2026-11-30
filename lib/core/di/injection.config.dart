// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart'
    as _i161;
import 'package:myapp/app/admin/presentation/cubit/admin_access_cubit.dart'
    as _i662;
import 'package:myapp/app/admin/presentation/cubit/admin_broadcast_cubit.dart'
    as _i427;
import 'package:myapp/app/locale/data/datasources/app_locale_data_source.dart'
    as _i634;
import 'package:myapp/app/locale/data/repositories/app_locale_repository.dart'
    as _i910;
import 'package:myapp/app/locale/presentation/cubit/app_locale_cubit.dart'
    as _i686;
import 'package:myapp/app/moderation/data/datasources/moderation_data_source.dart'
    as _i563;
import 'package:myapp/app/moderation/data/repositories/moderation_repository.dart'
    as _i217;
import 'package:myapp/app/moderation/presentation/cubit/blocked_user_cubit.dart'
    as _i1031;
import 'package:myapp/app/moderation/presentation/cubit/report_cubit.dart'
    as _i207;
import 'package:myapp/app/notifications/presentation/cubit/notifications_cubit.dart'
    as _i463;
import 'package:myapp/app/paywall/presentation/paywall_presenter.dart' as _i300;
import 'package:myapp/app/profile/presentation/cubit/account_actions_cubit.dart'
    as _i639;
import 'package:myapp/app/profile/presentation/cubit/delete_account_preflight_cubit.dart'
    as _i833;
import 'package:myapp/app/review/presentation/review_presenter.dart' as _i305;
import 'package:myapp/app/session/data/repositories/session_repository.dart'
    as _i526;
import 'package:myapp/app/session/presentation/cubit/session_cubit.dart'
    as _i934;
import 'package:myapp/core/account/account_files_data_source.dart' as _i793;
import 'package:myapp/core/account/account_files_repository.dart' as _i56;
import 'package:myapp/core/di/app_module.dart' as _i832;
import 'package:myapp/features/admin/data/datasources/admin_data_source.dart'
    as _i738;
import 'package:myapp/features/admin/data/repositories/admin_repository.dart'
    as _i824;
import 'package:myapp/features/auth/data/datasources/auth_data_source.dart'
    as _i538;
import 'package:myapp/features/auth/data/repositories/account_bootstrap_repository.dart'
    as _i656;
import 'package:myapp/features/auth/data/repositories/auth_repository.dart'
    as _i37;
import 'package:myapp/features/auth/presentation/cubit/forgot_password_cubit.dart'
    as _i798;
import 'package:myapp/features/auth/presentation/cubit/login_cubit.dart'
    as _i918;
import 'package:myapp/features/auth/presentation/cubit/register_cubit.dart'
    as _i27;
import 'package:myapp/features/auth/presentation/cubit/reset_password_cubit.dart'
    as _i451;
import 'package:myapp/features/auth/presentation/cubit/welcome_cubit.dart'
    as _i491;
import 'package:myapp/features/chat/data/datasources/conversation_data_source.dart'
    as _i445;
import 'package:myapp/features/chat/data/repositories/conversation_repository.dart'
    as _i981;
import 'package:myapp/features/chat/presentation/cubit/chat_cubit.dart' as _i56;
import 'package:myapp/features/chat/presentation/cubit/chat_thread_cubit.dart'
    as _i759;
import 'package:myapp/features/chat/presentation/cubit/listing_contact_cubit.dart'
    as _i515;
import 'package:myapp/features/chat/presentation/cubit/support_contact_cubit.dart'
    as _i584;
import 'package:myapp/features/connectivity/data/datasources/connectivity_data_source.dart'
    as _i895;
import 'package:myapp/features/connectivity/data/repositories/connectivity_repository.dart'
    as _i220;
import 'package:myapp/features/connectivity/presentation/cubit/connectivity_cubit.dart'
    as _i165;
import 'package:myapp/features/listings/data/datasources/listing_data_source.dart'
    as _i837;
import 'package:myapp/features/listings/data/datasources/listing_engagement_data_source.dart'
    as _i282;
import 'package:myapp/features/listings/data/datasources/listing_photo_data_source.dart'
    as _i148;
import 'package:myapp/features/listings/data/datasources/listing_suggestion_data_source.dart'
    as _i144;
import 'package:myapp/features/listings/data/datasources/listing_view_data_source.dart'
    as _i337;
import 'package:myapp/features/listings/data/datasources/offer_data_source.dart'
    as _i964;
import 'package:myapp/features/listings/data/datasources/purchase_data_source.dart'
    as _i979;
import 'package:myapp/features/listings/data/datasources/saved_search_data_source.dart'
    as _i731;
import 'package:myapp/features/listings/data/repositories/listing_engagement_repository.dart'
    as _i802;
import 'package:myapp/features/listings/data/repositories/listing_photo_repository.dart'
    as _i830;
import 'package:myapp/features/listings/data/repositories/listing_repository.dart'
    as _i413;
import 'package:myapp/features/listings/data/repositories/listing_suggestion_repository.dart'
    as _i348;
import 'package:myapp/features/listings/data/repositories/listing_view_repository.dart'
    as _i953;
import 'package:myapp/features/listings/data/repositories/offer_repository.dart'
    as _i132;
import 'package:myapp/features/listings/data/repositories/purchase_repository.dart'
    as _i942;
import 'package:myapp/features/listings/data/repositories/saved_search_repository.dart'
    as _i460;
import 'package:myapp/features/listings/models/listing_mode.dart' as _i182;
import 'package:myapp/features/listings/presentation/cubit/listing_by_id_cubit.dart'
    as _i166;
import 'package:myapp/features/listings/presentation/cubit/listing_form_cubit.dart'
    as _i430;
import 'package:myapp/features/listings/presentation/cubit/listing_search_cubit.dart'
    as _i172;
import 'package:myapp/features/listings/presentation/cubit/my_listings_cubit.dart'
    as _i270;
import 'package:myapp/features/listings/presentation/cubit/offers_cubit.dart'
    as _i746;
import 'package:myapp/features/listings/presentation/cubit/purchases_cubit.dart'
    as _i516;
import 'package:myapp/features/listings/presentation/cubit/reservation_requests_cubit.dart'
    as _i832;
import 'package:myapp/features/listings/presentation/cubit/saved_searches_cubit.dart'
    as _i11;
import 'package:myapp/features/notifications/data/datasources/notification_data_source.dart'
    as _i363;
import 'package:myapp/features/notifications/data/datasources/notification_preferences_data_source.dart'
    as _i716;
import 'package:myapp/features/notifications/data/repositories/notification_preferences_repository.dart'
    as _i801;
import 'package:myapp/features/notifications/data/repositories/notification_repository.dart'
    as _i45;
import 'package:myapp/features/notifications/presentation/cubit/notification_preferences_cubit.dart'
    as _i101;
import 'package:myapp/features/onboarding/data/datasources/onboarding_data_source.dart'
    as _i748;
import 'package:myapp/features/onboarding/data/repositories/onboarding_repository.dart'
    as _i131;
import 'package:myapp/features/onboarding/presentation/cubit/onboarding_cubit.dart'
    as _i529;
import 'package:myapp/features/profiles/data/datasources/shared_user_apps_data_source.dart'
    as _i842;
import 'package:myapp/features/profiles/data/datasources/shared_user_data_source.dart'
    as _i381;
import 'package:myapp/features/profiles/data/datasources/user_profile_data_source.dart'
    as _i843;
import 'package:myapp/features/profiles/data/repositories/shared_user_apps_repository.dart'
    as _i504;
import 'package:myapp/features/profiles/data/repositories/shared_user_repository.dart'
    as _i636;
import 'package:myapp/features/profiles/data/repositories/user_profile_repository.dart'
    as _i868;
import 'package:myapp/features/profiles/presentation/cubit/profile_cubit.dart'
    as _i463;
import 'package:myapp/features/subscription/data/datasources/subscription_data_source.dart'
    as _i138;
import 'package:myapp/features/subscription/data/repositories/subscription_repository.dart'
    as _i894;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i454.SupabaseClient>(() => appModule.supabaseClient);
    gh.lazySingleton<_i161.InternetConnection>(
      () => appModule.internetConnection,
    );
    gh.lazySingleton<_i793.AccountFilesDataSource>(
      () => appModule.accountFilesDataSource,
    );
    gh.lazySingleton<_i563.ModerationDataSource>(
      () => appModule.moderationDataSource,
    );
    gh.lazySingleton<_i538.AuthDataSource>(() => appModule.authDataSource);
    gh.lazySingleton<_i381.SharedUserDataSource>(
      () => appModule.sharedUserDataSource,
    );
    gh.lazySingleton<_i842.SharedUserAppsDataSource>(
      () => appModule.sharedUserAppsDataSource,
    );
    gh.lazySingleton<_i843.UserProfileDataSource>(
      () => appModule.userProfileDataSource,
    );
    gh.lazySingleton<_i837.ListingDataSource>(
      () => appModule.listingDataSource,
    );
    gh.lazySingleton<_i148.ListingPhotoDataSource>(
      () => appModule.listingPhotoDataSource,
    );
    gh.lazySingleton<_i144.ListingSuggestionDataSource>(
      () => appModule.listingSuggestionDataSource,
    );
    gh.lazySingleton<_i337.ListingViewDataSource>(
      () => appModule.listingViewDataSource,
    );
    gh.lazySingleton<_i282.ListingEngagementDataSource>(
      () => appModule.listingEngagementDataSource,
    );
    gh.lazySingleton<_i979.PurchaseDataSource>(
      () => appModule.purchaseDataSource,
    );
    gh.lazySingleton<_i964.OfferDataSource>(() => appModule.offerDataSource);
    gh.lazySingleton<_i731.SavedSearchDataSource>(
      () => appModule.savedSearchDataSource,
    );
    gh.lazySingleton<_i738.AdminDataSource>(() => appModule.adminDataSource);
    gh.lazySingleton<_i363.NotificationDataSource>(
      () => appModule.notificationDataSource,
    );
    gh.lazySingleton<_i716.NotificationPreferencesDataSource>(
      () => appModule.notificationPreferencesDataSource,
    );
    gh.lazySingleton<_i445.ConversationDataSource>(
      () => appModule.conversationDataSource,
    );
    gh.lazySingleton<_i138.SubscriptionDataSource>(
      () => appModule.subscriptionDataSource,
    );
    gh.lazySingleton<_i217.ModerationRepository>(
      () => _i217.ModerationRepositoryImpl(gh<_i563.ModerationDataSource>()),
    );
    gh.lazySingleton<_i748.OnboardingDataSource>(
      () => _i748.OnboardingDataSourceImpl(),
    );
    gh.lazySingleton<_i830.ListingPhotoRepository>(
      () =>
          _i830.ListingPhotoRepositoryImpl(gh<_i148.ListingPhotoDataSource>()),
    );
    gh.lazySingleton<_i868.UserProfileRepository>(
      () => _i868.UserProfileRepositoryImpl(gh<_i843.UserProfileDataSource>()),
    );
    gh.lazySingleton<_i981.ConversationRepository>(
      () =>
          _i981.ConversationRepositoryImpl(gh<_i445.ConversationDataSource>()),
    );
    gh.lazySingleton<_i460.SavedSearchRepository>(
      () => _i460.SavedSearchRepositoryImpl(gh<_i731.SavedSearchDataSource>()),
    );
    gh.lazySingleton<_i56.AccountFilesRepository>(
      () => _i56.AccountFilesRepositoryImpl(gh<_i793.AccountFilesDataSource>()),
    );
    gh.lazySingleton<_i636.SharedUserRepository>(
      () => _i636.SharedUserRepositoryImpl(gh<_i381.SharedUserDataSource>()),
    );
    gh.lazySingleton<_i348.ListingSuggestionRepository>(
      () => _i348.ListingSuggestionRepositoryImpl(
        gh<_i144.ListingSuggestionDataSource>(),
      ),
    );
    gh.lazySingleton<_i894.SubscriptionRepository>(
      () =>
          _i894.SubscriptionRepositoryImpl(gh<_i138.SubscriptionDataSource>()),
    );
    gh.lazySingleton<_i45.NotificationRepository>(
      () => _i45.NotificationRepositoryImpl(gh<_i363.NotificationDataSource>()),
    );
    gh.lazySingleton<_i131.OnboardingRepository>(
      () => _i131.OnboardingRepositoryImpl(gh<_i748.OnboardingDataSource>()),
    );
    gh.factory<_i529.OnboardingCubit>(
      () => _i529.OnboardingCubit(gh<_i131.OnboardingRepository>()),
    );
    gh.lazySingleton<_i634.AppLocaleDataSource>(
      () => _i634.SharedPreferencesAppLocaleDataSource(
        gh<_i460.SharedPreferences>(),
      ),
    );
    gh.lazySingleton<_i504.SharedUserAppsRepository>(
      () => _i504.SharedUserAppsRepositoryImpl(
        gh<_i842.SharedUserAppsDataSource>(),
      ),
    );
    gh.lazySingleton<_i895.ConnectivityDataSource>(
      () => _i895.InternetConnectionDataSource(gh<_i161.InternetConnection>()),
    );
    gh.lazySingleton<_i132.OfferRepository>(
      () => _i132.OfferRepositoryImpl(gh<_i964.OfferDataSource>()),
    );
    gh.lazySingleton<_i801.NotificationPreferencesRepository>(
      () => _i801.NotificationPreferencesRepositoryImpl(
        gh<_i716.NotificationPreferencesDataSource>(),
      ),
    );
    gh.lazySingleton<_i910.AppLocaleRepository>(
      () => _i910.AppLocaleRepositoryImpl(gh<_i634.AppLocaleDataSource>()),
    );
    gh.lazySingleton<_i305.ReviewPresenter>(
      () => _i305.AppReviewPresenter(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i802.ListingEngagementRepository>(
      () => _i802.ListingEngagementRepositoryImpl(
        gh<_i282.ListingEngagementDataSource>(),
      ),
    );
    gh.lazySingleton<_i824.AdminRepository>(
      () => _i824.AdminRepositoryImpl(gh<_i738.AdminDataSource>()),
    );
    gh.lazySingleton<_i953.ListingViewRepository>(
      () => _i953.ListingViewRepositoryImpl(gh<_i337.ListingViewDataSource>()),
    );
    gh.factory<_i833.DeleteAccountPreflightCubit>(
      () => _i833.DeleteAccountPreflightCubit(
        gh<_i504.SharedUserAppsRepository>(),
      ),
    );
    gh.lazySingleton<_i942.PurchaseRepository>(
      () => _i942.PurchaseRepositoryImpl(gh<_i979.PurchaseDataSource>()),
    );
    gh.lazySingleton<_i413.ListingRepository>(
      () => _i413.ListingRepositoryImpl(gh<_i837.ListingDataSource>()),
    );
    gh.factoryParam<_i166.ListingByIdCubit, String, dynamic>(
      (listingId, _) =>
          _i166.ListingByIdCubit(listingId, gh<_i413.ListingRepository>()),
    );
    gh.lazySingleton<_i656.AccountBootstrapRepository>(
      () => _i656.AccountBootstrapRepositoryImpl(
        gh<_i636.SharedUserRepository>(),
        gh<_i842.SharedUserAppsDataSource>(),
      ),
    );
    gh.lazySingleton<_i220.ConnectivityRepository>(
      () =>
          _i220.ConnectivityRepositoryImpl(gh<_i895.ConnectivityDataSource>()),
      dispose: (i) => i.dispose(),
    );
    gh.lazySingleton<_i37.AuthRepository>(
      () => _i37.AuthRepositoryImpl(
        gh<_i538.AuthDataSource>(),
        gh<_i656.AccountBootstrapRepository>(),
      ),
    );
    gh.lazySingleton<_i686.AppLocaleCubit>(
      () => _i686.AppLocaleCubit(gh<_i910.AppLocaleRepository>()),
    );
    gh.lazySingleton<_i526.SessionRepository>(
      () => _i526.SessionRepositoryImpl(
        gh<_i37.AuthRepository>(),
        gh<_i636.SharedUserRepository>(),
        gh<_i894.SubscriptionRepository>(),
      ),
    );
    gh.factoryParam<_i172.ListingSearchCubit, _i182.ListingMode, dynamic>(
      (mode, _) => _i172.ListingSearchCubit(
        mode,
        gh<_i526.SessionRepository>(),
        gh<_i413.ListingRepository>(),
        gh<_i953.ListingViewRepository>(),
        gh<_i802.ListingEngagementRepository>(),
      ),
    );
    gh.factory<_i832.ReservationRequestsCubit>(
      () => _i832.ReservationRequestsCubit(
        gh<_i526.SessionRepository>(),
        gh<_i802.ListingEngagementRepository>(),
      ),
    );
    gh.factory<_i56.ChatCubit>(
      () => _i56.ChatCubit(
        gh<_i526.SessionRepository>(),
        gh<_i981.ConversationRepository>(),
        gh<_i217.ModerationRepository>(),
      ),
    );
    gh.lazySingleton<_i165.ConnectivityCubit>(
      () => _i165.ConnectivityCubit(gh<_i220.ConnectivityRepository>()),
    );
    gh.factory<_i516.PurchasesCubit>(
      () => _i516.PurchasesCubit(
        gh<_i526.SessionRepository>(),
        gh<_i942.PurchaseRepository>(),
      ),
    );
    gh.lazySingleton<_i463.NotificationsCubit>(
      () => _i463.NotificationsCubit(
        gh<_i526.SessionRepository>(),
        gh<_i45.NotificationRepository>(),
        gh<_i801.NotificationPreferencesRepository>(),
        gh<_i460.SavedSearchRepository>(),
        gh<_i413.ListingRepository>(),
      ),
    );
    gh.factory<_i798.ForgotPasswordCubit>(
      () => _i798.ForgotPasswordCubit(gh<_i37.AuthRepository>()),
    );
    gh.factory<_i918.LoginCubit>(
      () => _i918.LoginCubit(gh<_i37.AuthRepository>()),
    );
    gh.factory<_i27.RegisterCubit>(
      () => _i27.RegisterCubit(gh<_i37.AuthRepository>()),
    );
    gh.factory<_i451.ResetPasswordCubit>(
      () => _i451.ResetPasswordCubit(gh<_i37.AuthRepository>()),
    );
    gh.factory<_i491.WelcomeCubit>(
      () => _i491.WelcomeCubit(gh<_i37.AuthRepository>()),
    );
    gh.factory<_i101.NotificationPreferencesCubit>(
      () => _i101.NotificationPreferencesCubit(
        gh<_i526.SessionRepository>(),
        gh<_i801.NotificationPreferencesRepository>(),
      ),
    );
    gh.factory<_i515.ListingContactCubit>(
      () => _i515.ListingContactCubit(
        gh<_i526.SessionRepository>(),
        gh<_i981.ConversationRepository>(),
      ),
    );
    gh.factory<_i584.SupportContactCubit>(
      () => _i584.SupportContactCubit(
        gh<_i526.SessionRepository>(),
        gh<_i981.ConversationRepository>(),
      ),
    );
    gh.factory<_i639.AccountActionsCubit>(
      () => _i639.AccountActionsCubit(
        gh<_i37.AuthRepository>(),
        gh<_i894.SubscriptionRepository>(),
        gh<_i56.AccountFilesRepository>(),
      ),
    );
    gh.factory<_i207.ReportCubit>(
      () => _i207.ReportCubit(
        gh<_i526.SessionRepository>(),
        gh<_i217.ModerationRepository>(),
      ),
    );
    gh.factory<_i430.ListingFormCubit>(
      () => _i430.ListingFormCubit(
        gh<_i526.SessionRepository>(),
        gh<_i413.ListingRepository>(),
        gh<_i830.ListingPhotoRepository>(),
        gh<_i348.ListingSuggestionRepository>(),
        gh<_i132.OfferRepository>(),
      ),
    );
    gh.lazySingleton<_i463.ProfileCubit>(
      () => _i463.ProfileCubit(
        gh<_i526.SessionRepository>(),
        gh<_i868.UserProfileRepository>(),
        gh<_i636.SharedUserRepository>(),
      ),
    );
    gh.lazySingleton<_i934.SessionCubit>(
      () => _i934.SessionCubit(gh<_i526.SessionRepository>()),
    );
    gh.factory<_i746.OffersCubit>(
      () => _i746.OffersCubit(
        gh<_i526.SessionRepository>(),
        gh<_i132.OfferRepository>(),
      ),
    );
    gh.factoryParam<_i759.ChatThreadCubit, String, dynamic>(
      (conversationId, _) => _i759.ChatThreadCubit(
        conversationId,
        gh<_i526.SessionRepository>(),
        gh<_i981.ConversationRepository>(),
      ),
    );
    gh.factory<_i270.MyListingsCubit>(
      () => _i270.MyListingsCubit(
        gh<_i526.SessionRepository>(),
        gh<_i413.ListingRepository>(),
        gh<_i830.ListingPhotoRepository>(),
      ),
    );
    gh.factory<_i662.AdminAccessCubit>(
      () => _i662.AdminAccessCubit(
        gh<_i526.SessionRepository>(),
        gh<_i824.AdminRepository>(),
      ),
    );
    gh.factory<_i427.AdminBroadcastCubit>(
      () => _i427.AdminBroadcastCubit(
        gh<_i526.SessionRepository>(),
        gh<_i824.AdminRepository>(),
      ),
    );
    gh.factoryParam<_i1031.BlockedUserCubit, String, dynamic>(
      (blockedUserId, _) => _i1031.BlockedUserCubit(
        blockedUserId,
        gh<_i526.SessionRepository>(),
        gh<_i217.ModerationRepository>(),
      ),
    );
    gh.factory<_i11.SavedSearchesCubit>(
      () => _i11.SavedSearchesCubit(
        gh<_i526.SessionRepository>(),
        gh<_i460.SavedSearchRepository>(),
      ),
    );
    gh.lazySingleton<_i300.PaywallPresenter>(
      () => _i300.AppPaywallPresenter(
        gh<_i894.SubscriptionRepository>(),
        gh<_i934.SessionCubit>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i832.AppModule {}
