// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Kids\' Lublin';

  @override
  String get localizationBootstrap => 'App localization is configured.';

  @override
  String get errorInvalidCredentials => 'Invalid email or password.';

  @override
  String get errorAnonymousAuthDisabled =>
      'Guest sign-in is currently disabled.';

  @override
  String get errorEmailAlreadyRegistered =>
      'This email address is already registered.';

  @override
  String get errorEmail => 'Check the email address and try again.';

  @override
  String get errorPassword => 'Check the password and try again.';

  @override
  String get errorPasswordResetCodeRequired =>
      'Enter the reset code from the email.';

  @override
  String get errorPasswordResetCodeInvalid =>
      'The reset code is invalid. Check it and try again.';

  @override
  String get errorPasswordResetCodeExpired =>
      'The reset code has expired. Request a new one and try again.';

  @override
  String get errorPasswordTooShort =>
      'Use a password with at least 6 characters.';

  @override
  String get errorPasswordsDoNotMatch => 'The passwords do not match.';

  @override
  String get errorNetwork => 'Connection problem. Try again.';

  @override
  String get errorDeleteAccountSetupRequired =>
      'Delete account still requires additional Supabase setup.';

  @override
  String get errorDeleteAccountFailed =>
      'Could not delete the account. Try again.';

  @override
  String get errorSharedUsersSetupRequired =>
      'The shared_users table is missing or its schema does not match the template.';

  @override
  String get errorDeleteAccountNotImplemented =>
      'Delete account is not ready yet.';

  @override
  String get errorUnknown => 'An unexpected error occurred.';

  @override
  String errorWithKey(Object errorKey) {
    return 'An error occurred: $errorKey';
  }

  @override
  String get guestDisplayName => 'Guest';

  @override
  String get registeredUserDisplayName => 'User';

  @override
  String get loadingLabel => 'Loading...';

  @override
  String get sessionErrorTitle => 'Session error';

  @override
  String get accountTypeGuest => 'guest';

  @override
  String get accountTypeRegistered => 'signed in';

  @override
  String get commonYes => 'yes';

  @override
  String get commonNo => 'no';

  @override
  String get limitAccessGuest => 'guest';

  @override
  String get limitAccessRegistered => 'registered';

  @override
  String get limitAccessPro => 'Pro';

  @override
  String get homeTitle => 'Home';

  @override
  String get homePlaceholderAppBarTitle => 'Home';

  @override
  String get homePlaceholderTitle => 'Home Screen';

  @override
  String get homePlaceholderBody => 'You will work here in the home step.';

  @override
  String homePlaceholderStatus(Object value) {
    return 'Status: $value';
  }

  @override
  String get freeLabel => 'Free';

  @override
  String get currentSessionTitle => 'Current session';

  @override
  String sessionUserId(Object value) {
    return 'User ID: $value';
  }

  @override
  String sessionAccountType(Object value) {
    return 'Account type: $value';
  }

  @override
  String sessionEmail(Object value) {
    return 'Email: $value';
  }

  @override
  String sessionDisplayNameValue(Object value) {
    return 'Display name: $value';
  }

  @override
  String sessionFirstName(Object value) {
    return 'First name: $value';
  }

  @override
  String get developerToolsTitle => 'Developer tools';

  @override
  String get retryButtonLabel => 'Try again';

  @override
  String get welcomeTitle => 'Welcome';

  @override
  String get welcomeBody =>
      'Continue as a guest or sign in to an existing account.';

  @override
  String get continueAsGuestButtonLabel => 'Continue as guest';

  @override
  String get guestActionRequiresAccount =>
      'Create an account to buy, reserve and send messages.';

  @override
  String get loginButtonLabel => 'Log in';

  @override
  String get loginScreenTitle => 'Log in';

  @override
  String get loginExistingAccountTitle => 'Log in to an existing account';

  @override
  String get loginExistingAccountBody =>
      'Use your email address and password to switch to an existing account.';

  @override
  String get emailFieldLabel => 'Email';

  @override
  String get passwordFieldLabel => 'Password';

  @override
  String get forgotPasswordButtonLabel => 'Forgot password?';

  @override
  String get forgotPasswordScreenTitle => 'Forgot password';

  @override
  String get forgotPasswordTitle => 'Reset your password';

  @override
  String get forgotPasswordBody =>
      'Enter your email address and we\'ll send you a reset code.';

  @override
  String get sendResetCodeButtonLabel => 'Send code';

  @override
  String get resetPasswordScreenTitle => 'Reset password';

  @override
  String get resetPasswordTitle => 'Enter the reset code';

  @override
  String resetPasswordBody(Object email) {
    return 'We sent a reset code to $email. Enter it below and choose a new password.';
  }

  @override
  String get resetCodeFieldLabel => 'Reset code';

  @override
  String get confirmPasswordFieldLabel => 'Confirm new password';

  @override
  String get resetPasswordButtonLabel => 'Change password';

  @override
  String get passwordResetSuccessSnackbar => 'Password changed';

  @override
  String get switchAccountWarningTitle => 'You\'re switching accounts';

  @override
  String get switchAccountWarningBody =>
      'Logging in here will switch you from the current guest account to another account. Guest data is not merged automatically.';

  @override
  String get passwordResetGuestWarningTitle => 'You\'re switching accounts';

  @override
  String get passwordResetGuestWarningBody =>
      'Completing the password reset will switch you from the current guest account to the account linked to this email address. Guest data is not merged automatically.';

  @override
  String get registerScreenTitle => 'Sign up';

  @override
  String get secureGuestAccountTitle => 'Secure this guest account';

  @override
  String get secureGuestAccountBody =>
      'This will keep your current data and connect this guest account to an email address and password.';

  @override
  String get createAccountTitle => 'Create an account';

  @override
  String get createAccountBody =>
      'Sign up to keep your listings and messages available on every device.';

  @override
  String get registerButtonLabel => 'Sign up';

  @override
  String get registerLoginInsteadHint =>
      'You can log in to that account instead. Logging in will switch you away from the current guest account — guest data is not merged automatically.';

  @override
  String get registerLoginInsteadButtonLabel => 'Log in to this account';

  @override
  String get profileSavedSnackbar => 'Profile saved';

  @override
  String get proEnabledSnackbar => 'Pro enabled';

  @override
  String get createAccountButtonLabel => 'Create account';

  @override
  String get loginNoAccountHint => 'No account yet?';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileLanguageSectionTitle => 'App language';

  @override
  String get profileLanguageSectionDescription =>
      'Choose whether the app should use the device language, Polish, or English.';

  @override
  String get firstNameFieldLabel => 'First name';

  @override
  String get editProfileTitle => 'Edit profile';

  @override
  String get profileEditButtonLabel => 'Edit profile';

  @override
  String get personalDataSectionTitle => 'Personal details';

  @override
  String get lastNameFieldLabel => 'Last name';

  @override
  String get districtFieldLabel => 'District';

  @override
  String get phoneFieldLabel => 'Phone';

  @override
  String get childrenFieldLabel => 'Children';

  @override
  String get childrenFieldHint => 'E.g. Gabby 1 year, Andy 5 years';

  @override
  String get avatarFieldLabel => 'Avatar';

  @override
  String get avatarFieldHint => 'Choose an avatar';

  @override
  String get profileGenderLabel => 'Gender';

  @override
  String get profileGenderFemale => 'Female';

  @override
  String get profileGenderMale => 'Male';

  @override
  String get saveProfileButtonLabel => 'Save profile';

  @override
  String get profileNotProvided => 'Not provided';

  @override
  String get profileEmailReadOnlyHint =>
      'The email address comes from your account and cannot be changed here.';

  @override
  String get errorProfileSessionMissing =>
      'No active session found. Please log in again.';

  @override
  String get errorListingContactSessionMissing =>
      'No active session found. Please log in again to send a message.';

  @override
  String get errorListingContactOwnListing =>
      'This is your own listing — you cannot buy from yourself.';

  @override
  String get errorPurchaseSessionMissing =>
      'No active session found. Please log in again.';

  @override
  String get errorPurchaseOwnListing => 'This is your own listing.';

  @override
  String get errorPurchaseWantedListing =>
      'This is a “Wanted” listing — use “I have it”.';

  @override
  String get errorListingUnavailable => 'This listing is no longer available.';

  @override
  String get errorPurchaseNotFound => 'Purchase not found.';

  @override
  String get errorListingNotFound => 'Listing not found.';

  @override
  String get errorOfferSessionMissing =>
      'No active session found. Please log in again.';

  @override
  String get errorOfferOwnListing =>
      'You cannot send an offer to your own listing.';

  @override
  String get errorOfferNotWantedListing =>
      'Offers can only be sent to “Wanted” listings.';

  @override
  String get errorOfferInvalidStatus => 'Invalid offer decision.';

  @override
  String get errorOfferNotFound => 'Offer not found.';

  @override
  String get errorOfferTargetMissing =>
      'Could not determine the offer recipient.';

  @override
  String get errorReservationSessionMissing =>
      'No active session found. Please log in again.';

  @override
  String get errorReservationOwnListing =>
      'You cannot request a reservation for your own listing.';

  @override
  String get errorReservationNotAllowed => 'This listing cannot be reserved.';

  @override
  String get errorReservationExists =>
      'Your reservation request is already waiting for a decision.';

  @override
  String get errorReservationInvalidStatus => 'Invalid reservation decision.';

  @override
  String get errorReservationNotPending =>
      'This reservation request has already been decided.';

  @override
  String get errorReservationNotFound => 'Reservation not found.';

  @override
  String get errorSupportSessionMissing =>
      'No active session found. Please log in again.';

  @override
  String get errorSupportUnavailable => 'Contact is unavailable right now.';

  @override
  String get errorSupportOwnAccount =>
      'You cannot start a chat with your own account.';

  @override
  String get languageOptionSystem => 'Automatic';

  @override
  String get languageOptionSystemDescription =>
      'Uses the device language. For unsupported languages, the app falls back to English.';

  @override
  String get languageOptionPolish => 'Polski';

  @override
  String get languageOptionEnglish => 'English';

  @override
  String get saveFirstNameButtonLabel => 'Save first name';

  @override
  String get accountSecuredSnackbar => 'Account secured';

  @override
  String get logoutButtonLabel => 'Log out';

  @override
  String get buyProButtonLabel => 'Buy Pro';

  @override
  String get proPlaceholderTitle => 'Pro purchases are not connected yet';

  @override
  String get proPlaceholderBodyProfile =>
      'This template already supports the Pro upgrade flow in the UI, but the real RevenueCat paywall still needs to be connected in the RevenueCat setup step.';

  @override
  String get deleteAccountButtonLabel => 'Delete account';

  @override
  String get discardChangesTitle => 'Discard changes?';

  @override
  String get discardChangesBody =>
      'You have unsaved changes. If you leave now, they will be lost.';

  @override
  String get stayButtonLabel => 'Stay';

  @override
  String get discardButtonLabel => 'Discard';

  @override
  String get closeButtonLabel => 'Close';

  @override
  String get developerDiagnosticsTitle => 'Debug-only diagnostics';

  @override
  String get developerDiagnosticsBody =>
      'Use this screen to inspect the local app configuration and integration status.';

  @override
  String get sessionSectionTitle => 'Session';

  @override
  String get loggedInLabel => 'Signed in';

  @override
  String get anonymousLabel => 'Anonymous';

  @override
  String get limitAccessLabel => 'Limit access';

  @override
  String get userIdLabel => 'User ID';

  @override
  String get emailLabel => 'Email';

  @override
  String get displayNameLabel => 'Display name';

  @override
  String get supabaseSectionTitle => 'Supabase';

  @override
  String get keysConfiguredLabel => 'Keys configured';

  @override
  String get supabaseUrlLabel => 'Supabase URL';

  @override
  String get missingValueLabel => 'missing';

  @override
  String get storeScreenshotsSectionTitle => 'Store screenshots';

  @override
  String get storeScreenshot1ButtonLabel => 'Screenshot 1';

  @override
  String get storeScreenshot2ButtonLabel => 'Screenshot 2';

  @override
  String get storeScreenshot3ButtonLabel => 'Screenshot 3';

  @override
  String get storeScreenshot4ButtonLabel => 'Screenshot 4';

  @override
  String get storeScreenshot5ButtonLabel => 'Screenshot 5';

  @override
  String get missingSupabaseAgentPrompt =>
      'Connect `Supabase MCP` to my Supabase project and fill `config/api-keys.json` with `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`.';

  @override
  String get missingSupabaseTitle => 'Supabase keys are missing';

  @override
  String get missingSupabaseBody =>
      'Add Supabase keys to the config file and restart the app.';

  @override
  String get missingSupabaseFileLabel => 'Fill in this file';

  @override
  String get missingSupabaseFilePath => 'config/api-keys.json';

  @override
  String get missingSupabaseStep1Title => 'Step 1: install `Supabase MCP`';

  @override
  String get missingSupabaseStep1Body =>
      'First add `Supabase MCP` to your AI agent.';

  @override
  String get missingSupabaseStep2Title =>
      'Step 2: paste this prompt into the agent';

  @override
  String get copyPromptButtonLabel => 'Copy prompt';

  @override
  String get promptCopiedSnackbar => 'Prompt copied';

  @override
  String get missingSupabaseStep3Title => 'Step 3: close and reopen the app';

  @override
  String get missingSupabaseStep3Body =>
      'When the agent fills in the keys file, close the app and launch it again.';

  @override
  String get sharedUsersAgentPrompt =>
      'Run command file `docs/commands/04_supabase/08_supabase-shared-users-setup.md` and bring the `shared_users` table to minimal compatibility with this project using `Supabase MCP`.';

  @override
  String get sharedUsersSetupTitle =>
      'The `shared_users` table is missing in Supabase';

  @override
  String get sharedUsersSetupBody =>
      'The app cannot load additional user data, such as the first name, because the `shared_users` table does not exist or its structure does not match the minimal assumptions.';

  @override
  String get sharedUsersGuideLabel => 'Use the prepared guide:';

  @override
  String get sharedUsersGuideFile =>
      'docs/commands/04_supabase/08_supabase-shared-users-setup.md';

  @override
  String get sharedUsersAiPromptTitle => 'Paste this prompt into your AI agent';

  @override
  String get sharedUsersAiHelpBody =>
      'If your AI agent has access to Supabase MCP, it can configure everything for you automatically using the prepared guide.';

  @override
  String get deleteAccountConfirmationTitle => 'Delete account';

  @override
  String get deleteAccountPermanentWarning =>
      'Your account will be permanently deleted along with all your data. This action cannot be undone.';

  @override
  String get deleteAccountOtherAppsWarning =>
      'You will also lose access to the following apps:';

  @override
  String get deleteAccountAppsCheckFailed =>
      'We could not check which other apps use this account. Deleting it will still remove the shared Supabase account and may affect other apps from this developer.';

  @override
  String get deleteAccountCheckboxLabel =>
      'I understand that my data in all apps will be deleted';

  @override
  String get deleteAccountCheckboxLabelSimple =>
      'I understand that this action is irreversible';

  @override
  String get deleteAccountSuccessSnackbar => 'Account deleted';

  @override
  String get deleteAccountConfirmButton => 'Delete my account';

  @override
  String get reviewDebugDialogTitle => 'Debug: review request';

  @override
  String get reviewDebugDialogBody =>
      'A production build would now try to show the native app review prompt.';

  @override
  String get reviewDebugDialogOkButtonLabel => 'OK';

  @override
  String get connectivityLabel => 'Internet';

  @override
  String get connectivityStatusConnected => 'connected';

  @override
  String get connectivityStatusDisconnected => 'disconnected';

  @override
  String get connectivityStatusChecking => 'checking...';

  @override
  String get connectivityOfflineBanner => 'No internet connection';

  @override
  String get homeCategorySalesPlatform => 'Sales Platform';

  @override
  String get homeCategoryAttractions => 'Attractions';

  @override
  String get homeCategoryEvents => 'Events';

  @override
  String get homeCategoryEducation => 'Education';

  @override
  String get homeCategoryStationaryShops => 'Local Shops';

  @override
  String get homeCategoryChatter => 'Chatter';

  @override
  String get homeCategoryHealthcare => 'Healthcare';

  @override
  String get homeCategoryTutoring => 'Tutoring';

  @override
  String get homeCategoryExtracurricular => 'Extracurricular Activities';

  @override
  String get homeCategoryNannies => 'Nannies';

  @override
  String get homeSellDialogTitle => 'Sales Platform';

  @override
  String get homeSellDialogChooseOption => 'Choose an option:';

  @override
  String get homeSellOptionSell => 'Sell';

  @override
  String get homeSellOptionSellDescription => 'Publish a sale listing';

  @override
  String get homeSellOptionGive => 'Give away';

  @override
  String get homeSellOptionGiveDescription => 'Give an item away for free';

  @override
  String get homeSellOptionBuy => 'Buy';

  @override
  String get homeSellOptionBuyDescription => 'Looking for an item to buy';

  @override
  String get homeSellDialogClose => 'Close';

  @override
  String get myListingsTitle => 'Your listings';

  @override
  String get myListingsEntrySubtitle => 'Active, finished and reserved';

  @override
  String get myListingsTabActive => 'Active';

  @override
  String get myListingsTabFinished => 'Finished';

  @override
  String get myListingsTabReserved => 'Reservations';

  @override
  String get myListingsEmptyActive => 'You have no active listings yet.';

  @override
  String get myListingsEmptyFinished => 'No finished listings.';

  @override
  String get myListingsEmptyReserved => 'No reservations.';

  @override
  String myListingsReservedFor(String name) {
    return 'Reserved for: $name';
  }

  @override
  String get listingStatusActive => 'Active';

  @override
  String get listingStatusFinished => 'Finished';

  @override
  String get listingStatusReserved => 'Reserved';

  @override
  String get listingDetailsTitle => 'Listing details';

  @override
  String listingPriceLabel(String price) {
    return 'PLN $price';
  }

  @override
  String get listingViewedBadge => 'Viewed';

  @override
  String get chatTitle => 'Chat';

  @override
  String get chatTabCurrent => 'Current';

  @override
  String get chatTabTrash => 'Trash';

  @override
  String get chatEmptyCurrent => 'No current conversations.';

  @override
  String get chatEmptyTrash => 'Trash is empty.';

  @override
  String get chatSellerFallbackName => 'Seller';

  @override
  String get chatThreadEmpty => 'No messages yet. Write the first one.';

  @override
  String get chatMessageHint => 'Write a message...';

  @override
  String get chatSendTooltip => 'Send';

  @override
  String get listingBuyNowButton => 'Buy now';

  @override
  String get listingBuyNowMessage =>
      'Hello, please contact me to arrange the pickup details. Best regards';

  @override
  String get listingBuyNowSentSnackbar => 'Message sent to the seller.';

  @override
  String get listingContactChatButton => 'Chat';

  @override
  String get listingContactCallButton => 'Call';

  @override
  String get listingContactSmsButton => 'SMS';

  @override
  String get listingHaveItButton => 'I have it';

  @override
  String get listingHaveItMessage =>
      'Hello, I have the item you are looking for. Would you like to hear the details?';

  @override
  String get listingActionInterestedFemale => 'I\'m interested';

  @override
  String get listingActionInterestedMale => 'I\'m interested';

  @override
  String get listingActionInterestedNeutral => 'I\'m interested';

  @override
  String get sellNavWatched => 'Watched';

  @override
  String get sellNavReservations => 'Reservations';

  @override
  String get sellNavCategories => 'Categories';

  @override
  String get sellNavAddListing => 'Add listing';

  @override
  String get sellNavChat => 'Chat';

  @override
  String get sellNavProfile => 'Profile';

  @override
  String get reservationsTitle => 'Reservations';

  @override
  String get reservationsEmpty => 'No active reservations.';

  @override
  String get watchedTitle => 'Watched';

  @override
  String get watchedEmpty => 'No watched items.';

  @override
  String get sellScreenTitle => 'Sales Platform';

  @override
  String get giveScreenTitle => 'Give away';

  @override
  String get buyScreenTitle => 'Wanted';

  @override
  String get sellSearchHint => 'Search by title, description or district...';

  @override
  String get sellSearchByPhotoTooltip => 'Search by photo';

  @override
  String get sellPhotoSourceTitle => 'Search by photo';

  @override
  String get sellPhotoTakePhoto => 'Take a photo';

  @override
  String get sellPhotoChooseGallery => 'Choose from gallery';

  @override
  String get sellPhotoSearchActive => 'Searching by photo';

  @override
  String get sellPhotoSearchError => 'Could not load the photo. Try again.';

  @override
  String get sellClearSearchTooltip => 'Clear';

  @override
  String get sellFilterTooltip => 'Filters';

  @override
  String get sellViewGalleryTooltip => 'Gallery';

  @override
  String get sellViewListTooltip => 'List';

  @override
  String get sellViewMosaicTooltip => 'Mosaic';

  @override
  String get sellNearbyTitle => 'Listings nearby';

  @override
  String get sellResultsTitle => 'Search results';

  @override
  String sellResultsCount(int count) {
    return 'Found: $count';
  }

  @override
  String get sellNoResultsTitle => 'No results';

  @override
  String get sellNoResultsBody => 'Try a different phrase or filters.';

  @override
  String get sellClearFiltersButton => 'Clear filters';

  @override
  String get sellNewBadge => 'New';

  @override
  String get sellReserveTooltip => 'Request an 8 h reservation';

  @override
  String get sellReservePendingTooltip => 'Reservation request pending';

  @override
  String get sellCancelReservationTooltip => 'Cancel reservation';

  @override
  String get sellWatchTooltip => 'Add to watched';

  @override
  String get sellUnwatchTooltip => 'Remove from watched';

  @override
  String get compareToolbarTooltip => 'Compare listings';

  @override
  String compareBarCount(int count) {
    return 'To compare: $count of 3';
  }

  @override
  String get compareOpenButton => 'Compare';

  @override
  String get compareClear => 'Clear';

  @override
  String get compareScreenTitle => 'Comparison';

  @override
  String get compareAddTooltip => 'Add to comparison';

  @override
  String get compareRemoveTooltip => 'Remove from comparison';

  @override
  String get compareLimitNote => 'You can compare up to 3 items.';

  @override
  String get compareFieldTitle => 'Title';

  @override
  String get compareFieldPrice => 'Price';

  @override
  String get filtersTitle => 'Filters';

  @override
  String get filtersApplyButton => 'Apply';

  @override
  String get filtersResetButton => 'Clear';

  @override
  String get filtersGenderTitle => 'Gender';

  @override
  String get filtersColorTitle => 'Color';

  @override
  String get filtersSizeTitle => 'Size';

  @override
  String get filtersCategoryTitle => 'Category';

  @override
  String get filtersDistrictTitle => 'District';

  @override
  String get filtersPriceTitle => 'Price';

  @override
  String get filtersPriceFromLabel => 'From';

  @override
  String get filtersPriceToLabel => 'To';

  @override
  String get filtersPriceSuffix => 'PLN';

  @override
  String get filtersOnlyNewLabel => 'Only new';

  @override
  String filtersActiveCount(int count) {
    return 'Active filters: $count';
  }

  @override
  String get sortTitle => 'Sorting';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortCheapest => 'Cheapest first';

  @override
  String get sortMostExpensive => 'Most expensive first';

  @override
  String get genderGirl => 'For girls';

  @override
  String get genderBoy => 'For boys';

  @override
  String get genderUnisex => 'Unisex';

  @override
  String get colorPink => 'Pink';

  @override
  String get colorBlue => 'Blue';

  @override
  String get colorGreen => 'Green';

  @override
  String get colorRed => 'Red';

  @override
  String get colorYellow => 'Yellow';

  @override
  String get colorGrey => 'Grey';

  @override
  String get colorBlack => 'Black';

  @override
  String get colorWhite => 'White';

  @override
  String get colorOrange => 'Orange';

  @override
  String get colorNavy => 'Navy';

  @override
  String get colorPurple => 'Purple';

  @override
  String get colorBrown => 'Brown';

  @override
  String get colorBeige => 'Beige';

  @override
  String get colorMulticolor => 'Multicolor';

  @override
  String get categoryStrollers => 'Strollers';

  @override
  String get categoryCarSeats => 'Car seats';

  @override
  String get categoryToys => 'Toys';

  @override
  String get categoryFurniture => 'Kids room';

  @override
  String get categoryOther => 'Other';

  @override
  String get categoryBabyAccessories => 'Kids accessories';

  @override
  String get categorySchoolSupplies => 'School supplies';

  @override
  String get categoryDecorations => 'Decorations';

  @override
  String get categoryBoysClothes => 'Boys\' clothes';

  @override
  String get categoryGirlsClothes => 'Girls\' clothes';

  @override
  String get categoryBikes => 'Bikes and ride-ons';

  @override
  String get categoryClothes => 'Clothes';

  @override
  String get categoryBooks => 'Books';

  @override
  String get categoryJewelry => 'Jewelry';

  @override
  String get categoryCelebrations => 'Celebrations';

  @override
  String get categoryFashionAccessories => 'Accessories';

  @override
  String get categoryKeepsakes => 'Keepsakes';

  @override
  String get categoryCarnival => 'Carnival';

  @override
  String get categoryHealthSafety => 'Health & safety';

  @override
  String get categoryTherapy => 'Therapy aids';

  @override
  String get categoryGames => 'Games & play';

  @override
  String get categoryShoes => 'Shoes';

  @override
  String get categoryBath => 'Bath & hygiene';

  @override
  String get categoryPottyTraining => 'Potty training';

  @override
  String get categoryDiapering => 'Diapering';

  @override
  String get categoryFeeding => 'Feeding';

  @override
  String get categorySleep => 'Sleep';

  @override
  String get cancelButtonLabel => 'Cancel';

  @override
  String get listingFormAddTitle => 'Add listing';

  @override
  String get listingFormGiveTitle => 'Give item away';

  @override
  String get listingFormBuyTitle => 'Wanted — add listing';

  @override
  String get listingFormEditTitle => 'Edit listing';

  @override
  String get listingFormPhotosLabel => 'Photos';

  @override
  String get listingFormPhotosHint =>
      'Add up to 5 photos. The first one becomes the cover.';

  @override
  String get listingFormAddPhoto => 'Add';

  @override
  String get listingFormPhotoSourceTitle => 'Add photo';

  @override
  String get listingFormTitleLabel => 'Listing title';

  @override
  String get listingFormTitleHint => 'e.g. 3-in-1 stroller';

  @override
  String get listingFormCategoryLabel => 'Category';

  @override
  String get listingFormSubcategoryLabel => 'Subcategory';

  @override
  String get listingFormSubcategoryNone => 'No subcategory';

  @override
  String get listingFormDescriptionLabel => 'Description';

  @override
  String get listingFormDescriptionHint =>
      'Describe the item, its condition and pickup details...';

  @override
  String get listingFormSuggestButton => 'Suggest category and description';

  @override
  String get listingFormSuggestionUnavailable =>
      'AI suggestions are unavailable right now. Please try again later.';

  @override
  String get listingFormSuggestionRateLimited =>
      'Too many suggestion attempts. Wait a moment and try again.';

  @override
  String get listingFormDistrictLabel => 'District';

  @override
  String get listingFormPhoneLabel => 'Phone';

  @override
  String get listingFormPhoneHint => 'e.g. 512 345 678';

  @override
  String get listingFormPriceLabel => 'Price (PLN)';

  @override
  String get listingFormConditionLabel => 'Condition';

  @override
  String get listingFormBrandLabel => 'Brand';

  @override
  String get listingCategorySheetTitle => 'Choose a category';

  @override
  String get listingCategoryAll => 'All';

  @override
  String get listingFormBrandCustomLabel => 'Enter the brand';

  @override
  String get listingFormBrandCustomHint => 'e.g. Kubota';

  @override
  String get listingFormDefectsLabel => 'Defects';

  @override
  String get listingFormDefectsHint =>
      'e.g. a scratch on the casing, missing parts...';

  @override
  String get listingFormSwapLabel => 'Swap for';

  @override
  String get listingFormSwapHint => 'e.g. LEGO bricks, puzzles...';

  @override
  String get listingFormSave => 'Save listing';

  @override
  String get listingFormCreated => 'Listing added.';

  @override
  String get listingFormUpdated => 'Listing updated.';

  @override
  String get listingFormOfferTitle => 'Send an offer';

  @override
  String get listingFormSendOffer => 'Send offer';

  @override
  String get offerSentSnackbar => 'Offer sent.';

  @override
  String get listingFormErrorTitleRequired => 'Enter a listing title.';

  @override
  String get listingFormErrorCategoryRequired => 'Choose a category.';

  @override
  String get listingFormErrorConditionRequired => 'Choose the item condition.';

  @override
  String get listingFormErrorBrandRequired => 'Choose a brand.';

  @override
  String get listingFormErrorDistrictRequired => 'Choose a district.';

  @override
  String get listingFormErrorPhoneRequired => 'Enter a phone number.';

  @override
  String get listingFormErrorPriceRequired => 'Enter a price.';

  @override
  String get listingFormErrorPriceInvalid => 'The price must be a number.';

  @override
  String get listingBrandOther => 'Other brand';

  @override
  String get conditionNew => 'New';

  @override
  String get conditionLikeNew => 'Like new';

  @override
  String get conditionVeryGood => 'Very good';

  @override
  String get conditionGood => 'Good';

  @override
  String get conditionUsed => 'Used';

  @override
  String get conditionForRepair => 'For repair';

  @override
  String get myListingsActionsTooltip => 'Listing options';

  @override
  String get myListingsEdit => 'Edit';

  @override
  String get myListingsEnd => 'End listing';

  @override
  String get myListingsRefresh => 'Refresh listing';

  @override
  String get myListingsShare => 'Share';

  @override
  String get myListingsStats => 'Statistics';

  @override
  String get myListingsEndConfirmTitle => 'End listing?';

  @override
  String get myListingsEndConfirmBody =>
      'The listing will disappear from search results. This cannot be undone.';

  @override
  String get myListingsEnded => 'Listing ended.';

  @override
  String get myListingsDelete => 'Delete listing';

  @override
  String get myListingsDeleteConfirmTitle => 'Delete listing?';

  @override
  String get myListingsDeleteConfirmBody =>
      'The listing and its photos will be permanently removed. This cannot be undone.';

  @override
  String get myListingsDeleted => 'Listing deleted.';

  @override
  String get myListingsRefreshed => 'Listing refreshed.';

  @override
  String get myListingsRefreshHint =>
      'Refresh is available 14 days after publishing.';

  @override
  String get myListingsStatsTitle => 'Listing statistics';

  @override
  String get myListingsStatsViews => 'Views';

  @override
  String get myListingsStatsWatched => 'Watched';

  @override
  String get myListingsStatsReserved => 'Reservation';

  @override
  String get myListingsStatsReservedYes => 'Yes';

  @override
  String get myListingsStatsReservedNo => 'No';

  @override
  String myListingsShareText(String title, String price, String district) {
    return '$title — $price PLN, $district. See it on Dziecięcy Lublin!';
  }

  @override
  String get myListingsShareError => 'Could not share the listing. Try again.';

  @override
  String get categoryPregnancy => 'Pregnancy';

  @override
  String get categoryBabyRegistry => 'Layette';

  @override
  String get categoryInfants => 'Infants';

  @override
  String get categoryChildren => 'Children';

  @override
  String get categoryHome => 'Home';

  @override
  String get profileSettings => 'Settings';

  @override
  String get profileHelp => 'Help';

  @override
  String get profilePurchases => 'Purchases';

  @override
  String get purchasesTitle => 'Purchased items';

  @override
  String get purchasesEmpty => 'You have not bought anything yet.';

  @override
  String get purchasesEmptyHint =>
      'Purchased items appear here after you tap “Buy now”.';

  @override
  String get purchasesCancel => 'Cancel purchase';

  @override
  String get purchasesCancelConfirmTitle => 'Cancel purchase?';

  @override
  String get purchasesCancelConfirmBody =>
      'The listing will return to the home feed and become visible to other users again.';

  @override
  String get purchasesCancelled =>
      'Purchase cancelled. The listing is active again.';

  @override
  String get purchasesMarkReceived => 'Mark as received';

  @override
  String get purchasesReceived => 'Received';

  @override
  String get purchasesReceivedSuccess => 'Marked as received.';

  @override
  String get purchasesReceivedNotice => 'Received items stay in your history.';

  @override
  String get profileOffers => 'Offers';

  @override
  String get profileContact => 'Contact';

  @override
  String get offersTitle => 'Offers';

  @override
  String get offersEmpty => 'You have no offers yet.';

  @override
  String get offersEmptyHint =>
      'Offers for your “Wanted” listings will appear here.';

  @override
  String get offersAccept => 'Accept';

  @override
  String get offersReject => 'Reject';

  @override
  String get offersRejectConfirmTitle => 'Reject this offer?';

  @override
  String get offersRejectConfirmBody =>
      'The offer will be rejected. This cannot be undone.';

  @override
  String get offersAcceptedSnackbar => 'Offer accepted.';

  @override
  String get offersRejectedSnackbar => 'Offer rejected.';

  @override
  String get offersStatusPending => 'New';

  @override
  String get offersStatusAccepted => 'Accepted';

  @override
  String get offersStatusRejected => 'Rejected';

  @override
  String get profileReservationRequests => 'Reservations';

  @override
  String get reservationRequestsTitle => 'Reservations';

  @override
  String get reservationRequestsEmpty =>
      'You have no reservation requests yet.';

  @override
  String get reservationRequestsEmptyHint =>
      'When someone asks to reserve your listing, it will appear here.';

  @override
  String get reservationRequestsAccept => 'Confirm';

  @override
  String get reservationRequestsReject => 'Reject';

  @override
  String get reservationRequestsRejectConfirmTitle =>
      'Reject this reservation request?';

  @override
  String get reservationRequestsRejectConfirmBody =>
      'The person requesting the reservation will be notified.';

  @override
  String get reservationRequestsAcceptedSnackbar => 'Reservation confirmed.';

  @override
  String get reservationRequestsRejectedSnackbar => 'Reservation rejected.';

  @override
  String get reservationRequestPending => 'Pending';

  @override
  String get reservationRequestAccepted => 'Confirmed';

  @override
  String reservationRequestedBy(String name) {
    return 'Request from: $name';
  }

  @override
  String reservationAcceptedUntil(String time) {
    return 'Reserved until $time';
  }

  @override
  String get profileTerms => 'Terms';

  @override
  String get profileAbout => 'About';

  @override
  String get profileLogout => 'Logout';

  @override
  String get profileHelpIntro =>
      'Need help? Below are answers to the most common questions. If you cannot find a solution, contact the app\'s author.';

  @override
  String get profileHelpAddListingQuestion => 'How do I add a listing?';

  @override
  String get profileHelpAddListingAnswer =>
      'In the Sell, Give away, or Wanted section, choose the add button, fill in the title, category, description, district, and photos, then save. A price is required only in the Sell section.';

  @override
  String get profileHelpSectionsQuestion =>
      'What is the difference between Sell, Give away, and Wanted?';

  @override
  String get profileHelpSectionsAnswer =>
      'Sell shows items for sale with a price above 0 PLN. Give away contains free items to pick up. Wanted contains ads from people looking for items — reply to them with the \"I have it\" button.';

  @override
  String get profileHelpFiltersQuestion => 'How do I filter listings?';

  @override
  String get profileHelpFiltersAnswer =>
      'Use the search bar and filters to narrow results by district, category, size, colour, condition, and price. You can also change how the list is displayed.';

  @override
  String get profileHelpContactQuestion => 'How do I contact the seller?';

  @override
  String get profileHelpContactAnswer =>
      'Open the listing details and choose Chat, Call, or SMS. In the Wanted section, use the \"I have it\" button to open the offer form — the offer goes to the person looking for the item under \"Offers\".';

  @override
  String get profileHelpWatchQuestion =>
      'How do watched listings and searches work?';

  @override
  String get profileHelpWatchAnswer =>
      'Use the heart icon to add a listing to your watched items, and save the current search from the results screen. You can return to them from your profile and notifications.';

  @override
  String get profileHelpProfileQuestion =>
      'How do I change my details or district?';

  @override
  String get profileHelpProfileAnswer =>
      'In your Profile, choose Edit profile and update your first name, district, phone, or other details. Changes are saved to your account.';

  @override
  String get profileHelpReportQuestion =>
      'How do I report a problem or a suspicious listing?';

  @override
  String get profileHelpReportAnswer =>
      'If a listing is outdated, untrue, or unsafe, contact the app\'s author. You can find the author\'s details in the About section.';

  @override
  String get profileTermsIntro =>
      'Dziecięcy Lublin is a local marketplace for mums in Lublin. By using the app, you accept the rules below. Please read them carefully.';

  @override
  String get profileTermsAccountTitle => '1. Account and access';

  @override
  String get profileTermsAccountBody =>
      'You can use the app as a guest or create an account. You are responsible for the security of your account and for actions taken in the app. When providing details, you agree to give accurate information.';

  @override
  String get profileTermsListingsTitle => '2. Listings';

  @override
  String get profileTermsListingsBody =>
      'Only add items you actually own and can hand over. The description, condition, photos, and price must match reality. Listings may cover children\'s and household items; do not publish service offers or content unrelated to the app.';

  @override
  String get profileTermsProhibitedTitle => '3. Prohibited content';

  @override
  String get profileTermsProhibitedBody =>
      'It is forbidden to publish unlawful, offensive, or misleading content, content that infringes third-party rights, or items whose sale or transfer is not allowed. We may remove such listings.';

  @override
  String get profileTermsPickupTitle => '4. In-person pickup and payments';

  @override
  String get profileTermsPickupBody =>
      'Listings are for in-person pickup in the chosen Lublin district. The app does not handle payments, does not charge a commission on transactions, and does not arrange delivery. You agree the handover terms directly with the other person.';

  @override
  String get profileTermsSafetyTitle => '5. Contact and safety';

  @override
  String get profileTermsSafetyBody =>
      'Contact others via chat, phone, or SMS. Meet in public places, inspect the item before pickup, and do not send deposits to people you do not know. Report suspicious listings or behaviour.';

  @override
  String get profileTermsContentTitle => '6. Content and photos';

  @override
  String get profileTermsContentBody =>
      'By publishing photos and descriptions, you confirm that you have the right to share them. Do not add photos containing other people\'s personal data without their consent. You keep the rights to your content but grant the app permission to display it within the service.';

  @override
  String get profileTermsLiabilityTitle => '7. Liability';

  @override
  String get profileTermsLiabilityBody =>
      'The app connects users and is not a party to any transaction. Users are responsible for the accuracy of listings, the quality of items, and the handover. As the app creator I am not liable for listing content, the course of transactions, or any damage resulting from contacts between users. You use the app at your own responsibility and with due caution.';

  @override
  String get profileTermsChangesTitle => '8. Changes and contact';

  @override
  String get profileTermsChangesBody =>
      'We may update these terms as the app evolves. We will inform you about significant changes in the app. Continued use after changes means you accept them. If you have questions, use the Help section or contact the app\'s author.';

  @override
  String get profileAboutBody =>
      'Dziecięcy Lublin is a local marketplace for mums in Lublin for buying, selling, and giving away children\'s and household items, with pickup in your own district — no shipping.\n\nThe app connects mums around items children quickly outgrow and replaces the chaos of Facebook groups with a simple district-based layout.';

  @override
  String get profileAboutAuthor => 'Author: Barbara Lato';

  @override
  String get profileAdminBroadcast => 'Send a message to users';

  @override
  String get adminBroadcastTitle => 'Message from the creator';

  @override
  String get adminBroadcastIntro =>
      'The message will appear in the notifications of the selected users.';

  @override
  String get adminBroadcastMessageLabel => 'Message';

  @override
  String get adminBroadcastMessageHint =>
      'Write a message to the Mums of Lublin...';

  @override
  String get adminBroadcastAudienceLabel => 'Audience';

  @override
  String get adminBroadcastAudienceAll => 'All users';

  @override
  String get adminBroadcastAudienceDistrict => 'Users from a selected district';

  @override
  String get adminBroadcastAudienceCategory => 'People watching a category';

  @override
  String get adminBroadcastDistrictLabel => 'District';

  @override
  String get adminBroadcastCategoryLabel => 'Category';

  @override
  String get adminBroadcastSend => 'Send message';

  @override
  String get adminBroadcastSuccess => 'The message has been sent.';

  @override
  String get adminBroadcastForbidden =>
      'This section is available only to the app creator.';

  @override
  String get adminBroadcastMessageRequired => 'Enter the message text.';

  @override
  String get adminBroadcastAudienceRequired => 'Choose a district or category.';

  @override
  String get profilePrivacy => 'Privacy policy';

  @override
  String get profilePrivacyIntro =>
      'We care about your privacy. Below we explain what data we collect, why, and what rights you have. Using the app means you accept this policy.';

  @override
  String get profilePrivacyDataTitle => '1. What data we collect';

  @override
  String get profilePrivacyDataBody =>
      'We collect account data (identifier, e-mail address, first name), profile data (district, phone, children information, avatar), listing and message content, and basic technical data needed to run the app.';

  @override
  String get profilePrivacyPurposeTitle => '2. Why we process it';

  @override
  String get profilePrivacyPurposeBody =>
      'We use the data to run your account, publish listings, enable contact between users, send match notifications, and provide security and support.';

  @override
  String get profilePrivacyStorageTitle => '3. Storage and photos';

  @override
  String get profilePrivacyStorageBody =>
      'Data is stored in Supabase. Listing photos are public and available via URL, so do not include personal data in them. Listings and messages are kept until you delete them or delete your account.';

  @override
  String get profilePrivacySharingTitle => '4. Data sharing';

  @override
  String get profilePrivacySharingBody =>
      'We do not sell data. We use Supabase as our infrastructure provider. Data may be disclosed when required by law.';

  @override
  String get profilePrivacyRightsTitle => '5. Your rights';

  @override
  String get profilePrivacyRightsBody =>
      'You can edit your profile data, delete listings, and delete your account in the app. You have the right to access, correct, and delete your data; for privacy matters contact the app\'s author.';

  @override
  String get profilePrivacySecurityTitle => '6. Security and changes';

  @override
  String get profilePrivacySecurityBody =>
      'We apply technical and organisational measures to protect data, but no internet transmission is fully secure. We may update this policy as the app evolves; we will inform you about significant changes in the app.';

  @override
  String get savedSearchesTitle => 'Watched searches';

  @override
  String get savedSearchesSaveCurrent => 'Save current search';

  @override
  String get savedSearchesEmpty => 'You are not watching any searches yet.';

  @override
  String get savedSearchesAllListings => 'All listings';

  @override
  String get savedSearchesDeleteTooltip => 'Delete search';

  @override
  String get savedSearchesSavedSnackbar => 'Search saved.';

  @override
  String get savedSearchesRemovedSnackbar => 'Search removed.';

  @override
  String savedSearchesFiltersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# filters',
      one: '# filter',
    );
    return '$_temp0';
  }

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsEmpty => 'You have no notifications yet.';

  @override
  String get notificationsMarkAllRead => 'Mark all as read';

  @override
  String get notificationsNewMessageTitle => 'New message';

  @override
  String notificationsNewMessageBody(String listing) {
    return 'New message about “$listing”.';
  }

  @override
  String get notificationsListingMatchTitle => 'New listing for you';

  @override
  String notificationsListingMatchBody(String listing, String search) {
    return '“$listing” matches your watched search “$search”.';
  }

  @override
  String get notificationsListingWatchedTitle => 'New watcher';

  @override
  String notificationsListingWatchedBody(String listing) {
    return 'Someone added your listing “$listing” to watched.';
  }

  @override
  String get notificationsReservationTitle => 'New reservation request';

  @override
  String get notificationsBroadcastTitle => 'Message from the app creator';

  @override
  String notificationsReservationBody(String listing, String name) {
    return 'Your listing “$listing” — $name is asking to reserve it.';
  }

  @override
  String get notificationsReservationAcceptedTitle => 'Reservation confirmed';

  @override
  String notificationsReservationAcceptedBody(String listing, String name) {
    return 'Your reservation for “$listing” was confirmed by $name.';
  }

  @override
  String get notificationsReservationRejectedTitle => 'Reservation rejected';

  @override
  String notificationsReservationRejectedBody(String listing) {
    return 'Your reservation for “$listing” was rejected.';
  }

  @override
  String get notificationsReservationUnknownName => 'someone';

  @override
  String get notificationsSettingsTitle => 'Notifications';

  @override
  String get notificationsSettingsDescription =>
      'Choose how you want to be notified.';

  @override
  String get notificationsMessagesLabel => 'New messages';

  @override
  String get notificationsListingsLabel => 'New listings from watched searches';

  @override
  String get notificationsWatchedLabel => 'New watchers';

  @override
  String get notificationsReservationsLabel => 'New reservations';

  @override
  String get reportDialogTitleListing => 'Report listing';

  @override
  String get reportDialogTitleUser => 'Report user';

  @override
  String get reportDialogTitleMessage => 'Report message';

  @override
  String get reportReasonLabel => 'Reason';

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonProhibited => 'Prohibited item';

  @override
  String get reportReasonFraud => 'Fraud';

  @override
  String get reportReasonOffensive => 'Offensive content';

  @override
  String get reportReasonOther => 'Other reason';

  @override
  String get reportDetailsLabel => 'Details (optional)';

  @override
  String get reportDetailsHint => 'Describe what is wrong';

  @override
  String get reportSubmitButton => 'Send report';

  @override
  String get reportSuccess => 'Thank you, the report was sent.';

  @override
  String get listingShareTooltip => 'Share';

  @override
  String get listingMoreActionsTooltip => 'More options';

  @override
  String get listingReportAction => 'Report listing';

  @override
  String get chatThreadActionsTooltip => 'Conversation options';

  @override
  String get chatReportPeerAction => 'Report user';

  @override
  String get chatBlockPeerAction => 'Block';

  @override
  String get chatUnblockPeerAction => 'Unblock';

  @override
  String get chatBlockConfirmTitle => 'Block this user?';

  @override
  String get chatBlockConfirmBody =>
      'This person will not be able to message you.';

  @override
  String get chatBlockConfirmButton => 'Block';

  @override
  String get chatBlockSuccess => 'User blocked.';

  @override
  String get chatUnblockSuccess => 'User unblocked.';

  @override
  String get chatDeleteConversationAction => 'Delete conversation';

  @override
  String get chatDeleteConversationConfirmTitle => 'Delete conversation?';

  @override
  String get chatDeleteConversationConfirmBody =>
      'The conversation will disappear from your list. The other person still sees the messages.';

  @override
  String get chatDeleteConversationConfirmButton => 'Delete';

  @override
  String get chatDeleteConversationSuccess => 'Conversation deleted.';

  @override
  String get chatAttachPhotoTooltip => 'Add photo';

  @override
  String get chatAttachmentUploadFailed => 'Could not send the photo.';

  @override
  String get chatPhotoMessageLabel => 'Photo';

  @override
  String get errorMessageBlocked => 'You cannot message this user.';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingSlide1Title => 'Buy and sell locally';

  @override
  String get onboardingSlide1Body =>
      'Find kids\' items in your neighbourhood and sell what you no longer need - no shipping or couriers.';

  @override
  String get onboardingSlide2Title => 'Pass on what your kids outgrew';

  @override
  String get onboardingSlide2Body =>
      'Find a new home for clothes, toys and gear instead of keeping them in the closet.';

  @override
  String get onboardingSlide3Title => 'Everything for your family in one place';

  @override
  String get onboardingSlide3Body =>
      'Buy, sell and give away kids\' items in your district. Post listings and connect with moms from Lublin.';

  @override
  String get onboardingSlide4Title => 'Stay in the loop';

  @override
  String get onboardingSlide4Body =>
      'Follow searches and get notified when something for you appears.';

  @override
  String get listingSubcategoryPolishOnlyNote =>
      'Subcategory names are currently available in Polish only.';

  @override
  String listingReservationActiveNotice(String time) {
    return 'This item is reserved until $time. Buying and pickup unlock when the reservation ends.';
  }

  @override
  String get listingReservationPendingNotice =>
      'Your reservation request is waiting for the seller\'s confirmation.';
}
