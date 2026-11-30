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

  /// No description provided for @appName.
  ///
  /// In pl, this message translates to:
  /// **'Dziecięcy Lublin'**
  String get appName;

  /// Technical placeholder used to bootstrap Flutter localization before migrating existing UI strings.
  ///
  /// In pl, this message translates to:
  /// **'Lokalizacja aplikacji jest skonfigurowana.'**
  String get localizationBootstrap;

  /// No description provided for @errorInvalidCredentials.
  ///
  /// In pl, this message translates to:
  /// **'Nieprawidłowy email lub hasło.'**
  String get errorInvalidCredentials;

  /// No description provided for @errorAnonymousAuthDisabled.
  ///
  /// In pl, this message translates to:
  /// **'Logowanie jako gość jest obecnie wyłączone.'**
  String get errorAnonymousAuthDisabled;

  /// No description provided for @errorEmailAlreadyRegistered.
  ///
  /// In pl, this message translates to:
  /// **'Ten adres e-mail jest już zarejestrowany.'**
  String get errorEmailAlreadyRegistered;

  /// No description provided for @errorEmail.
  ///
  /// In pl, this message translates to:
  /// **'Sprawdź adres email i spróbuj ponownie.'**
  String get errorEmail;

  /// No description provided for @errorPassword.
  ///
  /// In pl, this message translates to:
  /// **'Sprawdź hasło i spróbuj ponownie.'**
  String get errorPassword;

  /// No description provided for @errorPasswordResetCodeRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz kod resetu z wiadomości email.'**
  String get errorPasswordResetCodeRequired;

  /// No description provided for @errorPasswordResetCodeInvalid.
  ///
  /// In pl, this message translates to:
  /// **'Kod resetu jest nieprawidłowy. Sprawdź go i spróbuj ponownie.'**
  String get errorPasswordResetCodeInvalid;

  /// No description provided for @errorPasswordResetCodeExpired.
  ///
  /// In pl, this message translates to:
  /// **'Kod resetu wygasł. Poproś o nowy i spróbuj ponownie.'**
  String get errorPasswordResetCodeExpired;

  /// No description provided for @errorPasswordTooShort.
  ///
  /// In pl, this message translates to:
  /// **'Użyj hasła o długości co najmniej 6 znaków.'**
  String get errorPasswordTooShort;

  /// No description provided for @errorPasswordsDoNotMatch.
  ///
  /// In pl, this message translates to:
  /// **'Hasła nie są takie same.'**
  String get errorPasswordsDoNotMatch;

  /// No description provided for @errorNetwork.
  ///
  /// In pl, this message translates to:
  /// **'Problem z połączeniem. Spróbuj ponownie.'**
  String get errorNetwork;

  /// No description provided for @errorDeleteAccountSetupRequired.
  ///
  /// In pl, this message translates to:
  /// **'Delete account wymaga jeszcze dokończenia setupu w Supabase.'**
  String get errorDeleteAccountSetupRequired;

  /// No description provided for @errorDeleteAccountFailed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się usunąć konta. Spróbuj ponownie.'**
  String get errorDeleteAccountFailed;

  /// No description provided for @errorSharedUsersSetupRequired.
  ///
  /// In pl, this message translates to:
  /// **'Brakuje tabeli shared_users albo jej schema nie zgadza się z template.'**
  String get errorSharedUsersSetupRequired;

  /// No description provided for @errorDeleteAccountNotImplemented.
  ///
  /// In pl, this message translates to:
  /// **'Usuwanie konta nie jest jeszcze gotowe.'**
  String get errorDeleteAccountNotImplemented;

  /// No description provided for @errorUnknown.
  ///
  /// In pl, this message translates to:
  /// **'Wystąpił nieoczekiwany błąd.'**
  String get errorUnknown;

  /// Fallback error message for unknown error keys.
  ///
  /// In pl, this message translates to:
  /// **'Wystąpił błąd: {errorKey}'**
  String errorWithKey(Object errorKey);

  /// No description provided for @guestDisplayName.
  ///
  /// In pl, this message translates to:
  /// **'Gość'**
  String get guestDisplayName;

  /// No description provided for @registeredUserDisplayName.
  ///
  /// In pl, this message translates to:
  /// **'Użytkownik'**
  String get registeredUserDisplayName;

  /// No description provided for @loadingLabel.
  ///
  /// In pl, this message translates to:
  /// **'Ładowanie...'**
  String get loadingLabel;

  /// No description provided for @sessionErrorTitle.
  ///
  /// In pl, this message translates to:
  /// **'Błąd sesji'**
  String get sessionErrorTitle;

  /// No description provided for @accountTypeGuest.
  ///
  /// In pl, this message translates to:
  /// **'gość'**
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
  /// **'gość'**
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
  /// **'Tutaj będziesz pracować w kroku home.'**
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

  /// No description provided for @currentSessionTitle.
  ///
  /// In pl, this message translates to:
  /// **'Aktualna sesja'**
  String get currentSessionTitle;

  /// No description provided for @sessionUserId.
  ///
  /// In pl, this message translates to:
  /// **'ID użytkownika: {value}'**
  String sessionUserId(Object value);

  /// No description provided for @sessionAccountType.
  ///
  /// In pl, this message translates to:
  /// **'Typ konta: {value}'**
  String sessionAccountType(Object value);

  /// No description provided for @sessionEmail.
  ///
  /// In pl, this message translates to:
  /// **'E-mail: {value}'**
  String sessionEmail(Object value);

  /// No description provided for @sessionDisplayNameValue.
  ///
  /// In pl, this message translates to:
  /// **'Nazwa wyświetlana: {value}'**
  String sessionDisplayNameValue(Object value);

  /// No description provided for @sessionFirstName.
  ///
  /// In pl, this message translates to:
  /// **'Imię: {value}'**
  String sessionFirstName(Object value);

  /// No description provided for @developerToolsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Narzędzia deweloperskie'**
  String get developerToolsTitle;

  /// No description provided for @retryButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Spróbuj ponownie'**
  String get retryButtonLabel;

  /// No description provided for @welcomeTitle.
  ///
  /// In pl, this message translates to:
  /// **'Witaj'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In pl, this message translates to:
  /// **'Kontynuuj jako gość albo zaloguj się na istniejące konto.'**
  String get welcomeBody;

  /// No description provided for @continueAsGuestButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kontynuuj jako gość'**
  String get continueAsGuestButtonLabel;

  /// No description provided for @guestActionRequiresAccount.
  ///
  /// In pl, this message translates to:
  /// **'Utwórz konto, aby kupować, rezerwować i wysyłać wiadomości.'**
  String get guestActionRequiresAccount;

  /// No description provided for @loginButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zaloguj się'**
  String get loginButtonLabel;

  /// No description provided for @loginScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Logowanie'**
  String get loginScreenTitle;

  /// No description provided for @loginExistingAccountTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zaloguj się na istniejące konto'**
  String get loginExistingAccountTitle;

  /// No description provided for @loginExistingAccountBody.
  ///
  /// In pl, this message translates to:
  /// **'Użyj adresu e-mail i hasła, aby przełączyć się na istniejące konto.'**
  String get loginExistingAccountBody;

  /// No description provided for @emailFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'E-mail'**
  String get emailFieldLabel;

  /// No description provided for @passwordFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Hasło'**
  String get passwordFieldLabel;

  /// No description provided for @forgotPasswordButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Nie pamiętasz hasła?'**
  String get forgotPasswordButtonLabel;

  /// No description provided for @forgotPasswordScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Reset hasła'**
  String get forgotPasswordScreenTitle;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zresetuj hasło'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordBody.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz adres e-mail, a wyślemy Ci kod resetu hasła.'**
  String get forgotPasswordBody;

  /// No description provided for @sendResetCodeButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Wyślij kod'**
  String get sendResetCodeButtonLabel;

  /// No description provided for @resetPasswordScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Ustaw nowe hasło'**
  String get resetPasswordScreenTitle;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz kod resetu'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordBody.
  ///
  /// In pl, this message translates to:
  /// **'Wysłaliśmy kod resetu na adres {email}. Wpisz go poniżej i ustaw nowe hasło.'**
  String resetPasswordBody(Object email);

  /// No description provided for @resetCodeFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kod resetu'**
  String get resetCodeFieldLabel;

  /// No description provided for @confirmPasswordFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Potwierdź nowe hasło'**
  String get confirmPasswordFieldLabel;

  /// No description provided for @resetPasswordButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zmień hasło'**
  String get resetPasswordButtonLabel;

  /// No description provided for @passwordResetSuccessSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Hasło zostało zmienione'**
  String get passwordResetSuccessSnackbar;

  /// No description provided for @switchAccountWarningTitle.
  ///
  /// In pl, this message translates to:
  /// **'Przełączasz konto'**
  String get switchAccountWarningTitle;

  /// No description provided for @switchAccountWarningBody.
  ///
  /// In pl, this message translates to:
  /// **'Logowanie w tym miejscu przełączy Cię z obecnego konta gościa na inne konto. Dane gościa nie są łączone automatycznie.'**
  String get switchAccountWarningBody;

  /// No description provided for @passwordResetGuestWarningTitle.
  ///
  /// In pl, this message translates to:
  /// **'Przełączasz konto'**
  String get passwordResetGuestWarningTitle;

  /// No description provided for @passwordResetGuestWarningBody.
  ///
  /// In pl, this message translates to:
  /// **'Dokończenie resetu hasła przełączy Cię z obecnego konta gościa na konto powiązane z tym adresem e-mail. Dane gościa nie są łączone automatycznie.'**
  String get passwordResetGuestWarningBody;

  /// No description provided for @registerScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Rejestracja'**
  String get registerScreenTitle;

  /// No description provided for @secureGuestAccountTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zabezpiecz to konto gościa'**
  String get secureGuestAccountTitle;

  /// No description provided for @secureGuestAccountBody.
  ///
  /// In pl, this message translates to:
  /// **'To zachowa Twoje obecne dane i połączy to konto gościa z adresem e-mail oraz hasłem.'**
  String get secureGuestAccountBody;

  /// No description provided for @createAccountTitle.
  ///
  /// In pl, this message translates to:
  /// **'Utwórz konto'**
  String get createAccountTitle;

  /// No description provided for @createAccountBody.
  ///
  /// In pl, this message translates to:
  /// **'Zarejestruj się, aby Twoje ogłoszenia i wiadomości były dostępne na każdym urządzeniu.'**
  String get createAccountBody;

  /// No description provided for @registerButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zarejestruj się'**
  String get registerButtonLabel;

  /// No description provided for @registerLoginInsteadHint.
  ///
  /// In pl, this message translates to:
  /// **'Możesz zamiast tego zalogować się na to konto. Logowanie przełączy Cię z obecnego konta gościa — dane gościa nie są łączone automatycznie.'**
  String get registerLoginInsteadHint;

  /// No description provided for @registerLoginInsteadButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zaloguj się na to konto'**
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

  /// No description provided for @createAccountButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Utwórz konto'**
  String get createAccountButtonLabel;

  /// No description provided for @loginNoAccountHint.
  ///
  /// In pl, this message translates to:
  /// **'Nie masz jeszcze konta?'**
  String get loginNoAccountHint;

  /// No description provided for @profileTitle.
  ///
  /// In pl, this message translates to:
  /// **'Profil'**
  String get profileTitle;

  /// No description provided for @profileLanguageSectionTitle.
  ///
  /// In pl, this message translates to:
  /// **'Język aplikacji'**
  String get profileLanguageSectionTitle;

  /// No description provided for @profileLanguageSectionDescription.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz, czy aplikacja ma używać języka urządzenia, polskiego czy angielskiego.'**
  String get profileLanguageSectionDescription;

  /// No description provided for @firstNameFieldLabel.
  ///
  /// In pl, this message translates to:
  /// **'Imię'**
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
  /// **'Np. Gabrysia 1 rok, Antoś 5 lat'**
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

  /// No description provided for @profileGenderLabel.
  ///
  /// In pl, this message translates to:
  /// **'Płeć'**
  String get profileGenderLabel;

  /// No description provided for @profileGenderFemale.
  ///
  /// In pl, this message translates to:
  /// **'Kobieta'**
  String get profileGenderFemale;

  /// No description provided for @profileGenderMale.
  ///
  /// In pl, this message translates to:
  /// **'Mężczyzna'**
  String get profileGenderMale;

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
  /// **'Adres e-mail pochodzi z konta i nie można go tutaj zmienić.'**
  String get profileEmailReadOnlyHint;

  /// No description provided for @errorProfileSessionMissing.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.'**
  String get errorProfileSessionMissing;

  /// No description provided for @errorListingContactSessionMissing.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono aktywnej sesji. Zaloguj się ponownie, aby wysłać wiadomość.'**
  String get errorListingContactSessionMissing;

  /// No description provided for @errorListingContactOwnListing.
  ///
  /// In pl, this message translates to:
  /// **'To Twoje ogłoszenie — nie możesz kupić od siebie.'**
  String get errorListingContactOwnListing;

  /// No description provided for @errorPurchaseSessionMissing.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.'**
  String get errorPurchaseSessionMissing;

  /// No description provided for @errorPurchaseOwnListing.
  ///
  /// In pl, this message translates to:
  /// **'To Twoje ogłoszenie.'**
  String get errorPurchaseOwnListing;

  /// No description provided for @errorPurchaseWantedListing.
  ///
  /// In pl, this message translates to:
  /// **'To ogłoszenie „Kupię” — użyj przycisku „Mam to”.'**
  String get errorPurchaseWantedListing;

  /// No description provided for @errorListingUnavailable.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenie nie jest już dostępne.'**
  String get errorListingUnavailable;

  /// No description provided for @errorPurchaseNotFound.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono zakupu.'**
  String get errorPurchaseNotFound;

  /// No description provided for @errorListingNotFound.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono ogłoszenia.'**
  String get errorListingNotFound;

  /// No description provided for @errorOfferSessionMissing.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.'**
  String get errorOfferSessionMissing;

  /// No description provided for @errorOfferOwnListing.
  ///
  /// In pl, this message translates to:
  /// **'Nie możesz wysłać oferty do własnego ogłoszenia.'**
  String get errorOfferOwnListing;

  /// No description provided for @errorOfferNotWantedListing.
  ///
  /// In pl, this message translates to:
  /// **'Oferty można wysyłać tylko do ogłoszeń „Kupię”.'**
  String get errorOfferNotWantedListing;

  /// No description provided for @errorOfferInvalidStatus.
  ///
  /// In pl, this message translates to:
  /// **'Nieprawidłowa decyzja o ofercie.'**
  String get errorOfferInvalidStatus;

  /// No description provided for @errorOfferNotFound.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono oferty.'**
  String get errorOfferNotFound;

  /// No description provided for @errorOfferTargetMissing.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się ustalić odbiorcy oferty.'**
  String get errorOfferTargetMissing;

  /// No description provided for @errorReservationSessionMissing.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.'**
  String get errorReservationSessionMissing;

  /// No description provided for @errorReservationOwnListing.
  ///
  /// In pl, this message translates to:
  /// **'Nie możesz poprosić o rezerwację własnego ogłoszenia.'**
  String get errorReservationOwnListing;

  /// No description provided for @errorReservationNotAllowed.
  ///
  /// In pl, this message translates to:
  /// **'Nie można zarezerwować tego ogłoszenia.'**
  String get errorReservationNotAllowed;

  /// No description provided for @errorReservationExists.
  ///
  /// In pl, this message translates to:
  /// **'Twoja prośba o rezerwację już oczekuje na decyzję.'**
  String get errorReservationExists;

  /// No description provided for @errorReservationInvalidStatus.
  ///
  /// In pl, this message translates to:
  /// **'Nieprawidłowa decyzja o rezerwacji.'**
  String get errorReservationInvalidStatus;

  /// No description provided for @errorReservationNotPending.
  ///
  /// In pl, this message translates to:
  /// **'Ta prośba o rezerwację została już rozpatrzona.'**
  String get errorReservationNotPending;

  /// No description provided for @errorReservationNotFound.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono rezerwacji.'**
  String get errorReservationNotFound;

  /// No description provided for @errorSupportSessionMissing.
  ///
  /// In pl, this message translates to:
  /// **'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.'**
  String get errorSupportSessionMissing;

  /// No description provided for @errorSupportUnavailable.
  ///
  /// In pl, this message translates to:
  /// **'Kontakt jest chwilowo niedostępny.'**
  String get errorSupportUnavailable;

  /// No description provided for @errorSupportOwnAccount.
  ///
  /// In pl, this message translates to:
  /// **'Nie możesz rozpocząć czatu z własnym kontem.'**
  String get errorSupportOwnAccount;

  /// No description provided for @languageOptionSystem.
  ///
  /// In pl, this message translates to:
  /// **'Automatyczny'**
  String get languageOptionSystem;

  /// No description provided for @languageOptionSystemDescription.
  ///
  /// In pl, this message translates to:
  /// **'Używa języka urządzenia. Dla nieobsługiwanych języków aplikacja wraca do English.'**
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
  /// **'Zapisz imię'**
  String get saveFirstNameButtonLabel;

  /// No description provided for @accountSecuredSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Konto zabezpieczone'**
  String get accountSecuredSnackbar;

  /// No description provided for @logoutButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Wyloguj się'**
  String get logoutButtonLabel;

  /// No description provided for @buyProButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kup Pro'**
  String get buyProButtonLabel;

  /// No description provided for @proPlaceholderTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zakupy Pro nie są jeszcze podłączone'**
  String get proPlaceholderTitle;

  /// No description provided for @proPlaceholderBodyProfile.
  ///
  /// In pl, this message translates to:
  /// **'Template ma już przygotowany flow upgrade do Pro w UI, ale prawdziwy paywall RevenueCat trzeba jeszcze podłączyć w etapie konfiguracji RevenueCat.'**
  String get proPlaceholderBodyProfile;

  /// No description provided for @deleteAccountButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Usuń konto'**
  String get deleteAccountButtonLabel;

  /// No description provided for @discardChangesTitle.
  ///
  /// In pl, this message translates to:
  /// **'Odrzucić zmiany?'**
  String get discardChangesTitle;

  /// No description provided for @discardChangesBody.
  ///
  /// In pl, this message translates to:
  /// **'Masz niezapisane zmiany. Jeśli wyjdziesz teraz, zostaną utracone.'**
  String get discardChangesBody;

  /// No description provided for @stayButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zostań'**
  String get stayButtonLabel;

  /// No description provided for @discardButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Odrzuć'**
  String get discardButtonLabel;

  /// No description provided for @closeButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zamknij'**
  String get closeButtonLabel;

  /// No description provided for @developerDiagnosticsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Diagnostyka tylko dla debug'**
  String get developerDiagnosticsTitle;

  /// No description provided for @developerDiagnosticsBody.
  ///
  /// In pl, this message translates to:
  /// **'Użyj tego ekranu, aby sprawdzić lokalną konfigurację aplikacji i status integracji.'**
  String get developerDiagnosticsBody;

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
  /// **'Dostęp do limitów'**
  String get limitAccessLabel;

  /// No description provided for @userIdLabel.
  ///
  /// In pl, this message translates to:
  /// **'ID użytkownika'**
  String get userIdLabel;

  /// No description provided for @emailLabel.
  ///
  /// In pl, this message translates to:
  /// **'E-mail'**
  String get emailLabel;

  /// No description provided for @displayNameLabel.
  ///
  /// In pl, this message translates to:
  /// **'Nazwa wyświetlana'**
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

  /// No description provided for @missingValueLabel.
  ///
  /// In pl, this message translates to:
  /// **'brak'**
  String get missingValueLabel;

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
  /// **'Połącz `Supabase MCP` z moim projektem Supabase i uzupełnij `config/api-keys.json` wartościami `SUPABASE_URL` oraz `SUPABASE_PUBLISHABLE_KEY`.'**
  String get missingSupabaseAgentPrompt;

  /// No description provided for @missingSupabaseTitle.
  ///
  /// In pl, this message translates to:
  /// **'Brakuje kluczy Supabase'**
  String get missingSupabaseTitle;

  /// No description provided for @missingSupabaseBody.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj klucze Supabase do pliku konfiguracyjnego i uruchom aplikację ponownie.'**
  String get missingSupabaseBody;

  /// No description provided for @missingSupabaseFileLabel.
  ///
  /// In pl, this message translates to:
  /// **'Uzupełnij ten plik'**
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
  /// **'Krok 3: zamknij i otwórz aplikację ponownie'**
  String get missingSupabaseStep3Title;

  /// No description provided for @missingSupabaseStep3Body.
  ///
  /// In pl, this message translates to:
  /// **'Gdy agent uzupełni plik z kluczami, zamknij aplikację i uruchom ją jeszcze raz.'**
  String get missingSupabaseStep3Body;

  /// No description provided for @sharedUsersAgentPrompt.
  ///
  /// In pl, this message translates to:
  /// **'Uruchom plik komendy `docs/commands/04_supabase/08_supabase-shared-users-setup.md` i doprowadź tabelę `shared_users` do minimalnej zgodności z tym projektem używając `Supabase MCP`.'**
  String get sharedUsersAgentPrompt;

  /// No description provided for @sharedUsersSetupTitle.
  ///
  /// In pl, this message translates to:
  /// **'Brakuje tabeli `shared_users` w Supabase'**
  String get sharedUsersSetupTitle;

  /// No description provided for @sharedUsersSetupBody.
  ///
  /// In pl, this message translates to:
  /// **'Aplikacja nie może wczytać dodatkowych danych użytkowników (takich jak np. imię), bo tabela `shared_users` nie istnieje albo jej struktura nie zgadza się z założeniami minimalnymi.'**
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
  /// **'Jeżeli Twój agent AI ma dostęp do Supabase MCP, ustawi wszystko wg. przygotowanej instrukcji za Ciebie autmatycznie.'**
  String get sharedUsersAiHelpBody;

  /// No description provided for @deleteAccountConfirmationTitle.
  ///
  /// In pl, this message translates to:
  /// **'Usuń konto'**
  String get deleteAccountConfirmationTitle;

  /// No description provided for @deleteAccountPermanentWarning.
  ///
  /// In pl, this message translates to:
  /// **'Twoje konto zostanie trwale usunięte wraz ze wszystkimi danymi. Tej operacji nie można cofnąć.'**
  String get deleteAccountPermanentWarning;

  /// No description provided for @deleteAccountOtherAppsWarning.
  ///
  /// In pl, this message translates to:
  /// **'Stracisz również dostęp do następujących aplikacji:'**
  String get deleteAccountOtherAppsWarning;

  /// No description provided for @deleteAccountAppsCheckFailed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się sprawdzić, które inne aplikacje używają tego konta. Usunięcie nadal skasuje wspólne konto Supabase i może wpłynąć na inne aplikacje tego developera.'**
  String get deleteAccountAppsCheckFailed;

  /// No description provided for @deleteAccountCheckboxLabel.
  ///
  /// In pl, this message translates to:
  /// **'Rozumiem, że dane we wszystkich aplikacjach zostaną usunięte'**
  String get deleteAccountCheckboxLabel;

  /// No description provided for @deleteAccountCheckboxLabelSimple.
  ///
  /// In pl, this message translates to:
  /// **'Rozumiem, że ta operacja jest nieodwracalna'**
  String get deleteAccountCheckboxLabelSimple;

  /// No description provided for @deleteAccountSuccessSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Konto usunięte'**
  String get deleteAccountSuccessSnackbar;

  /// No description provided for @deleteAccountConfirmButton.
  ///
  /// In pl, this message translates to:
  /// **'Usuń moje konto'**
  String get deleteAccountConfirmButton;

  /// No description provided for @reviewDebugDialogTitle.
  ///
  /// In pl, this message translates to:
  /// **'Debug: prośba o ocenę'**
  String get reviewDebugDialogTitle;

  /// No description provided for @reviewDebugDialogBody.
  ///
  /// In pl, this message translates to:
  /// **'Build produkcyjny spróbowałby teraz pokazać natywną prośbę o ocenę aplikacji.'**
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
  /// **'połączony'**
  String get connectivityStatusConnected;

  /// No description provided for @connectivityStatusDisconnected.
  ///
  /// In pl, this message translates to:
  /// **'brak połączenia'**
  String get connectivityStatusDisconnected;

  /// No description provided for @connectivityStatusChecking.
  ///
  /// In pl, this message translates to:
  /// **'sprawdzanie...'**
  String get connectivityStatusChecking;

  /// Persistent banner shown at the top of the screen when the device has no internet access.
  ///
  /// In pl, this message translates to:
  /// **'Brak połączenia z internetem'**
  String get connectivityOfflineBanner;

  /// No description provided for @homeCategorySalesPlatform.
  ///
  /// In pl, this message translates to:
  /// **'Platforma Sprzedażowa'**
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
  /// **'Zajęcia Dodatkowe'**
  String get homeCategoryExtracurricular;

  /// No description provided for @homeCategoryNannies.
  ///
  /// In pl, this message translates to:
  /// **'Nianie'**
  String get homeCategoryNannies;

  /// No description provided for @homeSellDialogTitle.
  ///
  /// In pl, this message translates to:
  /// **'Platforma Sprzedażowa'**
  String get homeSellDialogTitle;

  /// No description provided for @homeSellDialogChooseOption.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz opcję:'**
  String get homeSellDialogChooseOption;

  /// No description provided for @homeSellOptionSell.
  ///
  /// In pl, this message translates to:
  /// **'Sprzedam'**
  String get homeSellOptionSell;

  /// No description provided for @homeSellOptionSellDescription.
  ///
  /// In pl, this message translates to:
  /// **'Opublikuj ofertę sprzedaży'**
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
  /// **'Kupię'**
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
  /// **'Twoje ogłoszenia'**
  String get myListingsTitle;

  /// No description provided for @myListingsEntrySubtitle.
  ///
  /// In pl, this message translates to:
  /// **'Aktywne, zakończone i rezerwacje'**
  String get myListingsEntrySubtitle;

  /// No description provided for @myListingsTabActive.
  ///
  /// In pl, this message translates to:
  /// **'Aktywne'**
  String get myListingsTabActive;

  /// No description provided for @myListingsTabFinished.
  ///
  /// In pl, this message translates to:
  /// **'Zakończone'**
  String get myListingsTabFinished;

  /// No description provided for @myListingsTabReserved.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacje'**
  String get myListingsTabReserved;

  /// No description provided for @myListingsEmptyActive.
  ///
  /// In pl, this message translates to:
  /// **'Nie masz jeszcze aktywnych ogłoszeń.'**
  String get myListingsEmptyActive;

  /// No description provided for @myListingsEmptyFinished.
  ///
  /// In pl, this message translates to:
  /// **'Brak zakończonych ogłoszeń.'**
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
  /// **'Zakończone'**
  String get listingStatusFinished;

  /// No description provided for @listingStatusReserved.
  ///
  /// In pl, this message translates to:
  /// **'Zarezerwowane'**
  String get listingStatusReserved;

  /// No description provided for @listingDetailsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Szczegóły ogłoszenia'**
  String get listingDetailsTitle;

  /// No description provided for @listingPriceLabel.
  ///
  /// In pl, this message translates to:
  /// **'{price} zł'**
  String listingPriceLabel(String price);

  /// No description provided for @listingViewedBadge.
  ///
  /// In pl, this message translates to:
  /// **'Obejrzane'**
  String get listingViewedBadge;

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
  /// **'Brak aktualnych rozmów.'**
  String get chatEmptyCurrent;

  /// No description provided for @chatEmptyTrash.
  ///
  /// In pl, this message translates to:
  /// **'Kosz jest pusty.'**
  String get chatEmptyTrash;

  /// No description provided for @chatSellerFallbackName.
  ///
  /// In pl, this message translates to:
  /// **'Sprzedający'**
  String get chatSellerFallbackName;

  /// No description provided for @chatThreadEmpty.
  ///
  /// In pl, this message translates to:
  /// **'Brak wiadomości. Napisz pierwszą.'**
  String get chatThreadEmpty;

  /// No description provided for @chatMessageHint.
  ///
  /// In pl, this message translates to:
  /// **'Napisz wiadomość...'**
  String get chatMessageHint;

  /// No description provided for @chatSendTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Wyślij'**
  String get chatSendTooltip;

  /// No description provided for @listingBuyNowButton.
  ///
  /// In pl, this message translates to:
  /// **'Kup teraz'**
  String get listingBuyNowButton;

  /// No description provided for @listingBuyNowMessage.
  ///
  /// In pl, this message translates to:
  /// **'Witam, proszę o kontakt w celu ustalenia szczegółów odbioru. Pozdrawiam'**
  String get listingBuyNowMessage;

  /// No description provided for @listingBuyNowSentSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Wiadomość została wysłana do sprzedającego.'**
  String get listingBuyNowSentSnackbar;

  /// No description provided for @listingContactChatButton.
  ///
  /// In pl, this message translates to:
  /// **'Czat'**
  String get listingContactChatButton;

  /// No description provided for @listingContactCallButton.
  ///
  /// In pl, this message translates to:
  /// **'Zadzwoń'**
  String get listingContactCallButton;

  /// No description provided for @listingContactSmsButton.
  ///
  /// In pl, this message translates to:
  /// **'SMS'**
  String get listingContactSmsButton;

  /// No description provided for @listingHaveItButton.
  ///
  /// In pl, this message translates to:
  /// **'Mam to'**
  String get listingHaveItButton;

  /// No description provided for @listingHaveItMessage.
  ///
  /// In pl, this message translates to:
  /// **'Witam, posiadam poszukiwany przedmiot. Czy opowiedzieć o szczegółach?'**
  String get listingHaveItMessage;

  /// No description provided for @listingActionInterestedFemale.
  ///
  /// In pl, this message translates to:
  /// **'Zainteresowana'**
  String get listingActionInterestedFemale;

  /// No description provided for @listingActionInterestedMale.
  ///
  /// In pl, this message translates to:
  /// **'Zainteresowany'**
  String get listingActionInterestedMale;

  /// No description provided for @listingActionInterestedNeutral.
  ///
  /// In pl, this message translates to:
  /// **'Zainteresowany/a'**
  String get listingActionInterestedNeutral;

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

  /// No description provided for @sellNavCategories.
  ///
  /// In pl, this message translates to:
  /// **'Kategorie'**
  String get sellNavCategories;

  /// No description provided for @sellNavAddListing.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj ogłoszenie'**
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
  /// **'Brak obserwowanych przedmiotów.'**
  String get watchedEmpty;

  /// No description provided for @sellScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Platforma Sprzedażowa'**
  String get sellScreenTitle;

  /// No description provided for @giveScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Oddam'**
  String get giveScreenTitle;

  /// No description provided for @buyScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Kupię'**
  String get buyScreenTitle;

  /// No description provided for @sellSearchHint.
  ///
  /// In pl, this message translates to:
  /// **'Szukaj po tytule, opisie lub dzielnicy...'**
  String get sellSearchHint;

  /// No description provided for @sellSearchByPhotoTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Szukaj po zdjęciu'**
  String get sellSearchByPhotoTooltip;

  /// No description provided for @sellPhotoSourceTitle.
  ///
  /// In pl, this message translates to:
  /// **'Szukaj po zdjęciu'**
  String get sellPhotoSourceTitle;

  /// No description provided for @sellPhotoTakePhoto.
  ///
  /// In pl, this message translates to:
  /// **'Zrób zdjęcie'**
  String get sellPhotoTakePhoto;

  /// No description provided for @sellPhotoChooseGallery.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz z galerii'**
  String get sellPhotoChooseGallery;

  /// No description provided for @sellPhotoSearchActive.
  ///
  /// In pl, this message translates to:
  /// **'Szukanie po zdjęciu'**
  String get sellPhotoSearchActive;

  /// No description provided for @sellPhotoSearchError.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wczytać zdjęcia. Spróbuj ponownie.'**
  String get sellPhotoSearchError;

  /// No description provided for @sellClearSearchTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Wyczyść'**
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
  /// **'Ogłoszenia z okolicy'**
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
  /// **'Brak wyników'**
  String get sellNoResultsTitle;

  /// No description provided for @sellNoResultsBody.
  ///
  /// In pl, this message translates to:
  /// **'Spróbuj zmienić frazę lub filtry.'**
  String get sellNoResultsBody;

  /// No description provided for @sellClearFiltersButton.
  ///
  /// In pl, this message translates to:
  /// **'Wyczyść filtry'**
  String get sellClearFiltersButton;

  /// No description provided for @sellNewBadge.
  ///
  /// In pl, this message translates to:
  /// **'Nowe'**
  String get sellNewBadge;

  /// No description provided for @sellReserveTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Poproś o rezerwację na 8 h'**
  String get sellReserveTooltip;

  /// No description provided for @sellReservePendingTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Prośba o rezerwację oczekuje'**
  String get sellReservePendingTooltip;

  /// No description provided for @sellCancelReservationTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Anuluj rezerwację'**
  String get sellCancelReservationTooltip;

  /// No description provided for @sellWatchTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj do obserwowanych'**
  String get sellWatchTooltip;

  /// No description provided for @sellUnwatchTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Usuń z obserwowanych'**
  String get sellUnwatchTooltip;

  /// No description provided for @compareToolbarTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Porównaj ogłoszenia'**
  String get compareToolbarTooltip;

  /// No description provided for @compareBarCount.
  ///
  /// In pl, this message translates to:
  /// **'Do porównania: {count} z 3'**
  String compareBarCount(int count);

  /// No description provided for @compareOpenButton.
  ///
  /// In pl, this message translates to:
  /// **'Porównaj'**
  String get compareOpenButton;

  /// No description provided for @compareClear.
  ///
  /// In pl, this message translates to:
  /// **'Wyczyść'**
  String get compareClear;

  /// No description provided for @compareScreenTitle.
  ///
  /// In pl, this message translates to:
  /// **'Porównanie'**
  String get compareScreenTitle;

  /// No description provided for @compareAddTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj do porównania'**
  String get compareAddTooltip;

  /// No description provided for @compareRemoveTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Usuń z porównania'**
  String get compareRemoveTooltip;

  /// No description provided for @compareLimitNote.
  ///
  /// In pl, this message translates to:
  /// **'Możesz porównać maksymalnie 3 rzeczy.'**
  String get compareLimitNote;

  /// No description provided for @compareFieldTitle.
  ///
  /// In pl, this message translates to:
  /// **'Tytuł'**
  String get compareFieldTitle;

  /// No description provided for @compareFieldPrice.
  ///
  /// In pl, this message translates to:
  /// **'Cena'**
  String get compareFieldPrice;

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
  /// **'Wyczyść'**
  String get filtersResetButton;

  /// No description provided for @filtersGenderTitle.
  ///
  /// In pl, this message translates to:
  /// **'Płeć'**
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
  /// **'zł'**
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
  /// **'Od najtańszych'**
  String get sortCheapest;

  /// No description provided for @sortMostExpensive.
  ///
  /// In pl, this message translates to:
  /// **'Od najdroższych'**
  String get sortMostExpensive;

  /// No description provided for @genderGirl.
  ///
  /// In pl, this message translates to:
  /// **'Dla dziewczynki'**
  String get genderGirl;

  /// No description provided for @genderBoy.
  ///
  /// In pl, this message translates to:
  /// **'Dla chłopca'**
  String get genderBoy;

  /// No description provided for @genderUnisex.
  ///
  /// In pl, this message translates to:
  /// **'Uniwersalne'**
  String get genderUnisex;

  /// No description provided for @colorPink.
  ///
  /// In pl, this message translates to:
  /// **'Różowy'**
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
  /// **'Żółty'**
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
  /// **'Biały'**
  String get colorWhite;

  /// No description provided for @colorOrange.
  ///
  /// In pl, this message translates to:
  /// **'Pomarańczowy'**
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
  /// **'Brązowy'**
  String get colorBrown;

  /// No description provided for @colorBeige.
  ///
  /// In pl, this message translates to:
  /// **'Beżowy'**
  String get colorBeige;

  /// No description provided for @colorMulticolor.
  ///
  /// In pl, this message translates to:
  /// **'Wielokolorowy'**
  String get colorMulticolor;

  /// No description provided for @categoryStrollers.
  ///
  /// In pl, this message translates to:
  /// **'Wózki dziecięce'**
  String get categoryStrollers;

  /// No description provided for @categoryCarSeats.
  ///
  /// In pl, this message translates to:
  /// **'Foteliki samochodowe'**
  String get categoryCarSeats;

  /// No description provided for @categoryToys.
  ///
  /// In pl, this message translates to:
  /// **'Zabawki'**
  String get categoryToys;

  /// No description provided for @categoryFurniture.
  ///
  /// In pl, this message translates to:
  /// **'Pokój dziecka'**
  String get categoryFurniture;

  /// No description provided for @categoryOther.
  ///
  /// In pl, this message translates to:
  /// **'Pozostałe'**
  String get categoryOther;

  /// No description provided for @categoryBabyAccessories.
  ///
  /// In pl, this message translates to:
  /// **'Akcesoria dziecięce'**
  String get categoryBabyAccessories;

  /// No description provided for @categorySchoolSupplies.
  ///
  /// In pl, this message translates to:
  /// **'Artykuły szkolne'**
  String get categorySchoolSupplies;

  /// No description provided for @categoryDecorations.
  ///
  /// In pl, this message translates to:
  /// **'Dekoracje'**
  String get categoryDecorations;

  /// No description provided for @categoryBoysClothes.
  ///
  /// In pl, this message translates to:
  /// **'Ubranka dla chłopców'**
  String get categoryBoysClothes;

  /// No description provided for @categoryGirlsClothes.
  ///
  /// In pl, this message translates to:
  /// **'Ubranka dla dziewczynek'**
  String get categoryGirlsClothes;

  /// No description provided for @categoryBikes.
  ///
  /// In pl, this message translates to:
  /// **'Rowery i pojazdy'**
  String get categoryBikes;

  /// No description provided for @categoryClothes.
  ///
  /// In pl, this message translates to:
  /// **'Ubranka'**
  String get categoryClothes;

  /// No description provided for @categoryBooks.
  ///
  /// In pl, this message translates to:
  /// **'Książeczki'**
  String get categoryBooks;

  /// No description provided for @categoryJewelry.
  ///
  /// In pl, this message translates to:
  /// **'Biżuteria'**
  String get categoryJewelry;

  /// No description provided for @categoryCelebrations.
  ///
  /// In pl, this message translates to:
  /// **'Uroczystości'**
  String get categoryCelebrations;

  /// No description provided for @categoryFashionAccessories.
  ///
  /// In pl, this message translates to:
  /// **'Dodatki'**
  String get categoryFashionAccessories;

  /// No description provided for @categoryKeepsakes.
  ///
  /// In pl, this message translates to:
  /// **'Pamiątki'**
  String get categoryKeepsakes;

  /// No description provided for @categoryCarnival.
  ///
  /// In pl, this message translates to:
  /// **'Bale karnawałowe'**
  String get categoryCarnival;

  /// No description provided for @categoryHealthSafety.
  ///
  /// In pl, this message translates to:
  /// **'Bezpieczeństwo i zdrowie'**
  String get categoryHealthSafety;

  /// No description provided for @categoryTherapy.
  ///
  /// In pl, this message translates to:
  /// **'Akcesoria terapeutyczne'**
  String get categoryTherapy;

  /// No description provided for @categoryGames.
  ///
  /// In pl, this message translates to:
  /// **'Gry i zabawy'**
  String get categoryGames;

  /// No description provided for @categoryShoes.
  ///
  /// In pl, this message translates to:
  /// **'Obuwie'**
  String get categoryShoes;

  /// No description provided for @categoryBath.
  ///
  /// In pl, this message translates to:
  /// **'Kąpiel i higiena'**
  String get categoryBath;

  /// No description provided for @categoryPottyTraining.
  ///
  /// In pl, this message translates to:
  /// **'Odpieluchowanie'**
  String get categoryPottyTraining;

  /// No description provided for @categoryDiapering.
  ///
  /// In pl, this message translates to:
  /// **'Przewijanie'**
  String get categoryDiapering;

  /// No description provided for @categoryFeeding.
  ///
  /// In pl, this message translates to:
  /// **'Karmienie'**
  String get categoryFeeding;

  /// No description provided for @categorySleep.
  ///
  /// In pl, this message translates to:
  /// **'Sen'**
  String get categorySleep;

  /// No description provided for @cancelButtonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Anuluj'**
  String get cancelButtonLabel;

  /// No description provided for @listingFormAddTitle.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj ogłoszenie'**
  String get listingFormAddTitle;

  /// No description provided for @listingFormGiveTitle.
  ///
  /// In pl, this message translates to:
  /// **'Oddaj rzecz'**
  String get listingFormGiveTitle;

  /// No description provided for @listingFormBuyTitle.
  ///
  /// In pl, this message translates to:
  /// **'Kupię — dodaj ogłoszenie'**
  String get listingFormBuyTitle;

  /// No description provided for @listingFormEditTitle.
  ///
  /// In pl, this message translates to:
  /// **'Edytuj ogłoszenie'**
  String get listingFormEditTitle;

  /// No description provided for @listingFormPhotosLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcia'**
  String get listingFormPhotosLabel;

  /// No description provided for @listingFormPhotosHint.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj do 5 zdjęć. Pierwsze będzie zdjęciem głównym.'**
  String get listingFormPhotosHint;

  /// No description provided for @listingFormAddPhoto.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj'**
  String get listingFormAddPhoto;

  /// No description provided for @listingFormPhotoSourceTitle.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj zdjęcie'**
  String get listingFormPhotoSourceTitle;

  /// No description provided for @listingFormTitleLabel.
  ///
  /// In pl, this message translates to:
  /// **'Tytuł ogłoszenia'**
  String get listingFormTitleLabel;

  /// No description provided for @listingFormTitleHint.
  ///
  /// In pl, this message translates to:
  /// **'np. Wózek dziecięcy 3w1'**
  String get listingFormTitleHint;

  /// No description provided for @listingFormCategoryLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kategoria'**
  String get listingFormCategoryLabel;

  /// No description provided for @listingFormSubcategoryLabel.
  ///
  /// In pl, this message translates to:
  /// **'Podkategoria'**
  String get listingFormSubcategoryLabel;

  /// No description provided for @listingFormSubcategoryNone.
  ///
  /// In pl, this message translates to:
  /// **'Bez podkategorii'**
  String get listingFormSubcategoryNone;

  /// No description provided for @listingFormDescriptionLabel.
  ///
  /// In pl, this message translates to:
  /// **'Opis'**
  String get listingFormDescriptionLabel;

  /// No description provided for @listingFormDescriptionHint.
  ///
  /// In pl, this message translates to:
  /// **'Opisz przedmiot, jego stan i sposób odbioru...'**
  String get listingFormDescriptionHint;

  /// No description provided for @listingFormSuggestButton.
  ///
  /// In pl, this message translates to:
  /// **'Zaproponuj kategorię i opis'**
  String get listingFormSuggestButton;

  /// No description provided for @listingFormSuggestionUnavailable.
  ///
  /// In pl, this message translates to:
  /// **'Podpowiedzi AI są chwilowo niedostępne. Spróbuj ponownie później.'**
  String get listingFormSuggestionUnavailable;

  /// No description provided for @listingFormSuggestionRateLimited.
  ///
  /// In pl, this message translates to:
  /// **'Za dużo prób podpowiedzi. Odczekaj chwilę i spróbuj ponownie.'**
  String get listingFormSuggestionRateLimited;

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
  /// **'Cena (zł)'**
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

  /// No description provided for @listingCategorySheetTitle.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz kategorię'**
  String get listingCategorySheetTitle;

  /// No description provided for @listingCategoryAll.
  ///
  /// In pl, this message translates to:
  /// **'Wszystkie'**
  String get listingCategoryAll;

  /// No description provided for @listingFormBrandCustomLabel.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz markę'**
  String get listingFormBrandCustomLabel;

  /// No description provided for @listingFormBrandCustomHint.
  ///
  /// In pl, this message translates to:
  /// **'np. Kubota'**
  String get listingFormBrandCustomHint;

  /// No description provided for @listingFormDefectsLabel.
  ///
  /// In pl, this message translates to:
  /// **'Wady'**
  String get listingFormDefectsLabel;

  /// No description provided for @listingFormDefectsHint.
  ///
  /// In pl, this message translates to:
  /// **'np. rysa na obudowie, brakujące elementy...'**
  String get listingFormDefectsHint;

  /// No description provided for @listingFormSwapLabel.
  ///
  /// In pl, this message translates to:
  /// **'Wymiana za'**
  String get listingFormSwapLabel;

  /// No description provided for @listingFormSwapHint.
  ///
  /// In pl, this message translates to:
  /// **'np. klocki LEGO, puzzle...'**
  String get listingFormSwapHint;

  /// No description provided for @listingFormSave.
  ///
  /// In pl, this message translates to:
  /// **'Zapisz ogłoszenie'**
  String get listingFormSave;

  /// No description provided for @listingFormCreated.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenie zostało dodane.'**
  String get listingFormCreated;

  /// No description provided for @listingFormUpdated.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenie zostało zaktualizowane.'**
  String get listingFormUpdated;

  /// No description provided for @listingFormOfferTitle.
  ///
  /// In pl, this message translates to:
  /// **'Wyślij ofertę'**
  String get listingFormOfferTitle;

  /// No description provided for @listingFormSendOffer.
  ///
  /// In pl, this message translates to:
  /// **'Wyślij ofertę'**
  String get listingFormSendOffer;

  /// No description provided for @offerSentSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Oferta została wysłana.'**
  String get offerSentSnackbar;

  /// No description provided for @listingFormErrorTitleRequired.
  ///
  /// In pl, this message translates to:
  /// **'Podaj tytuł ogłoszenia.'**
  String get listingFormErrorTitleRequired;

  /// No description provided for @listingFormErrorCategoryRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz kategorię.'**
  String get listingFormErrorCategoryRequired;

  /// No description provided for @listingFormErrorConditionRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz stan przedmiotu.'**
  String get listingFormErrorConditionRequired;

  /// No description provided for @listingFormErrorBrandRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz markę.'**
  String get listingFormErrorBrandRequired;

  /// No description provided for @listingFormErrorDistrictRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz dzielnicę.'**
  String get listingFormErrorDistrictRequired;

  /// No description provided for @listingFormErrorPhoneRequired.
  ///
  /// In pl, this message translates to:
  /// **'Podaj numer telefonu.'**
  String get listingFormErrorPhoneRequired;

  /// No description provided for @listingFormErrorPriceRequired.
  ///
  /// In pl, this message translates to:
  /// **'Podaj cenę.'**
  String get listingFormErrorPriceRequired;

  /// No description provided for @listingFormErrorPriceInvalid.
  ///
  /// In pl, this message translates to:
  /// **'Cena musi być liczbą.'**
  String get listingFormErrorPriceInvalid;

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
  /// **'Używany'**
  String get conditionUsed;

  /// No description provided for @conditionForRepair.
  ///
  /// In pl, this message translates to:
  /// **'Do naprawy'**
  String get conditionForRepair;

  /// No description provided for @myListingsActionsTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Opcje ogłoszenia'**
  String get myListingsActionsTooltip;

  /// No description provided for @myListingsEdit.
  ///
  /// In pl, this message translates to:
  /// **'Edytuj'**
  String get myListingsEdit;

  /// No description provided for @myListingsEnd.
  ///
  /// In pl, this message translates to:
  /// **'Zakończ ogłoszenie'**
  String get myListingsEnd;

  /// No description provided for @myListingsRefresh.
  ///
  /// In pl, this message translates to:
  /// **'Odśwież ogłoszenie'**
  String get myListingsRefresh;

  /// No description provided for @myListingsShare.
  ///
  /// In pl, this message translates to:
  /// **'Udostępnij'**
  String get myListingsShare;

  /// No description provided for @myListingsStats.
  ///
  /// In pl, this message translates to:
  /// **'Statystyki'**
  String get myListingsStats;

  /// No description provided for @myListingsEndConfirmTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zakończyć ogłoszenie?'**
  String get myListingsEndConfirmTitle;

  /// No description provided for @myListingsEndConfirmBody.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenie zniknie z wyników wyszukiwania. Tej operacji nie można cofnąć.'**
  String get myListingsEndConfirmBody;

  /// No description provided for @myListingsEnded.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenie zostało zakończone.'**
  String get myListingsEnded;

  /// No description provided for @myListingsDelete.
  ///
  /// In pl, this message translates to:
  /// **'Usuń ogłoszenie'**
  String get myListingsDelete;

  /// No description provided for @myListingsDeleteConfirmTitle.
  ///
  /// In pl, this message translates to:
  /// **'Usunąć ogłoszenie?'**
  String get myListingsDeleteConfirmTitle;

  /// No description provided for @myListingsDeleteConfirmBody.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenie i jego zdjęcia zostaną trwale usunięte. Tej operacji nie można cofnąć.'**
  String get myListingsDeleteConfirmBody;

  /// No description provided for @myListingsDeleted.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenie zostało usunięte.'**
  String get myListingsDeleted;

  /// No description provided for @myListingsRefreshed.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenie zostało odświeżone.'**
  String get myListingsRefreshed;

  /// No description provided for @myListingsRefreshHint.
  ///
  /// In pl, this message translates to:
  /// **'Odświeżenie jest dostępne po 14 dniach od publikacji.'**
  String get myListingsRefreshHint;

  /// No description provided for @myListingsStatsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Statystyki ogłoszenia'**
  String get myListingsStatsTitle;

  /// No description provided for @myListingsStatsViews.
  ///
  /// In pl, this message translates to:
  /// **'Wyświetlenia'**
  String get myListingsStatsViews;

  /// No description provided for @myListingsStatsWatched.
  ///
  /// In pl, this message translates to:
  /// **'Obserwujący'**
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
  /// **'{title} — {price} zł, {district}. Zobacz w Dziecięcy Lublin!'**
  String myListingsShareText(String title, String price, String district);

  /// No description provided for @myListingsShareError.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się udostępnić ogłoszenia. Spróbuj ponownie.'**
  String get myListingsShareError;

  /// No description provided for @categoryPregnancy.
  ///
  /// In pl, this message translates to:
  /// **'Ciąża'**
  String get categoryPregnancy;

  /// No description provided for @categoryBabyRegistry.
  ///
  /// In pl, this message translates to:
  /// **'Wyprawka'**
  String get categoryBabyRegistry;

  /// No description provided for @categoryInfants.
  ///
  /// In pl, this message translates to:
  /// **'Niemowlęta'**
  String get categoryInfants;

  /// No description provided for @categoryChildren.
  ///
  /// In pl, this message translates to:
  /// **'Dzieci'**
  String get categoryChildren;

  /// No description provided for @categoryHome.
  ///
  /// In pl, this message translates to:
  /// **'Dom'**
  String get categoryHome;

  /// No description provided for @profileSettings.
  ///
  /// In pl, this message translates to:
  /// **'Ustawienia'**
  String get profileSettings;

  /// No description provided for @profileHelp.
  ///
  /// In pl, this message translates to:
  /// **'Pomoc'**
  String get profileHelp;

  /// No description provided for @profilePurchases.
  ///
  /// In pl, this message translates to:
  /// **'Kupione'**
  String get profilePurchases;

  /// No description provided for @purchasesTitle.
  ///
  /// In pl, this message translates to:
  /// **'Kupione przedmioty'**
  String get purchasesTitle;

  /// No description provided for @purchasesEmpty.
  ///
  /// In pl, this message translates to:
  /// **'Nie masz jeszcze kupionych rzeczy.'**
  String get purchasesEmpty;

  /// No description provided for @purchasesEmptyHint.
  ///
  /// In pl, this message translates to:
  /// **'Kupione przedmioty pojawią się tutaj po kliknięciu „Kup teraz”.'**
  String get purchasesEmptyHint;

  /// No description provided for @purchasesCancel.
  ///
  /// In pl, this message translates to:
  /// **'Cofnij zakup'**
  String get purchasesCancel;

  /// No description provided for @purchasesCancelConfirmTitle.
  ///
  /// In pl, this message translates to:
  /// **'Cofnąć zakup?'**
  String get purchasesCancelConfirmTitle;

  /// No description provided for @purchasesCancelConfirmBody.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenie wróci na stronę główną i będzie znów widoczne dla innych użytkowników.'**
  String get purchasesCancelConfirmBody;

  /// No description provided for @purchasesCancelled.
  ///
  /// In pl, this message translates to:
  /// **'Zakup cofnięty. Ogłoszenie jest znów aktywne.'**
  String get purchasesCancelled;

  /// No description provided for @purchasesMarkReceived.
  ///
  /// In pl, this message translates to:
  /// **'Oznacz jako odebrane'**
  String get purchasesMarkReceived;

  /// No description provided for @purchasesReceived.
  ///
  /// In pl, this message translates to:
  /// **'Odebrane'**
  String get purchasesReceived;

  /// No description provided for @purchasesReceivedSuccess.
  ///
  /// In pl, this message translates to:
  /// **'Oznaczono jako odebrane.'**
  String get purchasesReceivedSuccess;

  /// No description provided for @purchasesReceivedNotice.
  ///
  /// In pl, this message translates to:
  /// **'Odebrane przedmioty pozostają w historii.'**
  String get purchasesReceivedNotice;

  /// No description provided for @profileOffers.
  ///
  /// In pl, this message translates to:
  /// **'Oferty'**
  String get profileOffers;

  /// No description provided for @profileContact.
  ///
  /// In pl, this message translates to:
  /// **'Kontakt'**
  String get profileContact;

  /// No description provided for @offersTitle.
  ///
  /// In pl, this message translates to:
  /// **'Oferty'**
  String get offersTitle;

  /// No description provided for @offersEmpty.
  ///
  /// In pl, this message translates to:
  /// **'Nie masz jeszcze ofert.'**
  String get offersEmpty;

  /// No description provided for @offersEmptyHint.
  ///
  /// In pl, this message translates to:
  /// **'Oferty na Twoje ogłoszenia „Kupię” pojawią się tutaj.'**
  String get offersEmptyHint;

  /// No description provided for @offersAccept.
  ///
  /// In pl, this message translates to:
  /// **'Akceptuj'**
  String get offersAccept;

  /// No description provided for @offersReject.
  ///
  /// In pl, this message translates to:
  /// **'Odrzuć'**
  String get offersReject;

  /// No description provided for @offersRejectConfirmTitle.
  ///
  /// In pl, this message translates to:
  /// **'Odrzucić ofertę?'**
  String get offersRejectConfirmTitle;

  /// No description provided for @offersRejectConfirmBody.
  ///
  /// In pl, this message translates to:
  /// **'Oferta zostanie odrzucona. Nie będzie można tego cofnąć.'**
  String get offersRejectConfirmBody;

  /// No description provided for @offersAcceptedSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Oferta zaakceptowana.'**
  String get offersAcceptedSnackbar;

  /// No description provided for @offersRejectedSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Oferta odrzucona.'**
  String get offersRejectedSnackbar;

  /// No description provided for @offersStatusPending.
  ///
  /// In pl, this message translates to:
  /// **'Nowa'**
  String get offersStatusPending;

  /// No description provided for @offersStatusAccepted.
  ///
  /// In pl, this message translates to:
  /// **'Zaakceptowana'**
  String get offersStatusAccepted;

  /// No description provided for @offersStatusRejected.
  ///
  /// In pl, this message translates to:
  /// **'Odrzucona'**
  String get offersStatusRejected;

  /// No description provided for @profileReservationRequests.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacje'**
  String get profileReservationRequests;

  /// No description provided for @reservationRequestsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacje'**
  String get reservationRequestsTitle;

  /// No description provided for @reservationRequestsEmpty.
  ///
  /// In pl, this message translates to:
  /// **'Nie masz jeszcze próśb o rezerwację.'**
  String get reservationRequestsEmpty;

  /// No description provided for @reservationRequestsEmptyHint.
  ///
  /// In pl, this message translates to:
  /// **'Gdy ktoś poprosi o rezerwację Twojego ogłoszenia, zobaczysz to tutaj.'**
  String get reservationRequestsEmptyHint;

  /// No description provided for @reservationRequestsAccept.
  ///
  /// In pl, this message translates to:
  /// **'Potwierdź'**
  String get reservationRequestsAccept;

  /// No description provided for @reservationRequestsReject.
  ///
  /// In pl, this message translates to:
  /// **'Odrzuć'**
  String get reservationRequestsReject;

  /// No description provided for @reservationRequestsRejectConfirmTitle.
  ///
  /// In pl, this message translates to:
  /// **'Odrzucić prośbę o rezerwację?'**
  String get reservationRequestsRejectConfirmTitle;

  /// No description provided for @reservationRequestsRejectConfirmBody.
  ///
  /// In pl, this message translates to:
  /// **'Osoba prosząca o rezerwację otrzyma powiadomienie o odrzuceniu.'**
  String get reservationRequestsRejectConfirmBody;

  /// No description provided for @reservationRequestsAcceptedSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacja potwierdzona.'**
  String get reservationRequestsAcceptedSnackbar;

  /// No description provided for @reservationRequestsRejectedSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacja odrzucona.'**
  String get reservationRequestsRejectedSnackbar;

  /// No description provided for @reservationRequestPending.
  ///
  /// In pl, this message translates to:
  /// **'Oczekuje'**
  String get reservationRequestPending;

  /// No description provided for @reservationRequestAccepted.
  ///
  /// In pl, this message translates to:
  /// **'Potwierdzona'**
  String get reservationRequestAccepted;

  /// No description provided for @reservationRequestedBy.
  ///
  /// In pl, this message translates to:
  /// **'Prośba od: {name}'**
  String reservationRequestedBy(String name);

  /// No description provided for @reservationAcceptedUntil.
  ///
  /// In pl, this message translates to:
  /// **'Zarezerwowane do {time}'**
  String reservationAcceptedUntil(String time);

  /// No description provided for @profileTerms.
  ///
  /// In pl, this message translates to:
  /// **'Regulamin'**
  String get profileTerms;

  /// No description provided for @profileAbout.
  ///
  /// In pl, this message translates to:
  /// **'O aplikacji'**
  String get profileAbout;

  /// No description provided for @profileLogout.
  ///
  /// In pl, this message translates to:
  /// **'Wyloguj'**
  String get profileLogout;

  /// No description provided for @profileHelpIntro.
  ///
  /// In pl, this message translates to:
  /// **'Potrzebujesz pomocy? Poniżej znajdziesz odpowiedzi na najczęstsze pytania. Jeśli nie znajdziesz rozwiązania, skontaktuj się z autorką aplikacji.'**
  String get profileHelpIntro;

  /// No description provided for @profileHelpAddListingQuestion.
  ///
  /// In pl, this message translates to:
  /// **'Jak dodać ogłoszenie?'**
  String get profileHelpAddListingQuestion;

  /// No description provided for @profileHelpAddListingAnswer.
  ///
  /// In pl, this message translates to:
  /// **'W sekcji Sprzedam, Oddam lub Kupię wybierz przycisk dodawania, uzupełnij tytuł, kategorię, opis, dzielnicę i zdjęcia, a następnie zapisz. Cena jest wymagana tylko w sekcji Sprzedam.'**
  String get profileHelpAddListingAnswer;

  /// No description provided for @profileHelpSectionsQuestion.
  ///
  /// In pl, this message translates to:
  /// **'Czym różnią się sekcje Sprzedam, Oddam i Kupię?'**
  String get profileHelpSectionsQuestion;

  /// No description provided for @profileHelpSectionsAnswer.
  ///
  /// In pl, this message translates to:
  /// **'Sprzedam pokazuje rzeczy na sprzedaż z ceną większą niż 0 zł. Oddam zawiera darmowe rzeczy do odebrania. Kupię to ogłoszenia osób szukających przedmiotów — odpowiadasz na nie przyciskiem „Mam to”.'**
  String get profileHelpSectionsAnswer;

  /// No description provided for @profileHelpFiltersQuestion.
  ///
  /// In pl, this message translates to:
  /// **'Jak filtrować ogłoszenia?'**
  String get profileHelpFiltersQuestion;

  /// No description provided for @profileHelpFiltersAnswer.
  ///
  /// In pl, this message translates to:
  /// **'Użyj wyszukiwarki i filtrów, aby zawęzić wyniki po dzielnicy, kategorii, rozmiarze, kolorze, stanie i cenie. Możesz też zmienić sposób wyświetlania listy.'**
  String get profileHelpFiltersAnswer;

  /// No description provided for @profileHelpContactQuestion.
  ///
  /// In pl, this message translates to:
  /// **'Jak skontaktować się ze sprzedającym?'**
  String get profileHelpContactQuestion;

  /// No description provided for @profileHelpContactAnswer.
  ///
  /// In pl, this message translates to:
  /// **'Otwórz szczegóły ogłoszenia i wybierz Czat, Zadzwoń lub SMS. W sekcji Kupię użyj przycisku „Mam to”, który otworzy formularz oferty — oferta trafi do osoby szukającej przedmiotu w zakładce „Oferty”.'**
  String get profileHelpContactAnswer;

  /// No description provided for @profileHelpWatchQuestion.
  ///
  /// In pl, this message translates to:
  /// **'Jak działają obserwowane ogłoszenia i wyszukiwania?'**
  String get profileHelpWatchQuestion;

  /// No description provided for @profileHelpWatchAnswer.
  ///
  /// In pl, this message translates to:
  /// **'Serduszkiem dodasz ogłoszenie do obserwowanych, a w wynikach wyszukiwania możesz zapisać bieżące wyszukiwanie. Wrócisz do nich z profilu i powiadomień.'**
  String get profileHelpWatchAnswer;

  /// No description provided for @profileHelpProfileQuestion.
  ///
  /// In pl, this message translates to:
  /// **'Jak zmienić dane lub dzielnicę?'**
  String get profileHelpProfileQuestion;

  /// No description provided for @profileHelpProfileAnswer.
  ///
  /// In pl, this message translates to:
  /// **'W Profilu wybierz Edytuj profil i zaktualizuj imię, dzielnicę, telefon lub pozostałe dane. Zmiany zapisują się na koncie.'**
  String get profileHelpProfileAnswer;

  /// No description provided for @profileHelpReportQuestion.
  ///
  /// In pl, this message translates to:
  /// **'Jak zgłosić problem lub podejrzane ogłoszenie?'**
  String get profileHelpReportQuestion;

  /// No description provided for @profileHelpReportAnswer.
  ///
  /// In pl, this message translates to:
  /// **'Jeśli ogłoszenie jest nieaktualne, nieprawdziwe lub niebezpieczne, skontaktuj się z autorką aplikacji. Dane autorki znajdziesz w sekcji O aplikacji.'**
  String get profileHelpReportAnswer;

  /// No description provided for @profileTermsIntro.
  ///
  /// In pl, this message translates to:
  /// **'Dziecięcy Lublin to lokalny marketplace dla Mam z Lublina. Korzystając z aplikacji, akceptujesz poniższe zasady. Prosimy o uważną lekturę.'**
  String get profileTermsIntro;

  /// No description provided for @profileTermsAccountTitle.
  ///
  /// In pl, this message translates to:
  /// **'1. Konto i dostęp'**
  String get profileTermsAccountTitle;

  /// No description provided for @profileTermsAccountBody.
  ///
  /// In pl, this message translates to:
  /// **'Możesz korzystać z aplikacji jako gość lub utworzyć konto. Jesteś odpowiedzialna/y za bezpieczeństwo swojego konta i za działania wykonywane w aplikacji. Podając dane, zobowiązujesz się do podania prawdziwych informacji.'**
  String get profileTermsAccountBody;

  /// No description provided for @profileTermsListingsTitle.
  ///
  /// In pl, this message translates to:
  /// **'2. Ogłoszenia'**
  String get profileTermsListingsTitle;

  /// No description provided for @profileTermsListingsBody.
  ///
  /// In pl, this message translates to:
  /// **'Dodawaj wyłącznie rzeczy, które naprawdę posiadasz i możesz przekazać. Opis, stan, zdjęcia i cena muszą być zgodne z rzeczywistością. Ogłoszenia mogą dotyczyć rzeczy dla dzieci i domowych; nie publikuj ofert usług ani treści niezwiązanych z aplikacją.'**
  String get profileTermsListingsBody;

  /// No description provided for @profileTermsProhibitedTitle.
  ///
  /// In pl, this message translates to:
  /// **'3. Treści zabronione'**
  String get profileTermsProhibitedTitle;

  /// No description provided for @profileTermsProhibitedBody.
  ///
  /// In pl, this message translates to:
  /// **'Zabronione jest publikowanie treści niezgodnych z prawem, obraźliwych, wprowadzających w błąd, naruszających prawa osób trzecich oraz przedmiotów, których sprzedaż lub przekazanie jest niedozwolone. Takie ogłoszenia możemy usunąć.'**
  String get profileTermsProhibitedBody;

  /// No description provided for @profileTermsPickupTitle.
  ///
  /// In pl, this message translates to:
  /// **'4. Odbiór osobisty i płatności'**
  String get profileTermsPickupTitle;

  /// No description provided for @profileTermsPickupBody.
  ///
  /// In pl, this message translates to:
  /// **'Ogłoszenia dotyczą odbioru osobistego w wybranej dzielnicy Lublina. Aplikacja nie pośredniczy w płatnościach, nie pobiera prowizji od transakcji i nie organizuje dostawy. Warunki przekazania rzeczy ustalasz bezpośrednio z drugą osobą.'**
  String get profileTermsPickupBody;

  /// No description provided for @profileTermsSafetyTitle.
  ///
  /// In pl, this message translates to:
  /// **'5. Kontakt i bezpieczeństwo'**
  String get profileTermsSafetyTitle;

  /// No description provided for @profileTermsSafetyBody.
  ///
  /// In pl, this message translates to:
  /// **'Kontaktuj się przez czat, telefon lub SMS. Spotykaj się w miejscach publicznych, sprawdzaj przedmiot przed odbiorem i nie przekazuj zaliczek osobom, których nie znasz. Zgłaszaj podejrzane ogłoszenia lub zachowania.'**
  String get profileTermsSafetyBody;

  /// No description provided for @profileTermsContentTitle.
  ///
  /// In pl, this message translates to:
  /// **'6. Treści i zdjęcia'**
  String get profileTermsContentTitle;

  /// No description provided for @profileTermsContentBody.
  ///
  /// In pl, this message translates to:
  /// **'Publikując zdjęcia i opisy, potwierdzasz, że masz prawo do ich udostępnienia. Nie dodawaj zdjęć zawierających dane osobowe innych osób bez ich zgody. Zachowujesz prawa do swoich treści, ale udzielasz aplikacji zgody na ich wyświetlanie w ramach serwisu.'**
  String get profileTermsContentBody;

  /// No description provided for @profileTermsLiabilityTitle.
  ///
  /// In pl, this message translates to:
  /// **'7. Odpowiedzialność'**
  String get profileTermsLiabilityTitle;

  /// No description provided for @profileTermsLiabilityBody.
  ///
  /// In pl, this message translates to:
  /// **'Aplikacja łączy użytkowników i nie jest stroną transakcji. Za zgodność ogłoszenia z rzeczywistością, jakość przedmiotu i przebieg przekazania odpowiadają użytkownicy. Jako twórca aplikacji nie ponoszę odpowiedzialności za treść ogłoszeń, przebieg transakcji ani szkody wynikające z kontaktów między użytkownikami. Korzystasz z aplikacji na własną odpowiedzialność, z zachowaniem ostrożności.'**
  String get profileTermsLiabilityBody;

  /// No description provided for @profileTermsChangesTitle.
  ///
  /// In pl, this message translates to:
  /// **'8. Zmiany regulaminu i kontakt'**
  String get profileTermsChangesTitle;

  /// No description provided for @profileTermsChangesBody.
  ///
  /// In pl, this message translates to:
  /// **'Możemy aktualizować regulamin wraz z rozwojem aplikacji. O istotnych zmianach poinformujemy w aplikacji. Dalsze korzystanie z aplikacji po zmianach oznacza ich akceptację. W razie pytań skorzystaj z sekcji Pomoc lub skontaktuj się z autorką aplikacji.'**
  String get profileTermsChangesBody;

  /// No description provided for @profileAboutBody.
  ///
  /// In pl, this message translates to:
  /// **'Dziecięcy Lublin to lokalny marketplace dla Mam z Lublina, umożliwiający kupno, sprzedaż i oddawanie rzeczy dla dzieci i domowych z odbiorem w swojej dzielnicy — bez wysyłki.\n\nAplikacja łączy Mamy wokół rzeczy, które dzieci szybko wyrastają, i zastępuje chaos grup na Facebooku prostym podziałem na dzielnice.'**
  String get profileAboutBody;

  /// No description provided for @profileAboutAuthor.
  ///
  /// In pl, this message translates to:
  /// **'Autorka: Barbara Lato'**
  String get profileAboutAuthor;

  /// No description provided for @profileAdminBroadcast.
  ///
  /// In pl, this message translates to:
  /// **'Wyślij wiadomość do użytkowników'**
  String get profileAdminBroadcast;

  /// No description provided for @adminBroadcastTitle.
  ///
  /// In pl, this message translates to:
  /// **'Wiadomość od twórcy'**
  String get adminBroadcastTitle;

  /// No description provided for @adminBroadcastIntro.
  ///
  /// In pl, this message translates to:
  /// **'Wiadomość pojawi się w powiadomieniach wybranych użytkowników.'**
  String get adminBroadcastIntro;

  /// No description provided for @adminBroadcastMessageLabel.
  ///
  /// In pl, this message translates to:
  /// **'Treść wiadomości'**
  String get adminBroadcastMessageLabel;

  /// No description provided for @adminBroadcastMessageHint.
  ///
  /// In pl, this message translates to:
  /// **'Napisz wiadomość do Mam z Lublina...'**
  String get adminBroadcastMessageHint;

  /// No description provided for @adminBroadcastAudienceLabel.
  ///
  /// In pl, this message translates to:
  /// **'Odbiorcy'**
  String get adminBroadcastAudienceLabel;

  /// No description provided for @adminBroadcastAudienceAll.
  ///
  /// In pl, this message translates to:
  /// **'Wszyscy użytkownicy'**
  String get adminBroadcastAudienceAll;

  /// No description provided for @adminBroadcastAudienceDistrict.
  ///
  /// In pl, this message translates to:
  /// **'Użytkownicy z wybranej dzielnicy'**
  String get adminBroadcastAudienceDistrict;

  /// No description provided for @adminBroadcastAudienceCategory.
  ///
  /// In pl, this message translates to:
  /// **'Osoby obserwujące kategorię'**
  String get adminBroadcastAudienceCategory;

  /// No description provided for @adminBroadcastDistrictLabel.
  ///
  /// In pl, this message translates to:
  /// **'Dzielnica'**
  String get adminBroadcastDistrictLabel;

  /// No description provided for @adminBroadcastCategoryLabel.
  ///
  /// In pl, this message translates to:
  /// **'Kategoria'**
  String get adminBroadcastCategoryLabel;

  /// No description provided for @adminBroadcastSend.
  ///
  /// In pl, this message translates to:
  /// **'Wyślij wiadomość'**
  String get adminBroadcastSend;

  /// No description provided for @adminBroadcastSuccess.
  ///
  /// In pl, this message translates to:
  /// **'Wiadomość została wysłana.'**
  String get adminBroadcastSuccess;

  /// No description provided for @adminBroadcastForbidden.
  ///
  /// In pl, this message translates to:
  /// **'Ta sekcja jest dostępna tylko dla twórcy aplikacji.'**
  String get adminBroadcastForbidden;

  /// No description provided for @adminBroadcastMessageRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wpisz treść wiadomości.'**
  String get adminBroadcastMessageRequired;

  /// No description provided for @adminBroadcastAudienceRequired.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz dzielnicę lub kategorię.'**
  String get adminBroadcastAudienceRequired;

  /// No description provided for @profilePrivacy.
  ///
  /// In pl, this message translates to:
  /// **'Polityka prywatności'**
  String get profilePrivacy;

  /// No description provided for @profilePrivacyIntro.
  ///
  /// In pl, this message translates to:
  /// **'Dbamy o Twoją prywatność. Poniżej wyjaśniamy, jakie dane zbieramy, w jakim celu i jakie masz prawa. Korzystanie z aplikacji oznacza akceptację tej polityki.'**
  String get profilePrivacyIntro;

  /// No description provided for @profilePrivacyDataTitle.
  ///
  /// In pl, this message translates to:
  /// **'1. Jakie dane zbieramy'**
  String get profilePrivacyDataTitle;

  /// No description provided for @profilePrivacyDataBody.
  ///
  /// In pl, this message translates to:
  /// **'Zbieramy dane konta (identyfikator, adres e-mail, imię), dane profilu (dzielnica, telefon, informacje o dzieciach, awatar), treści ogłoszeń i wiadomości oraz podstawowe dane techniczne niezbędne do działania aplikacji.'**
  String get profilePrivacyDataBody;

  /// No description provided for @profilePrivacyPurposeTitle.
  ///
  /// In pl, this message translates to:
  /// **'2. Cel przetwarzania'**
  String get profilePrivacyPurposeTitle;

  /// No description provided for @profilePrivacyPurposeBody.
  ///
  /// In pl, this message translates to:
  /// **'Dane wykorzystujemy do obsługi konta, publikowania ogłoszeń, kontaktu między użytkownikami, powiadomień o dopasowaniach oraz zapewnienia bezpieczeństwa i wsparcia.'**
  String get profilePrivacyPurposeBody;

  /// No description provided for @profilePrivacyStorageTitle.
  ///
  /// In pl, this message translates to:
  /// **'3. Przechowywanie i zdjęcia'**
  String get profilePrivacyStorageTitle;

  /// No description provided for @profilePrivacyStorageBody.
  ///
  /// In pl, this message translates to:
  /// **'Dane przechowujemy w usłudze Supabase. Zdjęcia ogłoszeń są publiczne i dostępne pod adresem URL, dlatego nie umieszczaj na nich danych osobowych. Ogłoszenia i wiadomości przechowujemy do momentu ich usunięcia lub usunięcia konta.'**
  String get profilePrivacyStorageBody;

  /// No description provided for @profilePrivacySharingTitle.
  ///
  /// In pl, this message translates to:
  /// **'4. Udostępnianie danych'**
  String get profilePrivacySharingTitle;

  /// No description provided for @profilePrivacySharingBody.
  ///
  /// In pl, this message translates to:
  /// **'Nie sprzedajemy danych. Korzystamy z dostawcy infrastruktury (Supabase). Dane mogą być ujawnione, gdy wymaga tego prawo.'**
  String get profilePrivacySharingBody;

  /// No description provided for @profilePrivacyRightsTitle.
  ///
  /// In pl, this message translates to:
  /// **'5. Twoje prawa'**
  String get profilePrivacyRightsTitle;

  /// No description provided for @profilePrivacyRightsBody.
  ///
  /// In pl, this message translates to:
  /// **'Możesz edytować dane w profilu, usunąć ogłoszenia oraz usunąć konto w aplikacji. Masz prawo dostępu, poprawiania i usunięcia danych; w sprawach prywatności skontaktuj się z autorką aplikacji.'**
  String get profilePrivacyRightsBody;

  /// No description provided for @profilePrivacySecurityTitle.
  ///
  /// In pl, this message translates to:
  /// **'6. Bezpieczeństwo i zmiany'**
  String get profilePrivacySecurityTitle;

  /// No description provided for @profilePrivacySecurityBody.
  ///
  /// In pl, this message translates to:
  /// **'Stosujemy środki techniczne i organizacyjne chroniące dane, ale żadna transmisja w internecie nie jest w pełni bezpieczna. Politykę możemy aktualizować wraz z rozwojem aplikacji; o istotnych zmianach poinformujemy w aplikacji.'**
  String get profilePrivacySecurityBody;

  /// No description provided for @savedSearchesTitle.
  ///
  /// In pl, this message translates to:
  /// **'Obserwowane wyszukiwania'**
  String get savedSearchesTitle;

  /// No description provided for @savedSearchesSaveCurrent.
  ///
  /// In pl, this message translates to:
  /// **'Zapisz bieżące wyszukiwanie'**
  String get savedSearchesSaveCurrent;

  /// No description provided for @savedSearchesEmpty.
  ///
  /// In pl, this message translates to:
  /// **'Nie obserwujesz jeszcze żadnych wyszukiwań.'**
  String get savedSearchesEmpty;

  /// No description provided for @savedSearchesAllListings.
  ///
  /// In pl, this message translates to:
  /// **'Wszystkie ogłoszenia'**
  String get savedSearchesAllListings;

  /// No description provided for @savedSearchesDeleteTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Usuń wyszukiwanie'**
  String get savedSearchesDeleteTooltip;

  /// No description provided for @savedSearchesSavedSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Wyszukiwanie zostało zapisane.'**
  String get savedSearchesSavedSnackbar;

  /// No description provided for @savedSearchesRemovedSnackbar.
  ///
  /// In pl, this message translates to:
  /// **'Wyszukiwanie zostało usunięte.'**
  String get savedSearchesRemovedSnackbar;

  /// No description provided for @savedSearchesFiltersCount.
  ///
  /// In pl, this message translates to:
  /// **'{count, plural, one{# filtr} few{# filtry} many{# filtrów} other{# filtra}}'**
  String savedSearchesFiltersCount(int count);

  /// No description provided for @notificationsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Powiadomienia'**
  String get notificationsTitle;

  /// No description provided for @notificationsEmpty.
  ///
  /// In pl, this message translates to:
  /// **'Nie masz jeszcze powiadomień.'**
  String get notificationsEmpty;

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In pl, this message translates to:
  /// **'Oznacz wszystkie jako przeczytane'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsNewMessageTitle.
  ///
  /// In pl, this message translates to:
  /// **'Nowa wiadomość'**
  String get notificationsNewMessageTitle;

  /// No description provided for @notificationsNewMessageBody.
  ///
  /// In pl, this message translates to:
  /// **'Nowa wiadomość w sprawie „{listing}”.'**
  String notificationsNewMessageBody(String listing);

  /// No description provided for @notificationsListingMatchTitle.
  ///
  /// In pl, this message translates to:
  /// **'Nowe ogłoszenie dla Ciebie'**
  String get notificationsListingMatchTitle;

  /// No description provided for @notificationsListingMatchBody.
  ///
  /// In pl, this message translates to:
  /// **'„{listing}” pasuje do obserwowanego wyszukiwania „{search}”.'**
  String notificationsListingMatchBody(String listing, String search);

  /// No description provided for @notificationsListingWatchedTitle.
  ///
  /// In pl, this message translates to:
  /// **'Nowe dodanie do obserwowanych'**
  String get notificationsListingWatchedTitle;

  /// No description provided for @notificationsListingWatchedBody.
  ///
  /// In pl, this message translates to:
  /// **'Ktoś dodał Twoje ogłoszenie „{listing}” do obserwowanych.'**
  String notificationsListingWatchedBody(String listing);

  /// No description provided for @notificationsReservationTitle.
  ///
  /// In pl, this message translates to:
  /// **'Nowa prośba o rezerwację'**
  String get notificationsReservationTitle;

  /// No description provided for @notificationsBroadcastTitle.
  ///
  /// In pl, this message translates to:
  /// **'Wiadomość od twórcy aplikacji'**
  String get notificationsBroadcastTitle;

  /// No description provided for @notificationsReservationBody.
  ///
  /// In pl, this message translates to:
  /// **'Twoje ogłoszenie „{listing}” — {name} prosi o rezerwację.'**
  String notificationsReservationBody(String listing, String name);

  /// No description provided for @notificationsReservationAcceptedTitle.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacja potwierdzona'**
  String get notificationsReservationAcceptedTitle;

  /// No description provided for @notificationsReservationAcceptedBody.
  ///
  /// In pl, this message translates to:
  /// **'Twoja rezerwacja „{listing}” została potwierdzona przez {name}.'**
  String notificationsReservationAcceptedBody(String listing, String name);

  /// No description provided for @notificationsReservationRejectedTitle.
  ///
  /// In pl, this message translates to:
  /// **'Rezerwacja odrzucona'**
  String get notificationsReservationRejectedTitle;

  /// No description provided for @notificationsReservationRejectedBody.
  ///
  /// In pl, this message translates to:
  /// **'Twoja rezerwacja „{listing}” została odrzucona.'**
  String notificationsReservationRejectedBody(String listing);

  /// No description provided for @notificationsReservationUnknownName.
  ///
  /// In pl, this message translates to:
  /// **'ktoś'**
  String get notificationsReservationUnknownName;

  /// No description provided for @notificationsSettingsTitle.
  ///
  /// In pl, this message translates to:
  /// **'Powiadomienia'**
  String get notificationsSettingsTitle;

  /// No description provided for @notificationsSettingsDescription.
  ///
  /// In pl, this message translates to:
  /// **'Wybierz, jak chcesz otrzymywać powiadomienia.'**
  String get notificationsSettingsDescription;

  /// No description provided for @notificationsMessagesLabel.
  ///
  /// In pl, this message translates to:
  /// **'Nowe wiadomości'**
  String get notificationsMessagesLabel;

  /// No description provided for @notificationsListingsLabel.
  ///
  /// In pl, this message translates to:
  /// **'Nowe ogłoszenia z obserwowanych wyszukiwań'**
  String get notificationsListingsLabel;

  /// No description provided for @notificationsWatchedLabel.
  ///
  /// In pl, this message translates to:
  /// **'Nowe dodania do obserwowanych'**
  String get notificationsWatchedLabel;

  /// No description provided for @notificationsReservationsLabel.
  ///
  /// In pl, this message translates to:
  /// **'Nowe rezerwacje'**
  String get notificationsReservationsLabel;

  /// No description provided for @reportDialogTitleListing.
  ///
  /// In pl, this message translates to:
  /// **'Zgłoś ogłoszenie'**
  String get reportDialogTitleListing;

  /// No description provided for @reportDialogTitleUser.
  ///
  /// In pl, this message translates to:
  /// **'Zgłoś użytkownika'**
  String get reportDialogTitleUser;

  /// No description provided for @reportDialogTitleMessage.
  ///
  /// In pl, this message translates to:
  /// **'Zgłoś wiadomość'**
  String get reportDialogTitleMessage;

  /// No description provided for @reportReasonLabel.
  ///
  /// In pl, this message translates to:
  /// **'Powód'**
  String get reportReasonLabel;

  /// No description provided for @reportReasonSpam.
  ///
  /// In pl, this message translates to:
  /// **'Spam'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonProhibited.
  ///
  /// In pl, this message translates to:
  /// **'Zabroniony przedmiot'**
  String get reportReasonProhibited;

  /// No description provided for @reportReasonFraud.
  ///
  /// In pl, this message translates to:
  /// **'Oszustwo'**
  String get reportReasonFraud;

  /// No description provided for @reportReasonOffensive.
  ///
  /// In pl, this message translates to:
  /// **'Nieodpowiednie treści'**
  String get reportReasonOffensive;

  /// No description provided for @reportReasonOther.
  ///
  /// In pl, this message translates to:
  /// **'Inny powód'**
  String get reportReasonOther;

  /// No description provided for @reportDetailsLabel.
  ///
  /// In pl, this message translates to:
  /// **'Szczegóły (opcjonalnie)'**
  String get reportDetailsLabel;

  /// No description provided for @reportDetailsHint.
  ///
  /// In pl, this message translates to:
  /// **'Opisz, co jest nie tak'**
  String get reportDetailsHint;

  /// No description provided for @reportSubmitButton.
  ///
  /// In pl, this message translates to:
  /// **'Wyślij zgłoszenie'**
  String get reportSubmitButton;

  /// No description provided for @reportSuccess.
  ///
  /// In pl, this message translates to:
  /// **'Dziękujemy, zgłoszenie zostało wysłane.'**
  String get reportSuccess;

  /// No description provided for @listingShareTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Udostępnij'**
  String get listingShareTooltip;

  /// No description provided for @listingMoreActionsTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Więcej opcji'**
  String get listingMoreActionsTooltip;

  /// No description provided for @listingReportAction.
  ///
  /// In pl, this message translates to:
  /// **'Zgłoś ogłoszenie'**
  String get listingReportAction;

  /// No description provided for @chatThreadActionsTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Opcje rozmowy'**
  String get chatThreadActionsTooltip;

  /// No description provided for @chatReportPeerAction.
  ///
  /// In pl, this message translates to:
  /// **'Zgłoś użytkownika'**
  String get chatReportPeerAction;

  /// No description provided for @chatBlockPeerAction.
  ///
  /// In pl, this message translates to:
  /// **'Zablokuj'**
  String get chatBlockPeerAction;

  /// No description provided for @chatUnblockPeerAction.
  ///
  /// In pl, this message translates to:
  /// **'Odblokuj'**
  String get chatUnblockPeerAction;

  /// No description provided for @chatBlockConfirmTitle.
  ///
  /// In pl, this message translates to:
  /// **'Zablokować użytkownika?'**
  String get chatBlockConfirmTitle;

  /// No description provided for @chatBlockConfirmBody.
  ///
  /// In pl, this message translates to:
  /// **'Ta osoba nie będzie mogła wysyłać Ci wiadomości.'**
  String get chatBlockConfirmBody;

  /// No description provided for @chatBlockConfirmButton.
  ///
  /// In pl, this message translates to:
  /// **'Zablokuj'**
  String get chatBlockConfirmButton;

  /// No description provided for @chatBlockSuccess.
  ///
  /// In pl, this message translates to:
  /// **'Użytkownik zablokowany.'**
  String get chatBlockSuccess;

  /// No description provided for @chatUnblockSuccess.
  ///
  /// In pl, this message translates to:
  /// **'Użytkownik odblokowany.'**
  String get chatUnblockSuccess;

  /// No description provided for @chatDeleteConversationAction.
  ///
  /// In pl, this message translates to:
  /// **'Usuń rozmowę'**
  String get chatDeleteConversationAction;

  /// No description provided for @chatDeleteConversationConfirmTitle.
  ///
  /// In pl, this message translates to:
  /// **'Usunąć rozmowę?'**
  String get chatDeleteConversationConfirmTitle;

  /// No description provided for @chatDeleteConversationConfirmBody.
  ///
  /// In pl, this message translates to:
  /// **'Rozmowa zniknie z Twojej listy. Druga osoba nadal widzi wiadomości.'**
  String get chatDeleteConversationConfirmBody;

  /// No description provided for @chatDeleteConversationConfirmButton.
  ///
  /// In pl, this message translates to:
  /// **'Usuń'**
  String get chatDeleteConversationConfirmButton;

  /// No description provided for @chatDeleteConversationSuccess.
  ///
  /// In pl, this message translates to:
  /// **'Rozmowa usunięta.'**
  String get chatDeleteConversationSuccess;

  /// No description provided for @chatAttachPhotoTooltip.
  ///
  /// In pl, this message translates to:
  /// **'Dodaj zdjęcie'**
  String get chatAttachPhotoTooltip;

  /// No description provided for @chatAttachmentUploadFailed.
  ///
  /// In pl, this message translates to:
  /// **'Nie udało się wysłać zdjęcia.'**
  String get chatAttachmentUploadFailed;

  /// No description provided for @chatPhotoMessageLabel.
  ///
  /// In pl, this message translates to:
  /// **'Zdjęcie'**
  String get chatPhotoMessageLabel;

  /// No description provided for @errorMessageBlocked.
  ///
  /// In pl, this message translates to:
  /// **'Nie możesz wysłać wiadomości do tego użytkownika.'**
  String get errorMessageBlocked;

  /// No description provided for @onboardingSkip.
  ///
  /// In pl, this message translates to:
  /// **'Pomiń'**
  String get onboardingSkip;

  /// No description provided for @onboardingNext.
  ///
  /// In pl, this message translates to:
  /// **'Dalej'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In pl, this message translates to:
  /// **'Zaczynamy'**
  String get onboardingStart;

  /// No description provided for @onboardingSlide1Title.
  ///
  /// In pl, this message translates to:
  /// **'Kupuj i sprzedawaj lokalnie'**
  String get onboardingSlide1Title;

  /// No description provided for @onboardingSlide1Body.
  ///
  /// In pl, this message translates to:
  /// **'Znajdź rzeczy dla dzieci w swojej dzielnicy i sprzedaj to, czego już nie potrzebujesz - bez wysyłki i kurierów.'**
  String get onboardingSlide1Body;

  /// No description provided for @onboardingSlide2Title.
  ///
  /// In pl, this message translates to:
  /// **'Oddawaj to, z czego dzieci wyrosły'**
  String get onboardingSlide2Title;

  /// No description provided for @onboardingSlide2Body.
  ///
  /// In pl, this message translates to:
  /// **'Znajdź dom dla ubrań, zabawek i sprzętu, zamiast trzymać je w szafie.'**
  String get onboardingSlide2Body;

  /// No description provided for @onboardingSlide3Title.
  ///
  /// In pl, this message translates to:
  /// **'Wszystko dla rodziny w jednym miejscu'**
  String get onboardingSlide3Title;

  /// No description provided for @onboardingSlide3Body.
  ///
  /// In pl, this message translates to:
  /// **'Kupuj, sprzedawaj i oddawaj rzeczy dla dzieci w swojej dzielnicy. Dodawaj ogłoszenia i kontaktuj się z Mamami z Lublina.'**
  String get onboardingSlide3Body;

  /// No description provided for @onboardingSlide4Title.
  ///
  /// In pl, this message translates to:
  /// **'Bądź na bieżąco'**
  String get onboardingSlide4Title;

  /// No description provided for @onboardingSlide4Body.
  ///
  /// In pl, this message translates to:
  /// **'Obserwuj wyszukiwania i dostawaj powiadomienia, gdy pojawi się coś dla Ciebie.'**
  String get onboardingSlide4Body;

  /// No description provided for @listingSubcategoryPolishOnlyNote.
  ///
  /// In pl, this message translates to:
  /// **'Nazwy podkategorii są na razie dostępne tylko po polsku.'**
  String get listingSubcategoryPolishOnlyNote;

  /// No description provided for @listingReservationActiveNotice.
  ///
  /// In pl, this message translates to:
  /// **'Przedmiot jest zarezerwowany do {time}. Kupno i odbiór będą dostępne po zakończeniu rezerwacji.'**
  String listingReservationActiveNotice(String time);

  /// No description provided for @listingReservationPendingNotice.
  ///
  /// In pl, this message translates to:
  /// **'Twoja prośba o rezerwację czeka na potwierdzenie sprzedającego.'**
  String get listingReservationPendingNotice;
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
