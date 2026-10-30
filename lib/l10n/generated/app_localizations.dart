import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_pl.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('pl'),
  ];

  /// Technical placeholder used to bootstrap Flutter localization before migrating existing UI strings.
  ///
  /// In pl, this message translates to:
  /// **'Lokalizacja aplikacji jest skonfigurowana.'**
  String get localizationBootstrap;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In pl, this message translates to:
  /// **'NieprawidĹ‚owy email lub hasĹ‚o.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorAnonymousAuthDisabled.
  ///
  /// In pl, this message translates to:
  /// **'Logowanie jako goĹ›Ä‡ jest obecnie wyĹ‚Ä…czone.'**
  String get errorAnonymousAuthDisabled;

  /// No description provided for @errorEmailAlreadyRegistered.
  ///
  /// In pl, this message translates to:
  /// **'Ten adres e-mail jest juĹĽ zarejestrowany.'**
  String get errorEmailAlreadyRegistered;

  /// No description provided for @errorEmail.
  ///
  /// In pl, this message translates to:
  /// **'SprawdĹş adres email i sprĂłbuj ponownie.'**
  String get errorEmail;

  /// No description provided for @errorPassword.
  ///
  /// In pl, this message translates to:
  /// **'SprawdĹş hasĹ‚o i sprĂłbuj ponownie.'**
  String get errorPassword;

  /// No description provided for @errorPasswordResetCodeRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz kod resetu z wiadomoĹ›ci email.'**
  String get errorPasswordResetCodeRequired;

  /// No description provided for @errorPasswordResetCodeInvalid.
  ///
  /// In pl, this message translates to:
  /// **'Kod resetu jest nieprawidĹ‚owy. SprawdĹş go i sprĂłbuj ponownie.'**
  String get errorPasswordResetCodeInvalid;

  /// No description provided for @errorPasswordResetCodeExpired.
  ///
  /// In pl, this message translates to:
  /// **'Kod resetu wygasĹ‚. PoproĹ› o nowy i sprĂłbuj ponownie.'**
  String get errorPasswordResetCodeExpired;

  /// No description provided for @errorPasswordTooShort.
  ///
  /// In pl, this message translates to:
  /// **'UĹĽyj hasĹ‚a o dĹ‚ugoĹ›ci co najmniej 6 znakĂłw.'**
  String get errorPasswordTooShort;

  /// No description provided for @errorPasswordsDoNotMatch.
  ///
  /// In pl, this message translates to:
  /// **'HasĹ‚a nie sÄ… takie same.'**
  String get errorPasswordsDoNotMatch;

  /// No description provided for @errorNetwork.
  ///
  /// In pl, this message translates to:
  /// **'Problem z poĹ‚Ä…czeniem. SprĂłbuj ponownie.'**
  String get errorNetwork;

  /// No description provided for @errorPurchase.
  ///
  /// In pl, this message translates to:
  /// **'Nie udaĹ‚o siÄ™ dokoĹ„czyÄ‡ zakupu. SprĂłbuj ponownie.'**
  String get errorPurchase;

  /// No description provided for @errorPurchaseRestoreFailed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udaĹ‚o siÄ™ przywrĂłciÄ‡ zakupĂłw. SprĂłbuj ponownie.'**
  String get errorPurchaseRestoreFailed;

  /// No description provided for @errorPurchaseIdentityNotReady.
  ///
  /// In pl, this message translates to:
  /// **'Nie udaĹ‚o siÄ™ zweryfikowaÄ‡ Twojego konta do zakupĂłw. SprĂłbuj ponownie.'**
  String get errorPurchaseIdentityNotReady;

  /// No description provided for @errorDeleteAccountSetupRequired.
  ///
  /// In pl, this message translates to:
  /// **'Delete account wymaga jeszcze dokoĹ„czenia setupu w Supabase.'**
  String get errorDeleteAccountSetupRequired;

  /// No description provided for @errorDeleteAccountFailed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udaĹ‚o siÄ™ usunÄ…Ä‡ konta. SprĂłbuj ponownie.'**
  String get errorDeleteAccountFailed;

  /// No description provided for @errorSharedUsersSetupRequired.
  ///
  /// In pl, this message translates to:
  /// **'Brakuje tabeli shared_users albo jej schema nie zgadza siÄ™ z template.'**
  String get errorSharedUsersSetupRequired;

  /// No description provided for @errorDeleteAccountNotImplemented.
  ///
  /// In pl, this message translates to:
  /// **'Usuwanie konta nie jest jeszcze gotowe.'**
  String get errorDeleteAccountNotImplemented;

  /// No description provided for @errorUnknown.
  ///
  /// In pl, this message translates to:
  /// **'WystÄ…piĹ‚ nieoczekiwany bĹ‚Ä…d.'**
  String get errorUnknown;

  /// Fallback error message for unknown error keys.
  ///
  /// In pl, this message translates to:
  /// **'WystÄ…piĹ‚ bĹ‚Ä…d: {errorKey}'**
  String errorWithKey(Object errorKey);

  /// No description provided for @guestDisplayName.
  ///
  /// In pl, this message translates to:
  /// **'GoĹ›Ä‡'**
  String get guestDisplayName;

  /// No description provided for @registeredUserDisplayName.
  ///
  /// In pl, this message translates to:
  /// **'UĹĽytkownik'**
  String get registeredUserDisplayName;

  /// No description provided for @loadingLabel.
  ///
  /// In pl, this message translates to:
  /// **'Ĺadowanie...'**
  String get loadingLabel;

  /// No description provided for @sessionErrorTitle.
  ///
  /// In pl, this message translates to:
  /// **'BĹ‚Ä…d sesji'**
  String get sessionErrorTitle;

  /// No description provided for @accountTypeGuest.
  ///
  /// In pl, this message translates to:
  /// **'goĹ›Ä‡'**
  String get accountTypeGuest;

  /// No description provided for @accountTypeRegistered.
  ///
  /// In pl, this message translates to:
  /// **'zalogowany'**
  String get accountTypeRegistered;

  /// No description provided for @commonYes.
  ///
  /// In pl, this message translates to:
  /// **'tak'**
  String get commonYes;

  /// No description provided for @commonNo.
  ///
  /// In pl, this message translates to:
  /// **'nie'**
  String get commonNo;

  /// No description provided for @limitAccessGuest.
  ///
  /// In pl, this message translates to:
  /// **'goĹ›Ä‡'**
  String get limitAccessGuest;

  /// No description provided for @limitAccessRegistered.
  ///
  /// In pl, this message translates to:
  /// **'zarejestrowany'**
  String get limitAccessRegistered;

  /// No description provided for @limitAccessPro.
  ///
  /// In pl, this message translates to:
  /// **'Pro'**
  String get limitAccessPro;

  /// No description provided for @homeTitle.
  ///
  /// In pl, this message translates to:
  /// **'Start'**
  String get homeTitle;

  /// No description provided for @homePlaceholderAppBarTitle.
  ///
  /// In pl, this message translates to:
  /// **'Home'**
  String get homePlaceholderAppBarTitle;

  /// No description provided for @homePlaceholderTitle.
  ///
  /// In pl, this message translates to:
  /// **'Home Screen'**
  String get homePlaceholderTitle;

  /// No description provided for @homePlaceholderBody.
  ///
  /// In pl, this message translates to:
  /// **'Tutaj bÄ™dziesz pracowaÄ‡ w kroku home.'**
  String get homePlaceholderBody;

  /// No description provided for @homePlaceholderStatus.
  ///
  /// In pl, this message translates to:
  /// **'Status: {value}'**
  String homePlaceholderStatus(Object value);

  /// No description provided for @freeLabel.
  ///
  /// In pl, this message translates to:
  /// **'Free'**
  String get freeLabel;

  /// No description provided for @upgradeToProButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Upgrade to Pro'**
  String get upgradeToProButtonLabel;

  /// No description provided for @proActiveButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Pro aktywne'**
  String get proActiveButtonLabel;

  /// No description provided for @homeRevenueCatKeysMissingBody.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj klucze RevenueCat do config/api-keys.json i uruchom aplikacjÄ™ ponownie, zanim przetestujesz paywall.'**
  String get homeRevenueCatKeysMissingBody;

  /// No description provided for @currentSessionTitle.
  ///
  /// In pl, this message translates to:
  /// **'Aktualna sesja'**
  String get currentSessionTitle;

  /// No description provided for @sessionUserId.
  ///
  /// In pl, this message translates to:
  /// **'ID uĹĽytkownika: {value}'**
  String sessionUserId(Object value);

  /// No description provided for @sessionAccountType.
  ///
  /// In pl, this message translates to:
  /// **'Typ konta: {value}'**
  String sessionAccountType(Object value);

  /// No description provided for @sessionPro.
  ///
  /// In pl, this message translates to:
  /// **'Pro: {value}'**
  String sessionPro(Object value);

  /// No description provided for @sessionEmail.
  ///
  /// In pl, this message translates to:
  /// **'E-mail: {value}'**
  String sessionEmail(Object value);

  /// No description provided for @sessionDisplayNameValue.
  ///
  /// In pl, this message translates to:
  /// **'Nazwa wyĹ›wietlana: {value}'**
  String sessionDisplayNameValue(Object value);

  /// No description provided for @sessionFirstName.
  ///
  /// In pl, this message translates to:
  /// **'ImiÄ™: {value}'**
  String sessionFirstName(Object value);

  /// No description provided for @developerToolsTitle.
  ///
  /// In pl, this message translates to:
  /// **'NarzÄ™dzia deweloperskie'**
  String get developerToolsTitle;

  /// No description provided for @retryButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'SprĂłbuj ponownie'**
  String get retryButtonLabel;

  /// No description provided for @welcomeTitle.
  ///
  /// In pl, this message translates to:
  /// **'Witaj'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In pl, this message translates to:
  /// **'Kontynuuj jako goĹ›Ä‡ albo zaloguj siÄ™ na istniejÄ…ce konto.'**
  String get welcomeBody;

  /// No description provided for @continueAsGuestButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kontynuuj jako goĹ›Ä‡'**
  String get continueAsGuestButtonLabel;

  /// No description provided for @loginButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zaloguj siÄ™'**
  String get loginButtonLabel;

  /// No description provided for @loginScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Logowanie'**
  String get loginScreenTitle;

  /// No description provided for @loginExistingAccountTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zaloguj siÄ™ na istniejÄ…ce konto'**
  String get loginExistingAccountTitle;

  /// No description provided for @loginExistingAccountBody.
  ///
  /// In pl, this message translates to:
  /// **'UĹĽyj adresu e-mail i hasĹ‚a, aby przeĹ‚Ä…czyÄ‡ siÄ™ na istniejÄ…ce konto.'**
  String get loginExistingAccountBody;

  /// No description provided for @emailFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'E-mail'**
  String get emailFieldLabel;

  /// No description provided for @passwordFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'HasĹ‚o'**
  String get passwordFieldLabel;

  /// No description provided for @forgotPasswordButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Nie pamiÄ™tasz hasĹ‚a?'**
  String get forgotPasswordButtonLabel;

  /// No description provided for @forgotPasswordScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Reset hasĹ‚a'**
  String get forgotPasswordScreenTitle;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zresetuj hasĹ‚o'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordBody.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz adres e-mail, a wyĹ›lemy Ci kod resetu hasĹ‚a.'**
  String get forgotPasswordBody;

  /// No description provided for @sendResetCodeButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'WyĹ›lij kod'**
  String get sendResetCodeButtonLabel;

  /// No description provided for @resetPasswordScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Ustaw nowe hasĹ‚o'**
  String get resetPasswordScreenTitle;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz kod resetu'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordBody.
  ///
  /// In pl, this message translates to:
  /// **'WysĹ‚aliĹ›my kod resetu na adres {email}. Wpisz go poniĹĽej i ustaw nowe hasĹ‚o.'**
  String resetPasswordBody(Object email);

  /// No description provided for @resetCodeFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kod resetu'**
  String get resetCodeFieldLabel;

  /// No description provided for @confirmPasswordFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'PotwierdĹş nowe hasĹ‚o'**
  String get confirmPasswordFieldLabel;

  /// No description provided for @resetPasswordButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'ZmieĹ„ hasĹ‚o'**
  String get resetPasswordButtonLabel;

  /// No description provided for @passwordResetSuccessSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'HasĹ‚o zostaĹ‚o zmienione'**
  String get passwordResetSuccessSnackbar;

  /// No description provided for @switchAccountWarningTitle.
  ///
  /// In pl, this message translates to:
  /// **'PrzeĹ‚Ä…czasz konto'**
  String get switchAccountWarningTitle;

  /// No description provided for @switchAccountWarningBody.
  ///
  /// In pl, this message translates to:
  /// **'Logowanie w tym miejscu przeĹ‚Ä…czy CiÄ™ z obecnego konta goĹ›cia na inne konto. Dane goĹ›cia i Pro nie Ĺ‚Ä…czÄ… siÄ™ automatycznie.'**
  String get switchAccountWarningBody;

  /// No description provided for @passwordResetGuestWarningTitle.
  ///
  /// In pl, this message translates to:
  /// **'PrzeĹ‚Ä…czasz konto'**
  String get passwordResetGuestWarningTitle;

  /// No description provided for @passwordResetGuestWarningBody.
  ///
  /// In pl, this message translates to:
  /// **'DokoĹ„czenie resetu hasĹ‚a przeĹ‚Ä…czy CiÄ™ z obecnego konta goĹ›cia na konto powiÄ…zane z tym adresem e-mail. Dane goĹ›cia i Pro nie Ĺ‚Ä…czÄ… siÄ™ automatycznie.'**
  String get passwordResetGuestWarningBody;

  /// No description provided for @registerScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Rejestracja'**
  String get registerScreenTitle;

  /// No description provided for @secureGuestAccountTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zabezpiecz to konto goĹ›cia'**
  String get secureGuestAccountTitle;

  /// No description provided for @secureGuestAccountBody.
  ///
  /// In pl, this message translates to:
  /// **'To zachowa Twoje obecne dane i poĹ‚Ä…czy to konto goĹ›cia z adresem e-mail oraz hasĹ‚em.'**
  String get secureGuestAccountBody;

  /// No description provided for @registerButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zarejestruj siÄ™'**
  String get registerButtonLabel;

  /// No description provided for @registerLoginInsteadHint.
  ///
  /// In pl, this message translates to:
  /// **'MoĹĽesz zamiast tego zalogowaÄ‡ siÄ™ na to konto. Logowanie przeĹ‚Ä…czy CiÄ™ z obecnego konta goĹ›cia â€” dane goĹ›cia i Pro nie Ĺ‚Ä…czÄ… siÄ™ automatycznie.'**
  String get registerLoginInsteadHint;

  /// No description provided for @registerLoginInsteadButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zaloguj siÄ™ na to konto'**
  String get registerLoginInsteadButtonLabel;

  /// No description provided for @profileSavedSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Profil zapisany'**
  String get profileSavedSnackbar;

  /// No description provided for @proEnabledSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Pro aktywowane'**
  String get proEnabledSnackbar;

  /// No description provided for @profileTitle.
  ///
  /// In pl, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileLanguageSectionTitle.
  ///
  /// In pl, this message translates to:
  /// **'JÄ™zyk aplikacji'**
  String get profileLanguageSectionTitle;

  /// No description provided for @profileLanguageSectionDescription.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz, czy aplikacja ma uĹĽywaÄ‡ jÄ™zyka urzÄ…dzenia, polskiego czy angielskiego.'**
  String get profileLanguageSectionDescription;

  /// No description provided for @firstNameFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'ImiÄ™'**
  String get firstNameFieldLabel;

  /// No description provided for @editProfileTitle.
  ///
  /// In pl, this message translates to:
  /// **'Edytuj profil'**
  String get editProfileTitle;

  /// No description provided for @profileEditButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Edytuj profil'**
  String get profileEditButtonLabel;

  /// No description provided for @personalDataSectionTitle.
  ///
  /// In pl, this message translates to:
  /// **'Dane osobowe'**
  String get personalDataSectionTitle;

  /// No description provided for @lastNameFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Nazwisko'**
  String get lastNameFieldLabel;

  /// No description provided for @districtFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Dzielnica'**
  String get districtFieldLabel;

  /// No description provided for @phoneFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Telefon'**
  String get phoneFieldLabel;

  /// No description provided for @childrenFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Dzieci'**
  String get childrenFieldLabel;

  /// No description provided for @childrenFieldHint.
  ///
  /// In pl, this message translates to:
  /// **'Np. Gabrysia 1 rok, AntoĹ› 5 lat'**
  String get childrenFieldHint;

  /// No description provided for @avatarFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Avatar'**
  String get avatarFieldLabel;

  /// No description provided for @avatarFieldHint.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz awatar'**
  String get avatarFieldHint;

  /// No description provided for @saveProfileButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zapisz profil'**
  String get saveProfileButtonLabel;

  /// No description provided for @profileNotProvided.
  ///
  /// In pl, this message translates to:
  /// **'Nie podano'**
  String get profileNotProvided;

  /// No description provided for @profileEmailReadOnlyHint.
  ///
  /// In pl, this message translates to:
  /// **'Adres e-mail pochodzi z konta i nie moĹĽna go tutaj zmieniÄ‡.'**
  String get profileEmailReadOnlyHint;

  /// No description provided for @errorProfileSessionMissing.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono aktywnej sesji. Zaloguj siÄ™ ponownie.'**
  String get errorProfileSessionMissing;

  /// No description provided for @languageOptionSystem.
  ///
  /// In pl, this message translates to:
  /// **'Automatyczny'**
  String get languageOptionSystem;

  /// No description provided for @languageOptionSystemDescription.
  ///
  /// In pl, this message translates to:
  /// **'UĹĽywa jÄ™zyka urzÄ…dzenia. Dla nieobsĹ‚ugiwanych jÄ™zykĂłw aplikacja wraca do English.'**
  String get languageOptionSystemDescription;

  /// No description provided for @languageOptionPolish.
  ///
  /// In pl, this message translates to:
  /// **'Polski'**
  String get languageOptionPolish;

  /// No description provided for @languageOptionEnglish.
  ///
  /// In pl, this message translates to:
  /// **'English'**
  String get languageOptionEnglish;

  /// No description provided for @saveFirstNameButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zapisz imiÄ™'**
  String get saveFirstNameButtonLabel;

  /// No description provided for @accountSecuredSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Konto zabezpieczone'**
  String get accountSecuredSnackbar;

  /// No description provided for @logoutButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Wyloguj siÄ™'**
  String get logoutButtonLabel;

  /// No description provided for @buyProButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kup Pro'**
  String get buyProButtonLabel;

  /// No description provided for @restorePurchasesButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'PrzywrĂłÄ‡ zakupy'**
  String get restorePurchasesButtonLabel;

  /// No description provided for @purchasesRestoredSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Zakupy przywrĂłcone'**
  String get purchasesRestoredSnackbar;

  /// No description provided for @proPlaceholderTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zakupy Pro nie sÄ… jeszcze podĹ‚Ä…czone'**
  String get proPlaceholderTitle;

  /// No description provided for @proPlaceholderBodyProfile.
  ///
  /// In pl, this message translates to:
  /// **'Template ma juĹĽ przygotowany flow upgrade do Pro w UI, ale prawdziwy paywall RevenueCat trzeba jeszcze podĹ‚Ä…czyÄ‡ w etapie konfiguracji RevenueCat.'**
  String get proPlaceholderBodyProfile;

  /// No description provided for @deleteAccountButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'UsuĹ„ konto'**
  String get deleteAccountButtonLabel;

  /// No description provided for @discardChangesTitle.
  ///
  /// In pl, this message translates to:
  /// **'OdrzuciÄ‡ zmiany?'**
  String get discardChangesTitle;

  /// No description provided for @discardChangesBody.
  ///
  /// In pl, this message translates to:
  /// **'Masz niezapisane zmiany. JeĹ›li wyjdziesz teraz, zostanÄ… utracone.'**
  String get discardChangesBody;

  /// No description provided for @stayButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'ZostaĹ„'**
  String get stayButtonLabel;

  /// No description provided for @discardButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'OdrzuÄ‡'**
  String get discardButtonLabel;

  /// No description provided for @closeButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zamknij'**
  String get closeButtonLabel;

  /// No description provided for @protectProBannerTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zabezpiecz dostÄ™p do Pro'**
  String get protectProBannerTitle;

  /// No description provided for @protectProBannerBody.
  ///
  /// In pl, this message translates to:
  /// **'To konto goĹ›cia ma juĹĽ Pro. Zarejestruj to konto, aby nie straciÄ‡ dostÄ™pu w przyszĹ‚oĹ›ci.'**
  String get protectProBannerBody;

  /// No description provided for @developerDiagnosticsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Diagnostyka tylko dla debug'**
  String get developerDiagnosticsTitle;

  /// No description provided for @developerDiagnosticsBody.
  ///
  /// In pl, this message translates to:
  /// **'UĹĽyj tego ekranu, aby sprawdziÄ‡ lokalnÄ… konfiguracjÄ™ aplikacji i status integracji.'**
  String get developerDiagnosticsBody;

  /// No description provided for @revenueCatDisconnectedTitle.
  ///
  /// In pl, this message translates to:
  /// **'RevenueCat nie jest podĹ‚Ä…czony'**
  String get revenueCatDisconnectedTitle;

  /// No description provided for @revenueCatDisconnectedBody.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj klucze RevenueCat do config/api-keys.json, gdy bÄ™dziesz gotowy testowaÄ‡ subskrypcje.'**
  String get revenueCatDisconnectedBody;

  /// No description provided for @revenueCatDebugMissingTestStoreTitle.
  ///
  /// In pl, this message translates to:
  /// **'Brakuje klucza Test Store'**
  String get revenueCatDebugMissingTestStoreTitle;

  /// No description provided for @revenueCatDebugMissingTestStoreBody.
  ///
  /// In pl, this message translates to:
  /// **'Buildy debug uĹĽywajÄ… klucza RevenueCat Test Store. Dodaj REVENUECAT_TEST_STORE_API_KEY do config/api-keys.json i uruchom aplikacjÄ™ ponownie.'**
  String get revenueCatDebugMissingTestStoreBody;

  /// No description provided for @sessionSectionTitle.
  ///
  /// In pl, this message translates to:
  /// **'Sesja'**
  String get sessionSectionTitle;

  /// No description provided for @loggedInLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zalogowany'**
  String get loggedInLabel;

  /// No description provided for @anonymousLabel.
  ///
  /// In pl, this message translates to:
  /// **'Anonimowy'**
  String get anonymousLabel;

  /// No description provided for @limitAccessLabel.
  ///
  /// In pl, this message translates to:
  /// **'DostÄ™p do limitĂłw'**
  String get limitAccessLabel;

  /// No description provided for @proLabel.
  ///
  /// In pl, this message translates to:
  /// **'Pro'**
  String get proLabel;

  /// No description provided for @userIdLabel.
  ///
  /// In pl, this message translates to:
  /// **'ID uĹĽytkownika'**
  String get userIdLabel;

  /// No description provided for @emailLabel.
  ///
  /// In pl, this message translates to:
  /// **'E-mail'**
  String get emailLabel;

  /// No description provided for @displayNameLabel.
  ///
  /// In pl, this message translates to:
  /// **'Nazwa wyĹ›wietlana'**
  String get displayNameLabel;

  /// No description provided for @supabaseSectionTitle.
  ///
  /// In pl, this message translates to:
  /// **'Supabase'**
  String get supabaseSectionTitle;

  /// No description provided for @keysConfiguredLabel.
  ///
  /// In pl, this message translates to:
  /// **'Klucze skonfigurowane'**
  String get keysConfiguredLabel;

  /// No description provided for @supabaseUrlLabel.
  ///
  /// In pl, this message translates to:
  /// **'Supabase URL'**
  String get supabaseUrlLabel;

  /// No description provided for @revenueCatSectionTitle.
  ///
  /// In pl, this message translates to:
  /// **'RevenueCat'**
  String get revenueCatSectionTitle;

  /// No description provided for @supportedPlatformLabel.
  ///
  /// In pl, this message translates to:
  /// **'Wspierana platforma'**
  String get supportedPlatformLabel;

  /// No description provided for @platformKeyConfiguredLabel.
  ///
  /// In pl, this message translates to:
  /// **'Klucz platformy skonfigurowany'**
  String get platformKeyConfiguredLabel;

  /// No description provided for @testStoreKeyConfiguredLabel.
  ///
  /// In pl, this message translates to:
  /// **'Klucz Test Store skonfigurowany'**
  String get testStoreKeyConfiguredLabel;

  /// No description provided for @sdkActiveLabel.
  ///
  /// In pl, this message translates to:
  /// **'SDK aktywne'**
  String get sdkActiveLabel;

  /// No description provided for @activeKeyTypeLabel.
  ///
  /// In pl, this message translates to:
  /// **'Typ aktywnego klucza'**
  String get activeKeyTypeLabel;

  /// No description provided for @activeSdkKeyLabel.
  ///
  /// In pl, this message translates to:
  /// **'Aktywny klucz SDK'**
  String get activeSdkKeyLabel;

  /// No description provided for @activeKeyTypeMissing.
  ///
  /// In pl, this message translates to:
  /// **'Brak'**
  String get activeKeyTypeMissing;

  /// No description provided for @activeKeyTypeTestStore.
  ///
  /// In pl, this message translates to:
  /// **'Test Store'**
  String get activeKeyTypeTestStore;

  /// No description provided for @activeKeyTypeAppStore.
  ///
  /// In pl, this message translates to:
  /// **'App Store'**
  String get activeKeyTypeAppStore;

  /// No description provided for @activeKeyTypeGooglePlay.
  ///
  /// In pl, this message translates to:
  /// **'Google Play'**
  String get activeKeyTypeGooglePlay;

  /// No description provided for @proSourceLabel.
  ///
  /// In pl, this message translates to:
  /// **'ĹąrĂłdĹ‚o Pro'**
  String get proSourceLabel;

  /// No description provided for @proSourceRevenueCat.
  ///
  /// In pl, this message translates to:
  /// **'RevenueCat'**
  String get proSourceRevenueCat;

  /// No description provided for @proSourceDeveloperOverride.
  ///
  /// In pl, this message translates to:
  /// **'Developer override'**
  String get proSourceDeveloperOverride;

  /// No description provided for @missingValueLabel.
  ///
  /// In pl, this message translates to:
  /// **'brak'**
  String get missingValueLabel;

  /// No description provided for @debugForceProTitle.
  ///
  /// In pl, this message translates to:
  /// **'Debug: wymuĹ› status Pro'**
  String get debugForceProTitle;

  /// No description provided for @debugForceProSubtitle.
  ///
  /// In pl, this message translates to:
  /// **'DziaĹ‚a tylko bez aktywnego RevenueCat i tylko w debugowym narzÄ™dziu.'**
  String get debugForceProSubtitle;

  /// No description provided for @storeScreenshotsSectionTitle.
  ///
  /// In pl, this message translates to:
  /// **'Store screenshots'**
  String get storeScreenshotsSectionTitle;

  /// No description provided for @storeScreenshot1ButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Screenshot 1'**
  String get storeScreenshot1ButtonLabel;

  /// No description provided for @storeScreenshot2ButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Screenshot 2'**
  String get storeScreenshot2ButtonLabel;

  /// No description provided for @storeScreenshot3ButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Screenshot 3'**
  String get storeScreenshot3ButtonLabel;

  /// No description provided for @storeScreenshot4ButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Screenshot 4'**
  String get storeScreenshot4ButtonLabel;

  /// No description provided for @storeScreenshot5ButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Screenshot 5'**
  String get storeScreenshot5ButtonLabel;

  /// No description provided for @missingSupabaseAgentPrompt.
  ///
  /// In pl, this message translates to:
  /// **'PoĹ‚Ä…cz `Supabase MCP` z moim projektem Supabase i uzupeĹ‚nij `config/api-keys.json` wartoĹ›ciami `SUPABASE_URL` oraz `SUPABASE_PUBLISHABLE_KEY`.'**
  String get missingSupabaseAgentPrompt;

  /// No description provided for @missingSupabaseTitle.
  ///
  /// In pl, this message translates to:
  /// **'Brakuje kluczy Supabase'**
  String get missingSupabaseTitle;

  /// No description provided for @missingSupabaseBody.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj klucze Supabase do pliku konfiguracyjnego i uruchom aplikacjÄ™ ponownie.'**
  String get missingSupabaseBody;

  /// No description provided for @missingSupabaseFileLabel.
  ///
  /// In pl, this message translates to:
  /// **'UzupeĹ‚nij ten plik'**
  String get missingSupabaseFileLabel;

  /// No description provided for @missingSupabaseFilePath.
  ///
  /// In pl, this message translates to:
  /// **'config/api-keys.json'**
  String get missingSupabaseFilePath;

  /// No description provided for @missingSupabaseStep1Title.
  ///
  /// In pl, this message translates to:
  /// **'Krok 1: zainstaluj `Supabase MCP`'**
  String get missingSupabaseStep1Title;

  /// No description provided for @missingSupabaseStep1Body.
  ///
  /// In pl, this message translates to:
  /// **'Najpierw dodaj `Supabase MCP` do swojego agenta AI.'**
  String get missingSupabaseStep1Body;

  /// No description provided for @missingSupabaseStep2Title.
  ///
  /// In pl, this message translates to:
  /// **'Krok 2: wklej ten prompt agentowi'**
  String get missingSupabaseStep2Title;

  /// No description provided for @copyPromptButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kopiuj prompt'**
  String get copyPromptButtonLabel;

  /// No description provided for @promptCopiedSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Prompt skopiowany'**
  String get promptCopiedSnackbar;

  /// No description provided for @missingSupabaseStep3Title.
  ///
  /// In pl, this message translates to:
  /// **'Krok 3: zamknij i otwĂłrz aplikacjÄ™ ponownie'**
  String get missingSupabaseStep3Title;

  /// No description provided for @missingSupabaseStep3Body.
  ///
  /// In pl, this message translates to:
  /// **'Gdy agent uzupeĹ‚ni plik z kluczami, zamknij aplikacjÄ™ i uruchom jÄ… jeszcze raz.'**
  String get missingSupabaseStep3Body;

  /// No description provided for @sharedUsersAgentPrompt.
  ///
  /// In pl, this message translates to:
  /// **'Uruchom plik komendy `docs/commands/04_supabase/08_supabase-shared-users-setup.md` i doprowadĹş tabelÄ™ `shared_users` do minimalnej zgodnoĹ›ci z tym projektem uĹĽywajÄ…c `Supabase MCP`.'**
  String get sharedUsersAgentPrompt;

  /// No description provided for @sharedUsersSetupTitle.
  ///
  /// In pl, this message translates to:
  /// **'Brakuje tabeli `shared_users` w Supabase'**
  String get sharedUsersSetupTitle;

  /// No description provided for @sharedUsersSetupBody.
  ///
  /// In pl, this message translates to:
  /// **'Aplikacja nie moĹĽe wczytaÄ‡ dodatkowych danych uĹĽytkownikĂłw (takich jak np. imiÄ™), bo tabela `shared_users` nie istnieje albo jej struktura nie zgadza siÄ™ z zaĹ‚oĹĽeniami minimalnymi.'**
  String get sharedUsersSetupBody;

  /// No description provided for @sharedUsersGuideLabel.
  ///
  /// In pl, this message translates to:
  /// **'Skorzystaj z gotowej instrukcji:'**
  String get sharedUsersGuideLabel;

  /// No description provided for @sharedUsersGuideFile.
  ///
  /// In pl, this message translates to:
  /// **'docs/commands/04_supabase/08_supabase-shared-users-setup.md'**
  String get sharedUsersGuideFile;

  /// No description provided for @sharedUsersAiPromptTitle.
  ///
  /// In pl, this message translates to:
  /// **'Wklej ten prompt agentowi AI'**
  String get sharedUsersAiPromptTitle;

  /// No description provided for @sharedUsersAiHelpBody.
  ///
  /// In pl, this message translates to:
  /// **'JeĹĽeli TwĂłj agent AI ma dostÄ™p do Supabase MCP, ustawi wszystko wg. przygotowanej instrukcji za Ciebie autmatycznie.'**
  String get sharedUsersAiHelpBody;

  /// No description provided for @deleteAccountConfirmationTitle.
  ///
  /// In pl, this message translates to:
  /// **'UsuĹ„ konto'**
  String get deleteAccountConfirmationTitle;

  /// No description provided for @deleteAccountPermanentWarning.
  ///
  /// In pl, this message translates to:
  /// **'Twoje konto zostanie trwale usuniÄ™te wraz ze wszystkimi danymi. Tej operacji nie moĹĽna cofnÄ…Ä‡.'**
  String get deleteAccountPermanentWarning;

  /// No description provided for @deleteAccountOtherAppsWarning.
  ///
  /// In pl, this message translates to:
  /// **'Stracisz rĂłwnieĹĽ dostÄ™p do nastÄ™pujÄ…cych aplikacji:'**
  String get deleteAccountOtherAppsWarning;

  /// No description provided for @deleteAccountAppsCheckFailed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udaĹ‚o siÄ™ sprawdziÄ‡, ktĂłre inne aplikacje uĹĽywajÄ… tego konta. UsuniÄ™cie nadal skasuje wspĂłlne konto Supabase i moĹĽe wpĹ‚ynÄ…Ä‡ na inne aplikacje tego developera.'**
  String get deleteAccountAppsCheckFailed;

  /// No description provided for @deleteAccountCheckboxLabel.
  ///
  /// In pl, this message translates to:
  /// **'Rozumiem, ĹĽe dane we wszystkich aplikacjach zostanÄ… usuniÄ™te'**
  String get deleteAccountCheckboxLabel;

  /// No description provided for @deleteAccountCheckboxLabelSimple.
  ///
  /// In pl, this message translates to:
  /// **'Rozumiem, ĹĽe ta operacja jest nieodwracalna'**
  String get deleteAccountCheckboxLabelSimple;

  /// No description provided for @deleteAccountSuccessSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Konto usuniÄ™te'**
  String get deleteAccountSuccessSnackbar;

  /// No description provided for @deleteAccountConfirmButton.
  ///
  /// In pl, this message translates to:
  /// **'UsuĹ„ moje konto'**
  String get deleteAccountConfirmButton;

  /// No description provided for @reviewDebugDialogTitle.
  ///
  /// In pl, this message translates to:
  /// **'Debug: proĹ›ba o ocenÄ™'**
  String get reviewDebugDialogTitle;

  /// No description provided for @reviewDebugDialogBody.
  ///
  /// In pl, this message translates to:
  /// **'Build produkcyjny sprĂłbowaĹ‚by teraz pokazaÄ‡ natywnÄ… proĹ›bÄ™ o ocenÄ™ aplikacji.'**
  String get reviewDebugDialogBody;

  /// No description provided for @reviewDebugDialogOkButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'OK'**
  String get reviewDebugDialogOkButtonLabel;

  /// No description provided for @connectivityLabel.
  ///
  /// In pl, this message translates to:
  /// **'Internet'**
  String get connectivityLabel;

  /// No description provided for @connectivityStatusConnected.
  ///
  /// In pl, this message translates to:
  /// **'poĹ‚Ä…czony'**
  String get connectivityStatusConnected;

  /// No description provided for @connectivityStatusDisconnected.
  ///
  /// In pl, this message translates to:
  /// **'brak poĹ‚Ä…czenia'**
  String get connectivityStatusDisconnected;

  /// No description provided for @connectivityStatusChecking.
  ///
  /// In pl, this message translates to:
  /// **'sprawdzanie...'**
  String get connectivityStatusChecking;

  /// Persistent banner shown at the top of the screen when the device has no internet access.
  ///
  /// In pl, this message translates to:
  /// **'Brak poĹ‚Ä…czenia z internetem'**
  String get connectivityOfflineBanner;

  /// No description provided for @homeCategorySalesPlatform.
  ///
  /// In pl, this message translates to:
  /// **'Platforma SprzedaĹĽowa'**
  String get homeCategorySalesPlatform;

  /// No description provided for @homeCategoryAttractions.
  ///
  /// In pl, this message translates to:
  /// **'Atrakcje'**
  String get homeCategoryAttractions;

  /// No description provided for @homeCategoryEvents.
  ///
  /// In pl, this message translates to:
  /// **'Wydarzenia'**
  String get homeCategoryEvents;

  /// No description provided for @homeCategoryEducation.
  ///
  /// In pl, this message translates to:
  /// **'Edukacja'**
  String get homeCategoryEducation;

  /// No description provided for @homeCategoryStationaryShops.
  ///
  /// In pl, this message translates to:
  /// **'Sklepy Stacjonarne'**
  String get homeCategoryStationaryShops;

  /// No description provided for @homeCategoryChatter.
  ///
  /// In pl, this message translates to:
  /// **'Pogaduchy'**
  String get homeCategoryChatter;

  /// No description provided for @homeCategoryHealthcare.
  ///
  /// In pl, this message translates to:
  /// **'Opieka Zdrowotna'**
  String get homeCategoryHealthcare;

  /// No description provided for @homeCategoryTutoring.
  ///
  /// In pl, this message translates to:
  /// **'Korepetycje'**
  String get homeCategoryTutoring;

  /// No description provided for @homeCategoryExtracurricular.
  ///
  /// In pl, this message translates to:
  /// **'ZajÄ™cia Dodatkowe'**
  String get homeCategoryExtracurricular;

  /// No description provided for @homeCategoryNannies.
  ///
  /// In pl, this message translates to:
  /// **'Nianie'**
  String get homeCategoryNannies;

  /// No description provided for @homeSellDialogTitle.
  ///
  /// In pl, this message translates to:
  /// **'Platforma SprzedaĹĽowa'**
  String get homeSellDialogTitle;

  /// No description provided for @homeSellDialogChooseOption.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz opcjÄ™:'**
  String get homeSellDialogChooseOption;

  /// No description provided for @homeSellOptionSell.
  ///
  /// In pl, this message translates to:
  /// **'Sprzedam'**
  String get homeSellOptionSell;

  /// No description provided for @homeSellOptionSellDescription.
  ///
  /// In pl, this message translates to:
  /// **'Opublikuj ofertÄ™ sprzedaĹĽy'**
  String get homeSellOptionSellDescription;

  /// No description provided for @homeSellOptionGive.
  ///
  /// In pl, this message translates to:
  /// **'Oddam'**
  String get homeSellOptionGive;

  /// No description provided for @homeSellOptionGiveDescription.
  ///
  /// In pl, this message translates to:
  /// **'Oddaj rzecz za darmo'**
  String get homeSellOptionGiveDescription;

  /// No description provided for @homeSellOptionBuy.
  ///
  /// In pl, this message translates to:
  /// **'KupiÄ™'**
  String get homeSellOptionBuy;

  /// No description provided for @homeSellOptionBuyDescription.
  ///
  /// In pl, this message translates to:
  /// **'Szukam rzeczy do kupienia'**
  String get homeSellOptionBuyDescription;

  /// No description provided for @homeSellDialogClose.
  ///
  /// In pl, this message translates to:
  /// **'Zamknij'**
  String get homeSellDialogClose;

  /// No description provided for @myListingsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Twoje ogĹ‚oszenia'**
  String get myListingsTitle;

  /// No description provided for @myListingsEntrySubtitle.
  ///
  /// In pl, this message translates to:
  /// **'Aktywne, zakoĹ„czone i rezerwacje'**
  String get myListingsEntrySubtitle;

  /// No description provided for @myListingsTabActive.
  ///
  /// In pl, this message translates to:
  /// **'Aktywne'**
  String get myListingsTabActive;

  /// No description provided for @myListingsTabFinished.
  ///
  /// In pl, this message translates to:
  /// **'ZakoĹ„czone'**
  String get myListingsTabFinished;

  /// No description provided for @myListingsTabReserved.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacje'**
  String get myListingsTabReserved;

  /// No description provided for @myListingsEmptyActive.
  ///
  /// In pl, this message translates to:
  /// **'Nie masz jeszcze aktywnych ogĹ‚oszeĹ„.'**
  String get myListingsEmptyActive;

  /// No description provided for @myListingsEmptyFinished.
  ///
  /// In pl, this message translates to:
  /// **'Brak zakoĹ„czonych ogĹ‚oszeĹ„.'**
  String get myListingsEmptyFinished;

  /// No description provided for @myListingsEmptyReserved.
  ///
  /// In pl, this message translates to:
  /// **'Brak rezerwacji.'**
  String get myListingsEmptyReserved;

  /// No description provided for @myListingsReservedFor.
  ///
  /// In pl, this message translates to:
  /// **'Zarezerwowane dla: {name}'**
  String myListingsReservedFor(String name);

  /// No description provided for @listingStatusActive.
  ///
  /// In pl, this message translates to:
  /// **'Aktywne'**
  String get listingStatusActive;

  /// No description provided for @listingStatusFinished.
  ///
  /// In pl, this message translates to:
  /// **'ZakoĹ„czone'**
  String get listingStatusFinished;

  /// No description provided for @listingStatusReserved.
  ///
  /// In pl, this message translates to:
  /// **'Zarezerwowane'**
  String get listingStatusReserved;

  /// No description provided for @listingPriceLabel.
  ///
  /// In pl, this message translates to:
  /// **'{price} zĹ‚'**
  String listingPriceLabel(String price);

  /// No description provided for @chatTitle.
  ///
  /// In pl, this message translates to:
  /// **'Czat'**
  String get chatTitle;

  /// No description provided for @chatTabCurrent.
  ///
  /// In pl, this message translates to:
  /// **'Aktualne'**
  String get chatTabCurrent;

  /// No description provided for @chatTabTrash.
  ///
  /// In pl, this message translates to:
  /// **'Kosz'**
  String get chatTabTrash;

  /// No description provided for @chatEmptyCurrent.
  ///
  /// In pl, this message translates to:
  /// **'Brak aktualnych rozmĂłw.'**
  String get chatEmptyCurrent;

  /// No description provided for @chatEmptyTrash.
  ///
  /// In pl, this message translates to:
  /// **'Kosz jest pusty.'**
  String get chatEmptyTrash;

  /// No description provided for @sellNavWatched.
  ///
  /// In pl, this message translates to:
  /// **'Obserwowane'**
  String get sellNavWatched;

  /// No description provided for @sellNavReservations.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacje'**
  String get sellNavReservations;

  /// No description provided for @sellNavAddListing.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj ogĹ‚oszenie'**
  String get sellNavAddListing;

  /// No description provided for @sellNavChat.
  ///
  /// In pl, this message translates to:
  /// **'Czat'**
  String get sellNavChat;

  /// No description provided for @sellNavProfile.
  ///
  /// In pl, this message translates to:
  /// **'Profil'**
  String get sellNavProfile;

  /// No description provided for @reservationsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacje'**
  String get reservationsTitle;

  /// No description provided for @reservationsEmpty.
  ///
  /// In pl, this message translates to:
  /// **'Brak aktywnych rezerwacji.'**
  String get reservationsEmpty;

  /// No description provided for @watchedTitle.
  ///
  /// In pl, this message translates to:
  /// **'Obserwowane'**
  String get watchedTitle;

  /// No description provided for @watchedEmpty.
  ///
  /// In pl, this message translates to:
  /// **'Brak obserwowanych przedmiotĂłw.'**
  String get watchedEmpty;

  /// No description provided for @sellScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Platforma SprzedaĹĽowa'**
  String get sellScreenTitle;

  /// No description provided for @sellSearchHint.
  ///
  /// In pl, this message translates to:
  /// **'Szukaj po tytule lub dzielnicy...'**
  String get sellSearchHint;

  /// No description provided for @sellSearchByPhotoTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Szukaj po zdjÄ™ciu'**
  String get sellSearchByPhotoTooltip;

  /// No description provided for @sellPhotoSourceTitle.
  ///
  /// In pl, this message translates to:
  /// **'Szukaj po zdjÄ™ciu'**
  String get sellPhotoSourceTitle;

  /// No description provided for @sellPhotoTakePhoto.
  ///
  /// In pl, this message translates to:
  /// **'ZrĂłb zdjÄ™cie'**
  String get sellPhotoTakePhoto;

  /// No description provided for @sellPhotoChooseGallery.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz z galerii'**
  String get sellPhotoChooseGallery;

  /// No description provided for @sellPhotoSearchActive.
  ///
  /// In pl, this message translates to:
  /// **'Szukanie po zdjÄ™ciu'**
  String get sellPhotoSearchActive;

  /// No description provided for @sellPhotoSearchError.
  ///
  /// In pl, this message translates to:
  /// **'Nie udaĹ‚o siÄ™ wczytaÄ‡ zdjÄ™cia. SprĂłbuj ponownie.'**
  String get sellPhotoSearchError;

  /// No description provided for @sellClearSearchTooltip.
  ///
  /// In pl, this message translates to:
  /// **'WyczyĹ›Ä‡'**
  String get sellClearSearchTooltip;

  /// No description provided for @sellFilterTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Filtry'**
  String get sellFilterTooltip;

  /// No description provided for @sellViewGalleryTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Galeria'**
  String get sellViewGalleryTooltip;

  /// No description provided for @sellViewListTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Lista'**
  String get sellViewListTooltip;

  /// No description provided for @sellViewMosaicTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Mozaika'**
  String get sellViewMosaicTooltip;

  /// No description provided for @sellNearbyTitle.
  ///
  /// In pl, this message translates to:
  /// **'OgĹ‚oszenia z okolicy'**
  String get sellNearbyTitle;

  /// No description provided for @sellResultsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Wyniki wyszukiwania'**
  String get sellResultsTitle;

  /// No description provided for @sellResultsCount.
  ///
  /// In pl, this message translates to:
  /// **'Znaleziono: {count}'**
  String sellResultsCount(int count);

  /// No description provided for @sellNoResultsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Brak wynikĂłw'**
  String get sellNoResultsTitle;

  /// No description provided for @sellNoResultsBody.
  ///
  /// In pl, this message translates to:
  /// **'SprĂłbuj zmieniÄ‡ frazÄ™ lub filtry.'**
  String get sellNoResultsBody;

  /// No description provided for @sellClearFiltersButton.
  ///
  /// In pl, this message translates to:
  /// **'WyczyĹ›Ä‡ filtry'**
  String get sellClearFiltersButton;

  /// No description provided for @sellNewBadge.
  ///
  /// In pl, this message translates to:
  /// **'Nowe'**
  String get sellNewBadge;

  /// No description provided for @sellReserveTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Zarezerwuj na 8 h'**
  String get sellReserveTooltip;

  /// No description provided for @sellCancelReservationTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Anuluj rezerwacjÄ™'**
  String get sellCancelReservationTooltip;

  /// No description provided for @sellWatchTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj do obserwowanych'**
  String get sellWatchTooltip;

  /// No description provided for @sellUnwatchTooltip.
  ///
  /// In pl, this message translates to:
  /// **'UsuĹ„ z obserwowanych'**
  String get sellUnwatchTooltip;

  /// No description provided for @sellDistanceLabel.
  ///
  /// In pl, this message translates to:
  /// **'{distance} km'**
  String sellDistanceLabel(String distance);

  /// No description provided for @filtersTitle.
  ///
  /// In pl, this message translates to:
  /// **'Filtry'**
  String get filtersTitle;

  /// No description provided for @filtersApplyButton.
  ///
  /// In pl, this message translates to:
  /// **'Zastosuj'**
  String get filtersApplyButton;

  /// No description provided for @filtersResetButton.
  ///
  /// In pl, this message translates to:
  /// **'WyczyĹ›Ä‡'**
  String get filtersResetButton;

  /// No description provided for @filtersGenderTitle.
  ///
  /// In pl, this message translates to:
  /// **'PĹ‚eÄ‡'**
  String get filtersGenderTitle;

  /// No description provided for @filtersColorTitle.
  ///
  /// In pl, this message translates to:
  /// **'Kolor'**
  String get filtersColorTitle;

  /// No description provided for @filtersSizeTitle.
  ///
  /// In pl, this message translates to:
  /// **'Rozmiar'**
  String get filtersSizeTitle;

  /// No description provided for @filtersCategoryTitle.
  ///
  /// In pl, this message translates to:
  /// **'Kategoria'**
  String get filtersCategoryTitle;

  /// No description provided for @filtersDistrictTitle.
  ///
  /// In pl, this message translates to:
  /// **'Dzielnica'**
  String get filtersDistrictTitle;

  /// No description provided for @filtersPriceTitle.
  ///
  /// In pl, this message translates to:
  /// **'Cena'**
  String get filtersPriceTitle;

  /// No description provided for @filtersPriceFromLabel.
  ///
  /// In pl, this message translates to:
  /// **'Od'**
  String get filtersPriceFromLabel;

  /// No description provided for @filtersPriceToLabel.
  ///
  /// In pl, this message translates to:
  /// **'Do'**
  String get filtersPriceToLabel;

  /// No description provided for @filtersPriceSuffix.
  ///
  /// In pl, this message translates to:
  /// **'zĹ‚'**
  String get filtersPriceSuffix;

  /// No description provided for @filtersOnlyNewLabel.
  ///
  /// In pl, this message translates to:
  /// **'Tylko nowe'**
  String get filtersOnlyNewLabel;

  /// No description provided for @filtersActiveCount.
  ///
  /// In pl, this message translates to:
  /// **'Aktywne filtry: {count}'**
  String filtersActiveCount(int count);

  /// No description provided for @sortTitle.
  ///
  /// In pl, this message translates to:
  /// **'Sortowanie'**
  String get sortTitle;

  /// No description provided for @sortNewest.
  ///
  /// In pl, this message translates to:
  /// **'Od najnowszych'**
  String get sortNewest;

  /// No description provided for @sortCheapest.
  ///
  /// In pl, this message translates to:
  /// **'Od najtaĹ„szych'**
  String get sortCheapest;

  /// No description provided for @sortMostExpensive.
  ///
  /// In pl, this message translates to:
  /// **'Od najdroĹĽszych'**
  String get sortMostExpensive;

  /// No description provided for @sortNearest.
  ///
  /// In pl, this message translates to:
  /// **'NajbliĹĽej mnie'**
  String get sortNearest;

  /// No description provided for @genderGirl.
  ///
  /// In pl, this message translates to:
  /// **'Dla dziewczynki'**
  String get genderGirl;

  /// No description provided for @genderBoy.
  ///
  /// In pl, this message translates to:
  /// **'Dla chĹ‚opca'**
  String get genderBoy;

  /// No description provided for @genderUnisex.
  ///
  /// In pl, this message translates to:
  /// **'Uniwersalne'**
  String get genderUnisex;

  /// No description provided for @colorPink.
  ///
  /// In pl, this message translates to:
  /// **'RĂłĹĽowy'**
  String get colorPink;

  /// No description provided for @colorBlue.
  ///
  /// In pl, this message translates to:
  /// **'Niebieski'**
  String get colorBlue;

  /// No description provided for @colorGreen.
  ///
  /// In pl, this message translates to:
  /// **'Zielony'**
  String get colorGreen;

  /// No description provided for @colorRed.
  ///
  /// In pl, this message translates to:
  /// **'Czerwony'**
  String get colorRed;

  /// No description provided for @colorYellow.
  ///
  /// In pl, this message translates to:
  /// **'Ĺ»ĂłĹ‚ty'**
  String get colorYellow;

  /// No description provided for @colorGrey.
  ///
  /// In pl, this message translates to:
  /// **'Szary'**
  String get colorGrey;

  /// No description provided for @colorBlack.
  ///
  /// In pl, this message translates to:
  /// **'Czarny'**
  String get colorBlack;

  /// No description provided for @colorWhite.
  ///
  /// In pl, this message translates to:
  /// **'BiaĹ‚y'**
  String get colorWhite;

  /// No description provided for @colorOrange.
  ///
  /// In pl, this message translates to:
  /// **'PomaraĹ„czowy'**
  String get colorOrange;

  /// No description provided for @colorNavy.
  ///
  /// In pl, this message translates to:
  /// **'Granatowy'**
  String get colorNavy;

  /// No description provided for @colorPurple.
  ///
  /// In pl, this message translates to:
  /// **'Fioletowy'**
  String get colorPurple;

  /// No description provided for @colorBrown.
  ///
  /// In pl, this message translates to:
  /// **'BrÄ…zowy'**
  String get colorBrown;

  /// No description provided for @colorBeige.
  ///
  /// In pl, this message translates to:
  /// **'BeĹĽowy'**
  String get colorBeige;

  /// No description provided for @colorMulticolor.
  ///
  /// In pl, this message translates to:
  /// **'Wielokolorowy'**
  String get colorMulticolor;

  /// No description provided for @categoryStrollers.
  ///
  /// In pl, this message translates to:
  /// **'WĂłzki'**
  String get categoryStrollers;

  /// No description provided for @categoryCarSeats.
  ///
  /// In pl, this message translates to:
  /// **'Foteliki'**
  String get categoryCarSeats;

  /// No description provided for @categoryToys.
  ///
  /// In pl, this message translates to:
  /// **'Zabawki'**
  String get categoryToys;

  /// No description provided for @categoryClothes.
  ///
  /// In pl, this message translates to:
  /// **'Ubranka'**
  String get categoryClothes;

  /// No description provided for @categoryFurniture.
  ///
  /// In pl, this message translates to:
  /// **'Meble'**
  String get categoryFurniture;

  /// No description provided for @categoryBooks.
  ///
  /// In pl, this message translates to:
  /// **'KsiÄ…ĹĽki'**
  String get categoryBooks;

  /// No description provided for @categoryOther.
  ///
  /// In pl, this message translates to:
  /// **'Inne'**
  String get categoryOther;

  /// No description provided for @cancelButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Anuluj'**
  String get cancelButtonLabel;

  /// No description provided for @listingFormAddTitle.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj ogĹ‚oszenie'**
  String get listingFormAddTitle;

  /// No description provided for @listingFormEditTitle.
  ///
  /// In pl, this message translates to:
  /// **'Edytuj ogĹ‚oszenie'**
  String get listingFormEditTitle;

  /// No description provided for @listingFormPhotosLabel.
  ///
  /// In pl, this message translates to:
  /// **'ZdjÄ™cia'**
  String get listingFormPhotosLabel;

  /// No description provided for @listingFormPhotosHint.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj do 5 zdjÄ™Ä‡. Pierwsze bÄ™dzie zdjÄ™ciem gĹ‚Ăłwnym.'**
  String get listingFormPhotosHint;

  /// No description provided for @listingFormAddPhoto.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj'**
  String get listingFormAddPhoto;

  /// No description provided for @listingFormPhotoSourceTitle.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj zdjÄ™cie'**
  String get listingFormPhotoSourceTitle;

  /// No description provided for @listingFormTitleLabel.
  ///
  /// In pl, this message translates to:
  /// **'TytuĹ‚ ogĹ‚oszenia'**
  String get listingFormTitleLabel;

  /// No description provided for @listingFormTitleHint.
  ///
  /// In pl, this message translates to:
  /// **'np. WĂłzek dzieciÄ™cy 3w1'**
  String get listingFormTitleHint;

  /// No description provided for @listingFormCategoryLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kategoria'**
  String get listingFormCategoryLabel;

  /// No description provided for @listingFormDescriptionLabel.
  ///
  /// In pl, this message translates to:
  /// **'Opis'**
  String get listingFormDescriptionLabel;

  /// No description provided for @listingFormDescriptionHint.
  ///
  /// In pl, this message translates to:
  /// **'Opisz przedmiot, jego stan i sposĂłb odbioru...'**
  String get listingFormDescriptionHint;

  /// No description provided for @listingFormGenerateDescription.
  ///
  /// In pl, this message translates to:
  /// **'Wygeneruj opis AI'**
  String get listingFormGenerateDescription;

  /// No description provided for @listingFormGeneratingDescription.
  ///
  /// In pl, this message translates to:
  /// **'Generowanie opisu...'**
  String get listingFormGeneratingDescription;

  /// No description provided for @listingFormAiHint.
  ///
  /// In pl, this message translates to:
  /// **'Opis powstanie na podstawie tytuĹ‚u, zdjÄ™Ä‡ i informacji o przedmiocie. MoĹĽesz go pĂłĹşniej edytowaÄ‡.'**
  String get listingFormAiHint;

  /// No description provided for @listingFormDistrictLabel.
  ///
  /// In pl, this message translates to:
  /// **'Dzielnica'**
  String get listingFormDistrictLabel;

  /// No description provided for @listingFormPhoneLabel.
  ///
  /// In pl, this message translates to:
  /// **'Telefon'**
  String get listingFormPhoneLabel;

  /// No description provided for @listingFormPhoneHint.
  ///
  /// In pl, this message translates to:
  /// **'np. 512 345 678'**
  String get listingFormPhoneHint;

  /// No description provided for @listingFormPriceLabel.
  ///
  /// In pl, this message translates to:
  /// **'Cena (zĹ‚)'**
  String get listingFormPriceLabel;

  /// No description provided for @listingFormConditionLabel.
  ///
  /// In pl, this message translates to:
  /// **'Stan'**
  String get listingFormConditionLabel;

  /// No description provided for @listingFormBrandLabel.
  ///
  /// In pl, this message translates to:
  /// **'Marka'**
  String get listingFormBrandLabel;

  /// No description provided for @listingFormSave.
  ///
  /// In pl, this message translates to:
  /// **'Zapisz ogĹ‚oszenie'**
  String get listingFormSave;

  /// No description provided for @listingFormCreated.
  ///
  /// In pl, this message translates to:
  /// **'OgĹ‚oszenie zostaĹ‚o dodane.'**
  String get listingFormCreated;

  /// No description provided for @listingFormUpdated.
  ///
  /// In pl, this message translates to:
  /// **'OgĹ‚oszenie zostaĹ‚o zaktualizowane.'**
  String get listingFormUpdated;

  /// No description provided for @listingFormErrorTitleRequired.
  ///
  /// In pl, this message translates to:
  /// **'Podaj tytuĹ‚ ogĹ‚oszenia.'**
  String get listingFormErrorTitleRequired;

  /// No description provided for @listingFormErrorCategoryRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz kategoriÄ™.'**
  String get listingFormErrorCategoryRequired;

  /// No description provided for @listingFormErrorConditionRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz stan przedmiotu.'**
  String get listingFormErrorConditionRequired;

  /// No description provided for @listingFormErrorBrandRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz markÄ™.'**
  String get listingFormErrorBrandRequired;

  /// No description provided for @listingFormErrorDistrictRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz dzielnicÄ™.'**
  String get listingFormErrorDistrictRequired;

  /// No description provided for @listingFormErrorPhoneRequired.
  ///
  /// In pl, this message translates to:
  /// **'Podaj numer telefonu.'**
  String get listingFormErrorPhoneRequired;

  /// No description provided for @listingFormErrorPriceRequired.
  ///
  /// In pl, this message translates to:
  /// **'Podaj cenÄ™.'**
  String get listingFormErrorPriceRequired;

  /// No description provided for @listingFormErrorPriceInvalid.
  ///
  /// In pl, this message translates to:
  /// **'Cena musi byÄ‡ liczbÄ….'**
  String get listingFormErrorPriceInvalid;

  /// No description provided for @listingFormPhotosLimit.
  ///
  /// In pl, this message translates to:
  /// **'MoĹĽesz dodaÄ‡ maksymalnie 5 zdjÄ™Ä‡.'**
  String get listingFormPhotosLimit;

  /// No description provided for @listingBrandOther.
  ///
  /// In pl, this message translates to:
  /// **'Inna marka'**
  String get listingBrandOther;

  /// No description provided for @conditionNew.
  ///
  /// In pl, this message translates to:
  /// **'Nowy'**
  String get conditionNew;

  /// No description provided for @conditionLikeNew.
  ///
  /// In pl, this message translates to:
  /// **'Jak nowy'**
  String get conditionLikeNew;

  /// No description provided for @conditionVeryGood.
  ///
  /// In pl, this message translates to:
  /// **'Bardzo dobry'**
  String get conditionVeryGood;

  /// No description provided for @conditionGood.
  ///
  /// In pl, this message translates to:
  /// **'Dobry'**
  String get conditionGood;

  /// No description provided for @conditionUsed.
  ///
  /// In pl, this message translates to:
  /// **'UĹĽywany'**
  String get conditionUsed;

  /// No description provided for @conditionForRepair.
  ///
  /// In pl, this message translates to:
  /// **'Do naprawy'**
  String get conditionForRepair;

  /// No description provided for @myListingsActionsTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Opcje ogĹ‚oszenia'**
  String get myListingsActionsTooltip;

  /// No description provided for @myListingsEdit.
  ///
  /// In pl, this message translates to:
  /// **'Edytuj'**
  String get myListingsEdit;

  /// No description provided for @myListingsEnd.
  ///
  /// In pl, this message translates to:
  /// **'ZakoĹ„cz ogĹ‚oszenie'**
  String get myListingsEnd;

  /// No description provided for @myListingsRefresh.
  ///
  /// In pl, this message translates to:
  /// **'OdĹ›wieĹĽ ogĹ‚oszenie'**
  String get myListingsRefresh;

  /// No description provided for @myListingsShare.
  ///
  /// In pl, this message translates to:
  /// **'UdostÄ™pnij'**
  String get myListingsShare;

  /// No description provided for @myListingsStats.
  ///
  /// In pl, this message translates to:
  /// **'Statystyki'**
  String get myListingsStats;

  /// No description provided for @myListingsEndConfirmTitle.
  ///
  /// In pl, this message translates to:
  /// **'ZakoĹ„czyÄ‡ ogĹ‚oszenie?'**
  String get myListingsEndConfirmTitle;

  /// No description provided for @myListingsEndConfirmBody.
  ///
  /// In pl, this message translates to:
  /// **'OgĹ‚oszenie zniknie z wynikĂłw wyszukiwania. Tej operacji nie moĹĽna cofnÄ…Ä‡.'**
  String get myListingsEndConfirmBody;

  /// No description provided for @myListingsEnded.
  ///
  /// In pl, this message translates to:
  /// **'OgĹ‚oszenie zostaĹ‚o zakoĹ„czone.'**
  String get myListingsEnded;

  /// No description provided for @myListingsRefreshed.
  ///
  /// In pl, this message translates to:
  /// **'OgĹ‚oszenie zostaĹ‚o odĹ›wieĹĽone.'**
  String get myListingsRefreshed;

  /// No description provided for @myListingsRefreshHint.
  ///
  /// In pl, this message translates to:
  /// **'OdĹ›wieĹĽenie jest dostÄ™pne po 14 dniach od publikacji.'**
  String get myListingsRefreshHint;

  /// No description provided for @myListingsStatsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Statystyki ogĹ‚oszenia'**
  String get myListingsStatsTitle;

  /// No description provided for @myListingsStatsViews.
  ///
  /// In pl, this message translates to:
  /// **'WyĹ›wietlenia'**
  String get myListingsStatsViews;

  /// No description provided for @myListingsStatsWatched.
  ///
  /// In pl, this message translates to:
  /// **'ObserwujÄ…cy'**
  String get myListingsStatsWatched;

  /// No description provided for @myListingsStatsReserved.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacja'**
  String get myListingsStatsReserved;

  /// No description provided for @myListingsStatsReservedYes.
  ///
  /// In pl, this message translates to:
  /// **'Tak'**
  String get myListingsStatsReservedYes;

  /// No description provided for @myListingsStatsReservedNo.
  ///
  /// In pl, this message translates to:
  /// **'Nie'**
  String get myListingsStatsReservedNo;

  /// No description provided for @myListingsShareText.
  ///
  /// In pl, this message translates to:
  /// **'{title} â€” {price} zĹ‚, {district}. Zobacz w DzieciÄ™cy Lublin!'**
  String myListingsShareText(String title, String price, String district);

  /// No description provided for @myListingsShareError.
  ///
  /// In pl, this message translates to:
  /// **'Nie udaĹ‚o siÄ™ udostÄ™pniÄ‡ ogĹ‚oszenia. SprĂłbuj ponownie.'**
  String get myListingsShareError;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'pl'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'pl':
      return AppLocalizationsPl();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
