// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get localizationBootstrap =>
      'Lokalizacja aplikacji jest skonfigurowana.';

  @override
  String get errorInvalidCredentials => 'NieprawidĹ‚owy email lub hasĹ‚o.';

  @override
  String get errorAnonymousAuthDisabled =>
      'Logowanie jako goĹ›Ä‡ jest obecnie wyĹ‚Ä…czone.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Ten adres e-mail jest juĹĽ zarejestrowany.';

  @override
  String get errorEmail => 'SprawdĹş adres email i sprĂłbuj ponownie.';

  @override
  String get errorPassword => 'SprawdĹş hasĹ‚o i sprĂłbuj ponownie.';

  @override
  String get errorPasswordResetCodeRequired =>
      'Wpisz kod resetu z wiadomoĹ›ci email.';

  @override
  String get errorPasswordResetCodeInvalid =>
      'Kod resetu jest nieprawidĹ‚owy. SprawdĹş go i sprĂłbuj ponownie.';

  @override
  String get errorPasswordResetCodeExpired =>
      'Kod resetu wygasĹ‚. PoproĹ› o nowy i sprĂłbuj ponownie.';

  @override
  String get errorPasswordTooShort =>
      'UĹĽyj hasĹ‚a o dĹ‚ugoĹ›ci co najmniej 6 znakĂłw.';

  @override
  String get errorPasswordsDoNotMatch => 'HasĹ‚a nie sÄ… takie same.';

  @override
  String get errorNetwork => 'Problem z poĹ‚Ä…czeniem. SprĂłbuj ponownie.';

  @override
  String get errorPurchase =>
      'Nie udaĹ‚o siÄ™ dokoĹ„czyÄ‡ zakupu. SprĂłbuj ponownie.';

  @override
  String get errorPurchaseRestoreFailed =>
      'Nie udaĹ‚o siÄ™ przywrĂłciÄ‡ zakupĂłw. SprĂłbuj ponownie.';

  @override
  String get errorPurchaseIdentityNotReady =>
      'Nie udaĹ‚o siÄ™ zweryfikowaÄ‡ Twojego konta do zakupĂłw. SprĂłbuj ponownie.';

  @override
  String get errorDeleteAccountSetupRequired =>
      'Delete account wymaga jeszcze dokoĹ„czenia setupu w Supabase.';

  @override
  String get errorDeleteAccountFailed =>
      'Nie udaĹ‚o siÄ™ usunÄ…Ä‡ konta. SprĂłbuj ponownie.';

  @override
  String get errorSharedUsersSetupRequired =>
      'Brakuje tabeli shared_users albo jej schema nie zgadza siÄ™ z template.';

  @override
  String get errorDeleteAccountNotImplemented =>
      'Usuwanie konta nie jest jeszcze gotowe.';

  @override
  String get errorUnknown => 'WystÄ…piĹ‚ nieoczekiwany bĹ‚Ä…d.';

  @override
  String errorWithKey(Object errorKey) {
    return 'WystÄ…piĹ‚ bĹ‚Ä…d: $errorKey';
  }

  @override
  String get guestDisplayName => 'GoĹ›Ä‡';

  @override
  String get registeredUserDisplayName => 'UĹĽytkownik';

  @override
  String get loadingLabel => 'Ĺadowanie...';

  @override
  String get sessionErrorTitle => 'BĹ‚Ä…d sesji';

  @override
  String get accountTypeGuest => 'goĹ›Ä‡';

  @override
  String get accountTypeRegistered => 'zalogowany';

  @override
  String get commonYes => 'tak';

  @override
  String get commonNo => 'nie';

  @override
  String get limitAccessGuest => 'goĹ›Ä‡';

  @override
  String get limitAccessRegistered => 'zarejestrowany';

  @override
  String get limitAccessPro => 'Pro';

  @override
  String get homeTitle => 'Start';

  @override
  String get homePlaceholderAppBarTitle => 'Home';

  @override
  String get homePlaceholderTitle => 'Home Screen';

  @override
  String get homePlaceholderBody => 'Tutaj bÄ™dziesz pracowaÄ‡ w kroku home.';

  @override
  String homePlaceholderStatus(Object value) {
    return 'Status: $value';
  }

  @override
  String get freeLabel => 'Free';

  @override
  String get upgradeToProButtonLabel => 'Upgrade to Pro';

  @override
  String get proActiveButtonLabel => 'Pro aktywne';

  @override
  String get homeRevenueCatKeysMissingBody =>
      'Dodaj klucze RevenueCat do config/api-keys.json i uruchom aplikacjÄ™ ponownie, zanim przetestujesz paywall.';

  @override
  String get currentSessionTitle => 'Aktualna sesja';

  @override
  String sessionUserId(Object value) {
    return 'ID uĹĽytkownika: $value';
  }

  @override
  String sessionAccountType(Object value) {
    return 'Typ konta: $value';
  }

  @override
  String sessionPro(Object value) {
    return 'Pro: $value';
  }

  @override
  String sessionEmail(Object value) {
    return 'E-mail: $value';
  }

  @override
  String sessionDisplayNameValue(Object value) {
    return 'Nazwa wyĹ›wietlana: $value';
  }

  @override
  String sessionFirstName(Object value) {
    return 'ImiÄ™: $value';
  }

  @override
  String get developerToolsTitle => 'NarzÄ™dzia deweloperskie';

  @override
  String get retryButtonLabel => 'SprĂłbuj ponownie';

  @override
  String get welcomeTitle => 'Witaj';

  @override
  String get welcomeBody =>
      'Kontynuuj jako goĹ›Ä‡ albo zaloguj siÄ™ na istniejÄ…ce konto.';

  @override
  String get continueAsGuestButtonLabel => 'Kontynuuj jako goĹ›Ä‡';

  @override
  String get loginButtonLabel => 'Zaloguj siÄ™';

  @override
  String get loginScreenTitle => 'Logowanie';

  @override
  String get loginExistingAccountTitle => 'Zaloguj siÄ™ na istniejÄ…ce konto';

  @override
  String get loginExistingAccountBody =>
      'UĹĽyj adresu e-mail i hasĹ‚a, aby przeĹ‚Ä…czyÄ‡ siÄ™ na istniejÄ…ce konto.';

  @override
  String get emailFieldLabel => 'E-mail';

  @override
  String get passwordFieldLabel => 'HasĹ‚o';

  @override
  String get forgotPasswordButtonLabel => 'Nie pamiÄ™tasz hasĹ‚a?';

  @override
  String get forgotPasswordScreenTitle => 'Reset hasĹ‚a';

  @override
  String get forgotPasswordTitle => 'Zresetuj hasĹ‚o';

  @override
  String get forgotPasswordBody =>
      'Wpisz adres e-mail, a wyĹ›lemy Ci kod resetu hasĹ‚a.';

  @override
  String get sendResetCodeButtonLabel => 'WyĹ›lij kod';

  @override
  String get resetPasswordScreenTitle => 'Ustaw nowe hasĹ‚o';

  @override
  String get resetPasswordTitle => 'Wpisz kod resetu';

  @override
  String resetPasswordBody(Object email) {
    return 'WysĹ‚aliĹ›my kod resetu na adres $email. Wpisz go poniĹĽej i ustaw nowe hasĹ‚o.';
  }

  @override
  String get resetCodeFieldLabel => 'Kod resetu';

  @override
  String get confirmPasswordFieldLabel => 'PotwierdĹş nowe hasĹ‚o';

  @override
  String get resetPasswordButtonLabel => 'ZmieĹ„ hasĹ‚o';

  @override
  String get passwordResetSuccessSnackbar => 'HasĹ‚o zostaĹ‚o zmienione';

  @override
  String get switchAccountWarningTitle => 'PrzeĹ‚Ä…czasz konto';

  @override
  String get switchAccountWarningBody =>
      'Logowanie w tym miejscu przeĹ‚Ä…czy CiÄ™ z obecnego konta goĹ›cia na inne konto. Dane goĹ›cia i Pro nie Ĺ‚Ä…czÄ… siÄ™ automatycznie.';

  @override
  String get passwordResetGuestWarningTitle => 'PrzeĹ‚Ä…czasz konto';

  @override
  String get passwordResetGuestWarningBody =>
      'DokoĹ„czenie resetu hasĹ‚a przeĹ‚Ä…czy CiÄ™ z obecnego konta goĹ›cia na konto powiÄ…zane z tym adresem e-mail. Dane goĹ›cia i Pro nie Ĺ‚Ä…czÄ… siÄ™ automatycznie.';

  @override
  String get registerScreenTitle => 'Rejestracja';

  @override
  String get secureGuestAccountTitle => 'Zabezpiecz to konto goĹ›cia';

  @override
  String get secureGuestAccountBody =>
      'To zachowa Twoje obecne dane i poĹ‚Ä…czy to konto goĹ›cia z adresem e-mail oraz hasĹ‚em.';

  @override
  String get registerButtonLabel => 'Zarejestruj siÄ™';

  @override
  String get registerLoginInsteadHint =>
      'MoĹĽesz zamiast tego zalogowaÄ‡ siÄ™ na to konto. Logowanie przeĹ‚Ä…czy CiÄ™ z obecnego konta goĹ›cia â€” dane goĹ›cia i Pro nie Ĺ‚Ä…czÄ… siÄ™ automatycznie.';

  @override
  String get registerLoginInsteadButtonLabel => 'Zaloguj siÄ™ na to konto';

  @override
  String get profileSavedSnackbar => 'Profil zapisany';

  @override
  String get proEnabledSnackbar => 'Pro aktywowane';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileLanguageSectionTitle => 'JÄ™zyk aplikacji';

  @override
  String get profileLanguageSectionDescription =>
      'Wybierz, czy aplikacja ma uĹĽywaÄ‡ jÄ™zyka urzÄ…dzenia, polskiego czy angielskiego.';

  @override
  String get firstNameFieldLabel => 'ImiÄ™';

  @override
  String get editProfileTitle => 'Edytuj profil';

  @override
  String get profileEditButtonLabel => 'Edytuj profil';

  @override
  String get personalDataSectionTitle => 'Dane osobowe';

  @override
  String get lastNameFieldLabel => 'Nazwisko';

  @override
  String get districtFieldLabel => 'Dzielnica';

  @override
  String get phoneFieldLabel => 'Telefon';

  @override
  String get childrenFieldLabel => 'Dzieci';

  @override
  String get childrenFieldHint => 'Np. Gabrysia 1 rok, AntoĹ› 5 lat';

  @override
  String get avatarFieldLabel => 'Avatar';

  @override
  String get avatarFieldHint => 'Wybierz awatar';

  @override
  String get saveProfileButtonLabel => 'Zapisz profil';

  @override
  String get profileNotProvided => 'Nie podano';

  @override
  String get profileEmailReadOnlyHint =>
      'Adres e-mail pochodzi z konta i nie moĹĽna go tutaj zmieniÄ‡.';

  @override
  String get errorProfileSessionMissing =>
      'Nie znaleziono aktywnej sesji. Zaloguj siÄ™ ponownie.';

  @override
  String get languageOptionSystem => 'Automatyczny';

  @override
  String get languageOptionSystemDescription =>
      'UĹĽywa jÄ™zyka urzÄ…dzenia. Dla nieobsĹ‚ugiwanych jÄ™zykĂłw aplikacja wraca do English.';

  @override
  String get languageOptionPolish => 'Polski';

  @override
  String get languageOptionEnglish => 'English';

  @override
  String get saveFirstNameButtonLabel => 'Zapisz imiÄ™';

  @override
  String get accountSecuredSnackbar => 'Konto zabezpieczone';

  @override
  String get logoutButtonLabel => 'Wyloguj siÄ™';

  @override
  String get buyProButtonLabel => 'Kup Pro';

  @override
  String get restorePurchasesButtonLabel => 'PrzywrĂłÄ‡ zakupy';

  @override
  String get purchasesRestoredSnackbar => 'Zakupy przywrĂłcone';

  @override
  String get proPlaceholderTitle => 'Zakupy Pro nie sÄ… jeszcze podĹ‚Ä…czone';

  @override
  String get proPlaceholderBodyProfile =>
      'Template ma juĹĽ przygotowany flow upgrade do Pro w UI, ale prawdziwy paywall RevenueCat trzeba jeszcze podĹ‚Ä…czyÄ‡ w etapie konfiguracji RevenueCat.';

  @override
  String get deleteAccountButtonLabel => 'UsuĹ„ konto';

  @override
  String get discardChangesTitle => 'OdrzuciÄ‡ zmiany?';

  @override
  String get discardChangesBody =>
      'Masz niezapisane zmiany. JeĹ›li wyjdziesz teraz, zostanÄ… utracone.';

  @override
  String get stayButtonLabel => 'ZostaĹ„';

  @override
  String get discardButtonLabel => 'OdrzuÄ‡';

  @override
  String get closeButtonLabel => 'Zamknij';

  @override
  String get protectProBannerTitle => 'Zabezpiecz dostÄ™p do Pro';

  @override
  String get protectProBannerBody =>
      'To konto goĹ›cia ma juĹĽ Pro. Zarejestruj to konto, aby nie straciÄ‡ dostÄ™pu w przyszĹ‚oĹ›ci.';

  @override
  String get developerDiagnosticsTitle => 'Diagnostyka tylko dla debug';

  @override
  String get developerDiagnosticsBody =>
      'UĹĽyj tego ekranu, aby sprawdziÄ‡ lokalnÄ… konfiguracjÄ™ aplikacji i status integracji.';

  @override
  String get revenueCatDisconnectedTitle => 'RevenueCat nie jest podĹ‚Ä…czony';

  @override
  String get revenueCatDisconnectedBody =>
      'Dodaj klucze RevenueCat do config/api-keys.json, gdy bÄ™dziesz gotowy testowaÄ‡ subskrypcje.';

  @override
  String get revenueCatDebugMissingTestStoreTitle =>
      'Brakuje klucza Test Store';

  @override
  String get revenueCatDebugMissingTestStoreBody =>
      'Buildy debug uĹĽywajÄ… klucza RevenueCat Test Store. Dodaj REVENUECAT_TEST_STORE_API_KEY do config/api-keys.json i uruchom aplikacjÄ™ ponownie.';

  @override
  String get sessionSectionTitle => 'Sesja';

  @override
  String get loggedInLabel => 'Zalogowany';

  @override
  String get anonymousLabel => 'Anonimowy';

  @override
  String get limitAccessLabel => 'DostÄ™p do limitĂłw';

  @override
  String get proLabel => 'Pro';

  @override
  String get userIdLabel => 'ID uĹĽytkownika';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get displayNameLabel => 'Nazwa wyĹ›wietlana';

  @override
  String get supabaseSectionTitle => 'Supabase';

  @override
  String get keysConfiguredLabel => 'Klucze skonfigurowane';

  @override
  String get supabaseUrlLabel => 'Supabase URL';

  @override
  String get revenueCatSectionTitle => 'RevenueCat';

  @override
  String get supportedPlatformLabel => 'Wspierana platforma';

  @override
  String get platformKeyConfiguredLabel => 'Klucz platformy skonfigurowany';

  @override
  String get testStoreKeyConfiguredLabel => 'Klucz Test Store skonfigurowany';

  @override
  String get sdkActiveLabel => 'SDK aktywne';

  @override
  String get activeKeyTypeLabel => 'Typ aktywnego klucza';

  @override
  String get activeSdkKeyLabel => 'Aktywny klucz SDK';

  @override
  String get activeKeyTypeMissing => 'Brak';

  @override
  String get activeKeyTypeTestStore => 'Test Store';

  @override
  String get activeKeyTypeAppStore => 'App Store';

  @override
  String get activeKeyTypeGooglePlay => 'Google Play';

  @override
  String get proSourceLabel => 'ĹąrĂłdĹ‚o Pro';

  @override
  String get proSourceRevenueCat => 'RevenueCat';

  @override
  String get proSourceDeveloperOverride => 'Developer override';

  @override
  String get missingValueLabel => 'brak';

  @override
  String get debugForceProTitle => 'Debug: wymuĹ› status Pro';

  @override
  String get debugForceProSubtitle =>
      'DziaĹ‚a tylko bez aktywnego RevenueCat i tylko w debugowym narzÄ™dziu.';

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
      'PoĹ‚Ä…cz `Supabase MCP` z moim projektem Supabase i uzupeĹ‚nij `config/api-keys.json` wartoĹ›ciami `SUPABASE_URL` oraz `SUPABASE_PUBLISHABLE_KEY`.';

  @override
  String get missingSupabaseTitle => 'Brakuje kluczy Supabase';

  @override
  String get missingSupabaseBody =>
      'Dodaj klucze Supabase do pliku konfiguracyjnego i uruchom aplikacjÄ™ ponownie.';

  @override
  String get missingSupabaseFileLabel => 'UzupeĹ‚nij ten plik';

  @override
  String get missingSupabaseFilePath => 'config/api-keys.json';

  @override
  String get missingSupabaseStep1Title => 'Krok 1: zainstaluj `Supabase MCP`';

  @override
  String get missingSupabaseStep1Body =>
      'Najpierw dodaj `Supabase MCP` do swojego agenta AI.';

  @override
  String get missingSupabaseStep2Title => 'Krok 2: wklej ten prompt agentowi';

  @override
  String get copyPromptButtonLabel => 'Kopiuj prompt';

  @override
  String get promptCopiedSnackbar => 'Prompt skopiowany';

  @override
  String get missingSupabaseStep3Title =>
      'Krok 3: zamknij i otwĂłrz aplikacjÄ™ ponownie';

  @override
  String get missingSupabaseStep3Body =>
      'Gdy agent uzupeĹ‚ni plik z kluczami, zamknij aplikacjÄ™ i uruchom jÄ… jeszcze raz.';

  @override
  String get sharedUsersAgentPrompt =>
      'Uruchom plik komendy `docs/commands/04_supabase/08_supabase-shared-users-setup.md` i doprowadĹş tabelÄ™ `shared_users` do minimalnej zgodnoĹ›ci z tym projektem uĹĽywajÄ…c `Supabase MCP`.';

  @override
  String get sharedUsersSetupTitle =>
      'Brakuje tabeli `shared_users` w Supabase';

  @override
  String get sharedUsersSetupBody =>
      'Aplikacja nie moĹĽe wczytaÄ‡ dodatkowych danych uĹĽytkownikĂłw (takich jak np. imiÄ™), bo tabela `shared_users` nie istnieje albo jej struktura nie zgadza siÄ™ z zaĹ‚oĹĽeniami minimalnymi.';

  @override
  String get sharedUsersGuideLabel => 'Skorzystaj z gotowej instrukcji:';

  @override
  String get sharedUsersGuideFile =>
      'docs/commands/04_supabase/08_supabase-shared-users-setup.md';

  @override
  String get sharedUsersAiPromptTitle => 'Wklej ten prompt agentowi AI';

  @override
  String get sharedUsersAiHelpBody =>
      'JeĹĽeli TwĂłj agent AI ma dostÄ™p do Supabase MCP, ustawi wszystko wg. przygotowanej instrukcji za Ciebie autmatycznie.';

  @override
  String get deleteAccountConfirmationTitle => 'UsuĹ„ konto';

  @override
  String get deleteAccountPermanentWarning =>
      'Twoje konto zostanie trwale usuniÄ™te wraz ze wszystkimi danymi. Tej operacji nie moĹĽna cofnÄ…Ä‡.';

  @override
  String get deleteAccountOtherAppsWarning =>
      'Stracisz rĂłwnieĹĽ dostÄ™p do nastÄ™pujÄ…cych aplikacji:';

  @override
  String get deleteAccountAppsCheckFailed =>
      'Nie udaĹ‚o siÄ™ sprawdziÄ‡, ktĂłre inne aplikacje uĹĽywajÄ… tego konta. UsuniÄ™cie nadal skasuje wspĂłlne konto Supabase i moĹĽe wpĹ‚ynÄ…Ä‡ na inne aplikacje tego developera.';

  @override
  String get deleteAccountCheckboxLabel =>
      'Rozumiem, ĹĽe dane we wszystkich aplikacjach zostanÄ… usuniÄ™te';

  @override
  String get deleteAccountCheckboxLabelSimple =>
      'Rozumiem, ĹĽe ta operacja jest nieodwracalna';

  @override
  String get deleteAccountSuccessSnackbar => 'Konto usuniÄ™te';

  @override
  String get deleteAccountConfirmButton => 'UsuĹ„ moje konto';

  @override
  String get reviewDebugDialogTitle => 'Debug: proĹ›ba o ocenÄ™';

  @override
  String get reviewDebugDialogBody =>
      'Build produkcyjny sprĂłbowaĹ‚by teraz pokazaÄ‡ natywnÄ… proĹ›bÄ™ o ocenÄ™ aplikacji.';

  @override
  String get reviewDebugDialogOkButtonLabel => 'OK';

  @override
  String get connectivityLabel => 'Internet';

  @override
  String get connectivityStatusConnected => 'poĹ‚Ä…czony';

  @override
  String get connectivityStatusDisconnected => 'brak poĹ‚Ä…czenia';

  @override
  String get connectivityStatusChecking => 'sprawdzanie...';

  @override
  String get connectivityOfflineBanner => 'Brak poĹ‚Ä…czenia z internetem';

  @override
  String get homeCategorySalesPlatform => 'Platforma SprzedaĹĽowa';

  @override
  String get homeCategoryAttractions => 'Atrakcje';

  @override
  String get homeCategoryEvents => 'Wydarzenia';

  @override
  String get homeCategoryEducation => 'Edukacja';

  @override
  String get homeCategoryStationaryShops => 'Sklepy Stacjonarne';

  @override
  String get homeCategoryChatter => 'Pogaduchy';

  @override
  String get homeCategoryHealthcare => 'Opieka Zdrowotna';

  @override
  String get homeCategoryTutoring => 'Korepetycje';

  @override
  String get homeCategoryExtracurricular => 'ZajÄ™cia Dodatkowe';

  @override
  String get homeCategoryNannies => 'Nianie';

  @override
  String get homeSellDialogTitle => 'Platforma SprzedaĹĽowa';

  @override
  String get homeSellDialogChooseOption => 'Wybierz opcjÄ™:';

  @override
  String get homeSellOptionSell => 'Sprzedam';

  @override
  String get homeSellOptionSellDescription => 'Opublikuj ofertÄ™ sprzedaĹĽy';

  @override
  String get homeSellOptionGive => 'Oddam';

  @override
  String get homeSellOptionGiveDescription => 'Oddaj rzecz za darmo';

  @override
  String get homeSellOptionBuy => 'KupiÄ™';

  @override
  String get homeSellOptionBuyDescription => 'Szukam rzeczy do kupienia';

  @override
  String get homeSellDialogClose => 'Zamknij';

  @override
  String get myListingsTitle => 'Twoje ogĹ‚oszenia';

  @override
  String get myListingsEntrySubtitle => 'Aktywne, zakoĹ„czone i rezerwacje';

  @override
  String get myListingsTabActive => 'Aktywne';

  @override
  String get myListingsTabFinished => 'ZakoĹ„czone';

  @override
  String get myListingsTabReserved => 'Rezerwacje';

  @override
  String get myListingsEmptyActive => 'Nie masz jeszcze aktywnych ogĹ‚oszeĹ„.';

  @override
  String get myListingsEmptyFinished => 'Brak zakoĹ„czonych ogĹ‚oszeĹ„.';

  @override
  String get myListingsEmptyReserved => 'Brak rezerwacji.';

  @override
  String myListingsReservedFor(String name) {
    return 'Zarezerwowane dla: $name';
  }

  @override
  String get listingStatusActive => 'Aktywne';

  @override
  String get listingStatusFinished => 'ZakoĹ„czone';

  @override
  String get listingStatusReserved => 'Zarezerwowane';

  @override
  String listingPriceLabel(String price) {
    return '$price zĹ‚';
  }

  @override
  String get chatTitle => 'Czat';

  @override
  String get chatTabCurrent => 'Aktualne';

  @override
  String get chatTabTrash => 'Kosz';

  @override
  String get chatEmptyCurrent => 'Brak aktualnych rozmĂłw.';

  @override
  String get chatEmptyTrash => 'Kosz jest pusty.';

  @override
  String get sellNavWatched => 'Obserwowane';

  @override
  String get sellNavReservations => 'Rezerwacje';

  @override
  String get sellNavAddListing => 'Dodaj ogĹ‚oszenie';

  @override
  String get sellNavChat => 'Czat';

  @override
  String get sellNavProfile => 'Profil';

  @override
  String get reservationsTitle => 'Rezerwacje';

  @override
  String get reservationsEmpty => 'Brak aktywnych rezerwacji.';

  @override
  String get watchedTitle => 'Obserwowane';

  @override
  String get watchedEmpty => 'Brak obserwowanych przedmiotĂłw.';

  @override
  String get sellScreenTitle => 'Platforma SprzedaĹĽowa';

  @override
  String get sellSearchHint => 'Szukaj po tytule lub dzielnicy...';

  @override
  String get sellSearchByPhotoTooltip => 'Szukaj po zdjÄ™ciu';

  @override
  String get sellPhotoSourceTitle => 'Szukaj po zdjÄ™ciu';

  @override
  String get sellPhotoTakePhoto => 'ZrĂłb zdjÄ™cie';

  @override
  String get sellPhotoChooseGallery => 'Wybierz z galerii';

  @override
  String get sellPhotoSearchActive => 'Szukanie po zdjÄ™ciu';

  @override
  String get sellPhotoSearchError =>
      'Nie udaĹ‚o siÄ™ wczytaÄ‡ zdjÄ™cia. SprĂłbuj ponownie.';

  @override
  String get sellClearSearchTooltip => 'WyczyĹ›Ä‡';

  @override
  String get sellFilterTooltip => 'Filtry';

  @override
  String get sellViewGalleryTooltip => 'Galeria';

  @override
  String get sellViewListTooltip => 'Lista';

  @override
  String get sellViewMosaicTooltip => 'Mozaika';

  @override
  String get sellNearbyTitle => 'OgĹ‚oszenia z okolicy';

  @override
  String get sellResultsTitle => 'Wyniki wyszukiwania';

  @override
  String sellResultsCount(int count) {
    return 'Znaleziono: $count';
  }

  @override
  String get sellNoResultsTitle => 'Brak wynikĂłw';

  @override
  String get sellNoResultsBody => 'SprĂłbuj zmieniÄ‡ frazÄ™ lub filtry.';

  @override
  String get sellClearFiltersButton => 'WyczyĹ›Ä‡ filtry';

  @override
  String get sellNewBadge => 'Nowe';

  @override
  String get sellReserveTooltip => 'Zarezerwuj na 8 h';

  @override
  String get sellCancelReservationTooltip => 'Anuluj rezerwacjÄ™';

  @override
  String get sellWatchTooltip => 'Dodaj do obserwowanych';

  @override
  String get sellUnwatchTooltip => 'UsuĹ„ z obserwowanych';

  @override
  String sellDistanceLabel(String distance) {
    return '$distance km';
  }

  @override
  String get filtersTitle => 'Filtry';

  @override
  String get filtersApplyButton => 'Zastosuj';

  @override
  String get filtersResetButton => 'WyczyĹ›Ä‡';

  @override
  String get filtersGenderTitle => 'PĹ‚eÄ‡';

  @override
  String get filtersColorTitle => 'Kolor';

  @override
  String get filtersSizeTitle => 'Rozmiar';

  @override
  String get filtersCategoryTitle => 'Kategoria';

  @override
  String get filtersDistrictTitle => 'Dzielnica';

  @override
  String get filtersPriceTitle => 'Cena';

  @override
  String get filtersPriceFromLabel => 'Od';

  @override
  String get filtersPriceToLabel => 'Do';

  @override
  String get filtersPriceSuffix => 'zĹ‚';

  @override
  String get filtersOnlyNewLabel => 'Tylko nowe';

  @override
  String filtersActiveCount(int count) {
    return 'Aktywne filtry: $count';
  }

  @override
  String get sortTitle => 'Sortowanie';

  @override
  String get sortNewest => 'Od najnowszych';

  @override
  String get sortCheapest => 'Od najtaĹ„szych';

  @override
  String get sortMostExpensive => 'Od najdroĹĽszych';

  @override
  String get sortNearest => 'NajbliĹĽej mnie';

  @override
  String get genderGirl => 'Dla dziewczynki';

  @override
  String get genderBoy => 'Dla chĹ‚opca';

  @override
  String get genderUnisex => 'Uniwersalne';

  @override
  String get colorPink => 'RĂłĹĽowy';

  @override
  String get colorBlue => 'Niebieski';

  @override
  String get colorGreen => 'Zielony';

  @override
  String get colorRed => 'Czerwony';

  @override
  String get colorYellow => 'Ĺ»ĂłĹ‚ty';

  @override
  String get colorGrey => 'Szary';

  @override
  String get colorBlack => 'Czarny';

  @override
  String get colorWhite => 'BiaĹ‚y';

  @override
  String get colorOrange => 'PomaraĹ„czowy';

  @override
  String get colorNavy => 'Granatowy';

  @override
  String get colorPurple => 'Fioletowy';

  @override
  String get colorBrown => 'BrÄ…zowy';

  @override
  String get colorBeige => 'BeĹĽowy';

  @override
  String get colorMulticolor => 'Wielokolorowy';

  @override
  String get categoryStrollers => 'WĂłzki';

  @override
  String get categoryCarSeats => 'Foteliki';

  @override
  String get categoryToys => 'Zabawki';

  @override
  String get categoryClothes => 'Ubranka';

  @override
  String get categoryFurniture => 'Meble';

  @override
  String get categoryBooks => 'KsiÄ…ĹĽki';

  @override
  String get categoryOther => 'Inne';

  @override
  String get cancelButtonLabel => 'Anuluj';

  @override
  String get listingFormAddTitle => 'Dodaj ogĹ‚oszenie';

  @override
  String get listingFormEditTitle => 'Edytuj ogĹ‚oszenie';

  @override
  String get listingFormPhotosLabel => 'ZdjÄ™cia';

  @override
  String get listingFormPhotosHint =>
      'Dodaj do 5 zdjÄ™Ä‡. Pierwsze bÄ™dzie zdjÄ™ciem gĹ‚Ăłwnym.';

  @override
  String get listingFormAddPhoto => 'Dodaj';

  @override
  String get listingFormPhotoSourceTitle => 'Dodaj zdjÄ™cie';

  @override
  String get listingFormTitleLabel => 'TytuĹ‚ ogĹ‚oszenia';

  @override
  String get listingFormTitleHint => 'np. WĂłzek dzieciÄ™cy 3w1';

  @override
  String get listingFormCategoryLabel => 'Kategoria';

  @override
  String get listingFormDescriptionLabel => 'Opis';

  @override
  String get listingFormDescriptionHint =>
      'Opisz przedmiot, jego stan i sposĂłb odbioru...';

  @override
  String get listingFormGenerateDescription => 'Wygeneruj opis AI';

  @override
  String get listingFormGeneratingDescription => 'Generowanie opisu...';

  @override
  String get listingFormAiHint =>
      'Opis powstanie na podstawie tytuĹ‚u, zdjÄ™Ä‡ i informacji o przedmiocie. MoĹĽesz go pĂłĹşniej edytowaÄ‡.';

  @override
  String get listingFormDistrictLabel => 'Dzielnica';

  @override
  String get listingFormPhoneLabel => 'Telefon';

  @override
  String get listingFormPhoneHint => 'np. 512 345 678';

  @override
  String get listingFormPriceLabel => 'Cena (zĹ‚)';

  @override
  String get listingFormConditionLabel => 'Stan';

  @override
  String get listingFormBrandLabel => 'Marka';

  @override
  String get listingFormSave => 'Zapisz ogĹ‚oszenie';

  @override
  String get listingFormCreated => 'OgĹ‚oszenie zostaĹ‚o dodane.';

  @override
  String get listingFormUpdated => 'OgĹ‚oszenie zostaĹ‚o zaktualizowane.';

  @override
  String get listingFormErrorTitleRequired => 'Podaj tytuĹ‚ ogĹ‚oszenia.';

  @override
  String get listingFormErrorCategoryRequired => 'Wybierz kategoriÄ™.';

  @override
  String get listingFormErrorConditionRequired => 'Wybierz stan przedmiotu.';

  @override
  String get listingFormErrorBrandRequired => 'Wybierz markÄ™.';

  @override
  String get listingFormErrorDistrictRequired => 'Wybierz dzielnicÄ™.';

  @override
  String get listingFormErrorPhoneRequired => 'Podaj numer telefonu.';

  @override
  String get listingFormErrorPriceRequired => 'Podaj cenÄ™.';

  @override
  String get listingFormErrorPriceInvalid => 'Cena musi byÄ‡ liczbÄ….';

  @override
  String get listingFormPhotosLimit => 'MoĹĽesz dodaÄ‡ maksymalnie 5 zdjÄ™Ä‡.';

  @override
  String get listingBrandOther => 'Inna marka';

  @override
  String get conditionNew => 'Nowy';

  @override
  String get conditionLikeNew => 'Jak nowy';

  @override
  String get conditionVeryGood => 'Bardzo dobry';

  @override
  String get conditionGood => 'Dobry';

  @override
  String get conditionUsed => 'UĹĽywany';

  @override
  String get conditionForRepair => 'Do naprawy';

  @override
  String get myListingsActionsTooltip => 'Opcje ogĹ‚oszenia';

  @override
  String get myListingsEdit => 'Edytuj';

  @override
  String get myListingsEnd => 'ZakoĹ„cz ogĹ‚oszenie';

  @override
  String get myListingsRefresh => 'OdĹ›wieĹĽ ogĹ‚oszenie';

  @override
  String get myListingsShare => 'UdostÄ™pnij';

  @override
  String get myListingsStats => 'Statystyki';

  @override
  String get myListingsEndConfirmTitle => 'ZakoĹ„czyÄ‡ ogĹ‚oszenie?';

  @override
  String get myListingsEndConfirmBody =>
      'OgĹ‚oszenie zniknie z wynikĂłw wyszukiwania. Tej operacji nie moĹĽna cofnÄ…Ä‡.';

  @override
  String get myListingsEnded => 'OgĹ‚oszenie zostaĹ‚o zakoĹ„czone.';

  @override
  String get myListingsRefreshed => 'OgĹ‚oszenie zostaĹ‚o odĹ›wieĹĽone.';

  @override
  String get myListingsRefreshHint =>
      'OdĹ›wieĹĽenie jest dostÄ™pne po 14 dniach od publikacji.';

  @override
  String get myListingsStatsTitle => 'Statystyki ogĹ‚oszenia';

  @override
  String get myListingsStatsViews => 'WyĹ›wietlenia';

  @override
  String get myListingsStatsWatched => 'ObserwujÄ…cy';

  @override
  String get myListingsStatsReserved => 'Rezerwacja';

  @override
  String get myListingsStatsReservedYes => 'Tak';

  @override
  String get myListingsStatsReservedNo => 'Nie';

  @override
  String myListingsShareText(String title, String price, String district) {
    return '$title â€” $price zĹ‚, $district. Zobacz w DzieciÄ™cy Lublin!';
  }

  @override
  String get myListingsShareError =>
      'Nie udaĹ‚o siÄ™ udostÄ™pniÄ‡ ogĹ‚oszenia. SprĂłbuj ponownie.';
}
