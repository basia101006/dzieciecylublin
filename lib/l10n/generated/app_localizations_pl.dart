// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appName => 'Dziecięcy Lublin';

  @override
  String get localizationBootstrap =>
      'Lokalizacja aplikacji jest skonfigurowana.';

  @override
  String get errorInvalidCredentials => 'Nieprawidłowy email lub hasło.';

  @override
  String get errorAnonymousAuthDisabled =>
      'Logowanie jako gość jest obecnie wyłączone.';

  @override
  String get errorEmailAlreadyRegistered =>
      'Ten adres e-mail jest już zarejestrowany.';

  @override
  String get errorEmail => 'Sprawdź adres email i spróbuj ponownie.';

  @override
  String get errorPassword => 'Sprawdź hasło i spróbuj ponownie.';

  @override
  String get errorPasswordResetCodeRequired =>
      'Wpisz kod resetu z wiadomości email.';

  @override
  String get errorPasswordResetCodeInvalid =>
      'Kod resetu jest nieprawidłowy. Sprawdź go i spróbuj ponownie.';

  @override
  String get errorPasswordResetCodeExpired =>
      'Kod resetu wygasł. Poproś o nowy i spróbuj ponownie.';

  @override
  String get errorPasswordTooShort =>
      'Użyj hasła o długości co najmniej 6 znaków.';

  @override
  String get errorPasswordsDoNotMatch => 'Hasła nie są takie same.';

  @override
  String get errorNetwork => 'Problem z połączeniem. Spróbuj ponownie.';

  @override
  String get errorDeleteAccountSetupRequired =>
      'Delete account wymaga jeszcze dokończenia setupu w Supabase.';

  @override
  String get errorDeleteAccountFailed =>
      'Nie udało się usunąć konta. Spróbuj ponownie.';

  @override
  String get errorSharedUsersSetupRequired =>
      'Brakuje tabeli shared_users albo jej schema nie zgadza się z template.';

  @override
  String get errorDeleteAccountNotImplemented =>
      'Usuwanie konta nie jest jeszcze gotowe.';

  @override
  String get errorUnknown => 'Wystąpił nieoczekiwany błąd.';

  @override
  String errorWithKey(Object errorKey) {
    return 'Wystąpił błąd: $errorKey';
  }

  @override
  String get guestDisplayName => 'Gość';

  @override
  String get registeredUserDisplayName => 'Użytkownik';

  @override
  String get loadingLabel => 'Ładowanie...';

  @override
  String get sessionErrorTitle => 'Błąd sesji';

  @override
  String get accountTypeGuest => 'gość';

  @override
  String get accountTypeRegistered => 'zalogowany';

  @override
  String get commonYes => 'tak';

  @override
  String get commonNo => 'nie';

  @override
  String get limitAccessGuest => 'gość';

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
  String get homePlaceholderBody => 'Tutaj będziesz pracować w kroku home.';

  @override
  String homePlaceholderStatus(Object value) {
    return 'Status: $value';
  }

  @override
  String get freeLabel => 'Free';

  @override
  String get currentSessionTitle => 'Aktualna sesja';

  @override
  String sessionUserId(Object value) {
    return 'ID użytkownika: $value';
  }

  @override
  String sessionAccountType(Object value) {
    return 'Typ konta: $value';
  }

  @override
  String sessionEmail(Object value) {
    return 'E-mail: $value';
  }

  @override
  String sessionDisplayNameValue(Object value) {
    return 'Nazwa wyświetlana: $value';
  }

  @override
  String sessionFirstName(Object value) {
    return 'Imię: $value';
  }

  @override
  String get developerToolsTitle => 'Narzędzia deweloperskie';

  @override
  String get retryButtonLabel => 'Spróbuj ponownie';

  @override
  String get welcomeTitle => 'Witaj';

  @override
  String get welcomeBody =>
      'Kontynuuj jako gość albo zaloguj się na istniejące konto.';

  @override
  String get continueAsGuestButtonLabel => 'Kontynuuj jako gość';

  @override
  String get guestActionRequiresAccount =>
      'Utwórz konto, aby kupować, rezerwować i wysyłać wiadomości.';

  @override
  String get loginButtonLabel => 'Zaloguj się';

  @override
  String get loginScreenTitle => 'Logowanie';

  @override
  String get loginExistingAccountTitle => 'Zaloguj się na istniejące konto';

  @override
  String get loginExistingAccountBody =>
      'Użyj adresu e-mail i hasła, aby przełączyć się na istniejące konto.';

  @override
  String get emailFieldLabel => 'E-mail';

  @override
  String get passwordFieldLabel => 'Hasło';

  @override
  String get forgotPasswordButtonLabel => 'Nie pamiętasz hasła?';

  @override
  String get forgotPasswordScreenTitle => 'Reset hasła';

  @override
  String get forgotPasswordTitle => 'Zresetuj hasło';

  @override
  String get forgotPasswordBody =>
      'Wpisz adres e-mail, a wyślemy Ci kod resetu hasła.';

  @override
  String get sendResetCodeButtonLabel => 'Wyślij kod';

  @override
  String get resetPasswordScreenTitle => 'Ustaw nowe hasło';

  @override
  String get resetPasswordTitle => 'Wpisz kod resetu';

  @override
  String resetPasswordBody(Object email) {
    return 'Wysłaliśmy kod resetu na adres $email. Wpisz go poniżej i ustaw nowe hasło.';
  }

  @override
  String get resetCodeFieldLabel => 'Kod resetu';

  @override
  String get confirmPasswordFieldLabel => 'Potwierdź nowe hasło';

  @override
  String get resetPasswordButtonLabel => 'Zmień hasło';

  @override
  String get passwordResetSuccessSnackbar => 'Hasło zostało zmienione';

  @override
  String get switchAccountWarningTitle => 'Przełączasz konto';

  @override
  String get switchAccountWarningBody =>
      'Logowanie w tym miejscu przełączy Cię z obecnego konta gościa na inne konto. Dane gościa nie są łączone automatycznie.';

  @override
  String get passwordResetGuestWarningTitle => 'Przełączasz konto';

  @override
  String get passwordResetGuestWarningBody =>
      'Dokończenie resetu hasła przełączy Cię z obecnego konta gościa na konto powiązane z tym adresem e-mail. Dane gościa nie są łączone automatycznie.';

  @override
  String get registerScreenTitle => 'Rejestracja';

  @override
  String get secureGuestAccountTitle => 'Zabezpiecz to konto gościa';

  @override
  String get secureGuestAccountBody =>
      'To zachowa Twoje obecne dane i połączy to konto gościa z adresem e-mail oraz hasłem.';

  @override
  String get createAccountTitle => 'Utwórz konto';

  @override
  String get createAccountBody =>
      'Zarejestruj się, aby Twoje ogłoszenia i wiadomości były dostępne na każdym urządzeniu.';

  @override
  String get registerButtonLabel => 'Zarejestruj się';

  @override
  String get registerLoginInsteadHint =>
      'Możesz zamiast tego zalogować się na to konto. Logowanie przełączy Cię z obecnego konta gościa — dane gościa nie są łączone automatycznie.';

  @override
  String get registerLoginInsteadButtonLabel => 'Zaloguj się na to konto';

  @override
  String get profileSavedSnackbar => 'Profil zapisany';

  @override
  String get proEnabledSnackbar => 'Pro aktywowane';

  @override
  String get createAccountButtonLabel => 'Utwórz konto';

  @override
  String get loginNoAccountHint => 'Nie masz jeszcze konta?';

  @override
  String get profileTitle => 'Profil';

  @override
  String get profileLanguageSectionTitle => 'Język aplikacji';

  @override
  String get profileLanguageSectionDescription =>
      'Wybierz, czy aplikacja ma używać języka urządzenia, polskiego czy angielskiego.';

  @override
  String get firstNameFieldLabel => 'Imię';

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
  String get childrenFieldHint => 'Np. Gabrysia 1 rok, Antoś 5 lat';

  @override
  String get avatarFieldLabel => 'Avatar';

  @override
  String get avatarFieldHint => 'Wybierz awatar';

  @override
  String get profileGenderLabel => 'Płeć';

  @override
  String get profileGenderFemale => 'Kobieta';

  @override
  String get profileGenderMale => 'Mężczyzna';

  @override
  String get saveProfileButtonLabel => 'Zapisz profil';

  @override
  String get profileNotProvided => 'Nie podano';

  @override
  String get profileEmailReadOnlyHint =>
      'Adres e-mail pochodzi z konta i nie można go tutaj zmienić.';

  @override
  String get errorProfileSessionMissing =>
      'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.';

  @override
  String get errorListingContactSessionMissing =>
      'Nie znaleziono aktywnej sesji. Zaloguj się ponownie, aby wysłać wiadomość.';

  @override
  String get errorListingContactOwnListing =>
      'To Twoje ogłoszenie — nie możesz kupić od siebie.';

  @override
  String get errorPurchaseSessionMissing =>
      'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.';

  @override
  String get errorPurchaseOwnListing => 'To Twoje ogłoszenie.';

  @override
  String get errorPurchaseWantedListing =>
      'To ogłoszenie „Kupię” — użyj przycisku „Mam to”.';

  @override
  String get errorListingUnavailable => 'Ogłoszenie nie jest już dostępne.';

  @override
  String get errorPurchaseNotFound => 'Nie znaleziono zakupu.';

  @override
  String get errorListingNotFound => 'Nie znaleziono ogłoszenia.';

  @override
  String get errorOfferSessionMissing =>
      'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.';

  @override
  String get errorOfferOwnListing =>
      'Nie możesz wysłać oferty do własnego ogłoszenia.';

  @override
  String get errorOfferNotWantedListing =>
      'Oferty można wysyłać tylko do ogłoszeń „Kupię”.';

  @override
  String get errorOfferInvalidStatus => 'Nieprawidłowa decyzja o ofercie.';

  @override
  String get errorOfferNotFound => 'Nie znaleziono oferty.';

  @override
  String get errorOfferTargetMissing =>
      'Nie udało się ustalić odbiorcy oferty.';

  @override
  String get errorReservationSessionMissing =>
      'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.';

  @override
  String get errorReservationOwnListing =>
      'Nie możesz poprosić o rezerwację własnego ogłoszenia.';

  @override
  String get errorReservationNotAllowed =>
      'Nie można zarezerwować tego ogłoszenia.';

  @override
  String get errorReservationExists =>
      'Twoja prośba o rezerwację już oczekuje na decyzję.';

  @override
  String get errorReservationInvalidStatus =>
      'Nieprawidłowa decyzja o rezerwacji.';

  @override
  String get errorReservationNotPending =>
      'Ta prośba o rezerwację została już rozpatrzona.';

  @override
  String get errorReservationNotFound => 'Nie znaleziono rezerwacji.';

  @override
  String get errorSupportSessionMissing =>
      'Nie znaleziono aktywnej sesji. Zaloguj się ponownie.';

  @override
  String get errorSupportUnavailable => 'Kontakt jest chwilowo niedostępny.';

  @override
  String get errorSupportOwnAccount =>
      'Nie możesz rozpocząć czatu z własnym kontem.';

  @override
  String get languageOptionSystem => 'Automatyczny';

  @override
  String get languageOptionSystemDescription =>
      'Używa języka urządzenia. Dla nieobsługiwanych języków aplikacja wraca do English.';

  @override
  String get languageOptionPolish => 'Polski';

  @override
  String get languageOptionEnglish => 'English';

  @override
  String get saveFirstNameButtonLabel => 'Zapisz imię';

  @override
  String get accountSecuredSnackbar => 'Konto zabezpieczone';

  @override
  String get logoutButtonLabel => 'Wyloguj się';

  @override
  String get buyProButtonLabel => 'Kup Pro';

  @override
  String get proPlaceholderTitle => 'Zakupy Pro nie są jeszcze podłączone';

  @override
  String get proPlaceholderBodyProfile =>
      'Template ma już przygotowany flow upgrade do Pro w UI, ale prawdziwy paywall RevenueCat trzeba jeszcze podłączyć w etapie konfiguracji RevenueCat.';

  @override
  String get deleteAccountButtonLabel => 'Usuń konto';

  @override
  String get discardChangesTitle => 'Odrzucić zmiany?';

  @override
  String get discardChangesBody =>
      'Masz niezapisane zmiany. Jeśli wyjdziesz teraz, zostaną utracone.';

  @override
  String get stayButtonLabel => 'Zostań';

  @override
  String get discardButtonLabel => 'Odrzuć';

  @override
  String get closeButtonLabel => 'Zamknij';

  @override
  String get developerDiagnosticsTitle => 'Diagnostyka tylko dla debug';

  @override
  String get developerDiagnosticsBody =>
      'Użyj tego ekranu, aby sprawdzić lokalną konfigurację aplikacji i status integracji.';

  @override
  String get sessionSectionTitle => 'Sesja';

  @override
  String get loggedInLabel => 'Zalogowany';

  @override
  String get anonymousLabel => 'Anonimowy';

  @override
  String get limitAccessLabel => 'Dostęp do limitów';

  @override
  String get userIdLabel => 'ID użytkownika';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get displayNameLabel => 'Nazwa wyświetlana';

  @override
  String get supabaseSectionTitle => 'Supabase';

  @override
  String get keysConfiguredLabel => 'Klucze skonfigurowane';

  @override
  String get supabaseUrlLabel => 'Supabase URL';

  @override
  String get missingValueLabel => 'brak';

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
      'Połącz `Supabase MCP` z moim projektem Supabase i uzupełnij `config/api-keys.json` wartościami `SUPABASE_URL` oraz `SUPABASE_PUBLISHABLE_KEY`.';

  @override
  String get missingSupabaseTitle => 'Brakuje kluczy Supabase';

  @override
  String get missingSupabaseBody =>
      'Dodaj klucze Supabase do pliku konfiguracyjnego i uruchom aplikację ponownie.';

  @override
  String get missingSupabaseFileLabel => 'Uzupełnij ten plik';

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
      'Krok 3: zamknij i otwórz aplikację ponownie';

  @override
  String get missingSupabaseStep3Body =>
      'Gdy agent uzupełni plik z kluczami, zamknij aplikację i uruchom ją jeszcze raz.';

  @override
  String get sharedUsersAgentPrompt =>
      'Uruchom plik komendy `docs/commands/04_supabase/08_supabase-shared-users-setup.md` i doprowadź tabelę `shared_users` do minimalnej zgodności z tym projektem używając `Supabase MCP`.';

  @override
  String get sharedUsersSetupTitle =>
      'Brakuje tabeli `shared_users` w Supabase';

  @override
  String get sharedUsersSetupBody =>
      'Aplikacja nie może wczytać dodatkowych danych użytkowników (takich jak np. imię), bo tabela `shared_users` nie istnieje albo jej struktura nie zgadza się z założeniami minimalnymi.';

  @override
  String get sharedUsersGuideLabel => 'Skorzystaj z gotowej instrukcji:';

  @override
  String get sharedUsersGuideFile =>
      'docs/commands/04_supabase/08_supabase-shared-users-setup.md';

  @override
  String get sharedUsersAiPromptTitle => 'Wklej ten prompt agentowi AI';

  @override
  String get sharedUsersAiHelpBody =>
      'Jeżeli Twój agent AI ma dostęp do Supabase MCP, ustawi wszystko wg. przygotowanej instrukcji za Ciebie autmatycznie.';

  @override
  String get deleteAccountConfirmationTitle => 'Usuń konto';

  @override
  String get deleteAccountPermanentWarning =>
      'Twoje konto zostanie trwale usunięte wraz ze wszystkimi danymi. Tej operacji nie można cofnąć.';

  @override
  String get deleteAccountOtherAppsWarning =>
      'Stracisz również dostęp do następujących aplikacji:';

  @override
  String get deleteAccountAppsCheckFailed =>
      'Nie udało się sprawdzić, które inne aplikacje używają tego konta. Usunięcie nadal skasuje wspólne konto Supabase i może wpłynąć na inne aplikacje tego developera.';

  @override
  String get deleteAccountCheckboxLabel =>
      'Rozumiem, że dane we wszystkich aplikacjach zostaną usunięte';

  @override
  String get deleteAccountCheckboxLabelSimple =>
      'Rozumiem, że ta operacja jest nieodwracalna';

  @override
  String get deleteAccountSuccessSnackbar => 'Konto usunięte';

  @override
  String get deleteAccountConfirmButton => 'Usuń moje konto';

  @override
  String get reviewDebugDialogTitle => 'Debug: prośba o ocenę';

  @override
  String get reviewDebugDialogBody =>
      'Build produkcyjny spróbowałby teraz pokazać natywną prośbę o ocenę aplikacji.';

  @override
  String get reviewDebugDialogOkButtonLabel => 'OK';

  @override
  String get connectivityLabel => 'Internet';

  @override
  String get connectivityStatusConnected => 'połączony';

  @override
  String get connectivityStatusDisconnected => 'brak połączenia';

  @override
  String get connectivityStatusChecking => 'sprawdzanie...';

  @override
  String get connectivityOfflineBanner => 'Brak połączenia z internetem';

  @override
  String get homeCategorySalesPlatform => 'Platforma Sprzedażowa';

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
  String get homeCategoryExtracurricular => 'Zajęcia Dodatkowe';

  @override
  String get homeCategoryNannies => 'Nianie';

  @override
  String get homeSellDialogTitle => 'Platforma Sprzedażowa';

  @override
  String get homeSellDialogChooseOption => 'Wybierz opcję:';

  @override
  String get homeSellOptionSell => 'Sprzedam';

  @override
  String get homeSellOptionSellDescription => 'Opublikuj ofertę sprzedaży';

  @override
  String get homeSellOptionGive => 'Oddam';

  @override
  String get homeSellOptionGiveDescription => 'Oddaj rzecz za darmo';

  @override
  String get homeSellOptionBuy => 'Kupię';

  @override
  String get homeSellOptionBuyDescription => 'Szukam rzeczy do kupienia';

  @override
  String get homeSellDialogClose => 'Zamknij';

  @override
  String get myListingsTitle => 'Twoje ogłoszenia';

  @override
  String get myListingsEntrySubtitle => 'Aktywne, zakończone i rezerwacje';

  @override
  String get myListingsTabActive => 'Aktywne';

  @override
  String get myListingsTabFinished => 'Zakończone';

  @override
  String get myListingsTabReserved => 'Rezerwacje';

  @override
  String get myListingsEmptyActive => 'Nie masz jeszcze aktywnych ogłoszeń.';

  @override
  String get myListingsEmptyFinished => 'Brak zakończonych ogłoszeń.';

  @override
  String get myListingsEmptyReserved => 'Brak rezerwacji.';

  @override
  String myListingsReservedFor(String name) {
    return 'Zarezerwowane dla: $name';
  }

  @override
  String get listingStatusActive => 'Aktywne';

  @override
  String get listingStatusFinished => 'Zakończone';

  @override
  String get listingStatusReserved => 'Zarezerwowane';

  @override
  String get listingDetailsTitle => 'Szczegóły ogłoszenia';

  @override
  String listingPriceLabel(String price) {
    return '$price zł';
  }

  @override
  String get listingViewedBadge => 'Obejrzane';

  @override
  String get chatTitle => 'Czat';

  @override
  String get chatTabCurrent => 'Aktualne';

  @override
  String get chatTabTrash => 'Kosz';

  @override
  String get chatEmptyCurrent => 'Brak aktualnych rozmów.';

  @override
  String get chatEmptyTrash => 'Kosz jest pusty.';

  @override
  String get chatSellerFallbackName => 'Sprzedający';

  @override
  String get chatThreadEmpty => 'Brak wiadomości. Napisz pierwszą.';

  @override
  String get chatMessageHint => 'Napisz wiadomość...';

  @override
  String get chatSendTooltip => 'Wyślij';

  @override
  String get listingBuyNowButton => 'Kup teraz';

  @override
  String get listingBuyNowMessage =>
      'Witam, proszę o kontakt w celu ustalenia szczegółów odbioru. Pozdrawiam';

  @override
  String get listingBuyNowSentSnackbar =>
      'Wiadomość została wysłana do sprzedającego.';

  @override
  String get listingContactChatButton => 'Czat';

  @override
  String get listingContactCallButton => 'Zadzwoń';

  @override
  String get listingContactSmsButton => 'SMS';

  @override
  String get listingHaveItButton => 'Mam to';

  @override
  String get listingHaveItMessage =>
      'Witam, posiadam poszukiwany przedmiot. Czy opowiedzieć o szczegółach?';

  @override
  String get listingActionInterestedFemale => 'Zainteresowana';

  @override
  String get listingActionInterestedMale => 'Zainteresowany';

  @override
  String get listingActionInterestedNeutral => 'Zainteresowany/a';

  @override
  String get sellNavWatched => 'Obserwowane';

  @override
  String get sellNavReservations => 'Rezerwacje';

  @override
  String get sellNavCategories => 'Kategorie';

  @override
  String get sellNavAddListing => 'Dodaj ogłoszenie';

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
  String get watchedEmpty => 'Brak obserwowanych przedmiotów.';

  @override
  String get sellScreenTitle => 'Platforma Sprzedażowa';

  @override
  String get giveScreenTitle => 'Oddam';

  @override
  String get buyScreenTitle => 'Kupię';

  @override
  String get sellSearchHint => 'Szukaj po tytule, opisie lub dzielnicy...';

  @override
  String get sellSearchByPhotoTooltip => 'Szukaj po zdjęciu';

  @override
  String get sellPhotoSourceTitle => 'Szukaj po zdjęciu';

  @override
  String get sellPhotoTakePhoto => 'Zrób zdjęcie';

  @override
  String get sellPhotoChooseGallery => 'Wybierz z galerii';

  @override
  String get sellPhotoSearchActive => 'Szukanie po zdjęciu';

  @override
  String get sellPhotoSearchError =>
      'Nie udało się wczytać zdjęcia. Spróbuj ponownie.';

  @override
  String get sellClearSearchTooltip => 'Wyczyść';

  @override
  String get sellFilterTooltip => 'Filtry';

  @override
  String get sellViewGalleryTooltip => 'Galeria';

  @override
  String get sellViewListTooltip => 'Lista';

  @override
  String get sellViewMosaicTooltip => 'Mozaika';

  @override
  String get sellNearbyTitle => 'Ogłoszenia z okolicy';

  @override
  String get sellResultsTitle => 'Wyniki wyszukiwania';

  @override
  String sellResultsCount(int count) {
    return 'Znaleziono: $count';
  }

  @override
  String get sellNoResultsTitle => 'Brak wyników';

  @override
  String get sellNoResultsBody => 'Spróbuj zmienić frazę lub filtry.';

  @override
  String get sellClearFiltersButton => 'Wyczyść filtry';

  @override
  String get sellNewBadge => 'Nowe';

  @override
  String get sellReserveTooltip => 'Poproś o rezerwację na 8 h';

  @override
  String get sellReservePendingTooltip => 'Prośba o rezerwację oczekuje';

  @override
  String get sellCancelReservationTooltip => 'Anuluj rezerwację';

  @override
  String get sellWatchTooltip => 'Dodaj do obserwowanych';

  @override
  String get sellUnwatchTooltip => 'Usuń z obserwowanych';

  @override
  String get compareToolbarTooltip => 'Porównaj ogłoszenia';

  @override
  String compareBarCount(int count) {
    return 'Do porównania: $count z 3';
  }

  @override
  String get compareOpenButton => 'Porównaj';

  @override
  String get compareClear => 'Wyczyść';

  @override
  String get compareScreenTitle => 'Porównanie';

  @override
  String get compareAddTooltip => 'Dodaj do porównania';

  @override
  String get compareRemoveTooltip => 'Usuń z porównania';

  @override
  String get compareLimitNote => 'Możesz porównać maksymalnie 3 rzeczy.';

  @override
  String get compareFieldTitle => 'Tytuł';

  @override
  String get compareFieldPrice => 'Cena';

  @override
  String get filtersTitle => 'Filtry';

  @override
  String get filtersApplyButton => 'Zastosuj';

  @override
  String get filtersResetButton => 'Wyczyść';

  @override
  String get filtersGenderTitle => 'Płeć';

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
  String get filtersPriceSuffix => 'zł';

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
  String get sortCheapest => 'Od najtańszych';

  @override
  String get sortMostExpensive => 'Od najdroższych';

  @override
  String get genderGirl => 'Dla dziewczynki';

  @override
  String get genderBoy => 'Dla chłopca';

  @override
  String get genderUnisex => 'Uniwersalne';

  @override
  String get colorPink => 'Różowy';

  @override
  String get colorBlue => 'Niebieski';

  @override
  String get colorGreen => 'Zielony';

  @override
  String get colorRed => 'Czerwony';

  @override
  String get colorYellow => 'Żółty';

  @override
  String get colorGrey => 'Szary';

  @override
  String get colorBlack => 'Czarny';

  @override
  String get colorWhite => 'Biały';

  @override
  String get colorOrange => 'Pomarańczowy';

  @override
  String get colorNavy => 'Granatowy';

  @override
  String get colorPurple => 'Fioletowy';

  @override
  String get colorBrown => 'Brązowy';

  @override
  String get colorBeige => 'Beżowy';

  @override
  String get colorMulticolor => 'Wielokolorowy';

  @override
  String get categoryStrollers => 'Wózki dziecięce';

  @override
  String get categoryCarSeats => 'Foteliki samochodowe';

  @override
  String get categoryToys => 'Zabawki';

  @override
  String get categoryFurniture => 'Pokój dziecka';

  @override
  String get categoryOther => 'Pozostałe';

  @override
  String get categoryBabyAccessories => 'Akcesoria dziecięce';

  @override
  String get categorySchoolSupplies => 'Artykuły szkolne';

  @override
  String get categoryDecorations => 'Dekoracje';

  @override
  String get categoryBoysClothes => 'Ubranka dla chłopców';

  @override
  String get categoryGirlsClothes => 'Ubranka dla dziewczynek';

  @override
  String get categoryBikes => 'Rowery i pojazdy';

  @override
  String get categoryClothes => 'Ubranka';

  @override
  String get categoryBooks => 'Książeczki';

  @override
  String get categoryJewelry => 'Biżuteria';

  @override
  String get categoryCelebrations => 'Uroczystości';

  @override
  String get categoryFashionAccessories => 'Dodatki';

  @override
  String get categoryKeepsakes => 'Pamiątki';

  @override
  String get categoryCarnival => 'Bale karnawałowe';

  @override
  String get categoryHealthSafety => 'Bezpieczeństwo i zdrowie';

  @override
  String get categoryTherapy => 'Akcesoria terapeutyczne';

  @override
  String get categoryGames => 'Gry i zabawy';

  @override
  String get categoryShoes => 'Obuwie';

  @override
  String get categoryBath => 'Kąpiel i higiena';

  @override
  String get categoryPottyTraining => 'Odpieluchowanie';

  @override
  String get categoryDiapering => 'Przewijanie';

  @override
  String get categoryFeeding => 'Karmienie';

  @override
  String get categorySleep => 'Sen';

  @override
  String get cancelButtonLabel => 'Anuluj';

  @override
  String get listingFormAddTitle => 'Dodaj ogłoszenie';

  @override
  String get listingFormGiveTitle => 'Oddaj rzecz';

  @override
  String get listingFormBuyTitle => 'Kupię — dodaj ogłoszenie';

  @override
  String get listingFormEditTitle => 'Edytuj ogłoszenie';

  @override
  String get listingFormPhotosLabel => 'Zdjęcia';

  @override
  String get listingFormPhotosHint =>
      'Dodaj do 5 zdjęć. Pierwsze będzie zdjęciem głównym.';

  @override
  String get listingFormAddPhoto => 'Dodaj';

  @override
  String get listingFormPhotoSourceTitle => 'Dodaj zdjęcie';

  @override
  String get listingFormTitleLabel => 'Tytuł ogłoszenia';

  @override
  String get listingFormTitleHint => 'np. Wózek dziecięcy 3w1';

  @override
  String get listingFormCategoryLabel => 'Kategoria';

  @override
  String get listingFormSubcategoryLabel => 'Podkategoria';

  @override
  String get listingFormSubcategoryNone => 'Bez podkategorii';

  @override
  String get listingFormDescriptionLabel => 'Opis';

  @override
  String get listingFormDescriptionHint =>
      'Opisz przedmiot, jego stan i sposób odbioru...';

  @override
  String get listingFormSuggestButton => 'Zaproponuj kategorię i opis';

  @override
  String get listingFormSuggestionUnavailable =>
      'Podpowiedzi AI są chwilowo niedostępne. Spróbuj ponownie później.';

  @override
  String get listingFormSuggestionRateLimited =>
      'Za dużo prób podpowiedzi. Odczekaj chwilę i spróbuj ponownie.';

  @override
  String get listingFormDistrictLabel => 'Dzielnica';

  @override
  String get listingFormPhoneLabel => 'Telefon';

  @override
  String get listingFormPhoneHint => 'np. 512 345 678';

  @override
  String get listingFormPriceLabel => 'Cena (zł)';

  @override
  String get listingFormConditionLabel => 'Stan';

  @override
  String get listingFormBrandLabel => 'Marka';

  @override
  String get listingCategorySheetTitle => 'Wybierz kategorię';

  @override
  String get listingCategoryAll => 'Wszystkie';

  @override
  String get listingFormBrandCustomLabel => 'Wpisz markę';

  @override
  String get listingFormBrandCustomHint => 'np. Kubota';

  @override
  String get listingFormDefectsLabel => 'Wady';

  @override
  String get listingFormDefectsHint =>
      'np. rysa na obudowie, brakujące elementy...';

  @override
  String get listingFormSwapLabel => 'Wymiana za';

  @override
  String get listingFormSwapHint => 'np. klocki LEGO, puzzle...';

  @override
  String get listingFormSave => 'Zapisz ogłoszenie';

  @override
  String get listingFormCreated => 'Ogłoszenie zostało dodane.';

  @override
  String get listingFormUpdated => 'Ogłoszenie zostało zaktualizowane.';

  @override
  String get listingFormOfferTitle => 'Wyślij ofertę';

  @override
  String get listingFormSendOffer => 'Wyślij ofertę';

  @override
  String get offerSentSnackbar => 'Oferta została wysłana.';

  @override
  String get listingFormErrorTitleRequired => 'Podaj tytuł ogłoszenia.';

  @override
  String get listingFormErrorCategoryRequired => 'Wybierz kategorię.';

  @override
  String get listingFormErrorConditionRequired => 'Wybierz stan przedmiotu.';

  @override
  String get listingFormErrorBrandRequired => 'Wybierz markę.';

  @override
  String get listingFormErrorDistrictRequired => 'Wybierz dzielnicę.';

  @override
  String get listingFormErrorPhoneRequired => 'Podaj numer telefonu.';

  @override
  String get listingFormErrorPriceRequired => 'Podaj cenę.';

  @override
  String get listingFormErrorPriceInvalid => 'Cena musi być liczbą.';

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
  String get conditionUsed => 'Używany';

  @override
  String get conditionForRepair => 'Do naprawy';

  @override
  String get myListingsActionsTooltip => 'Opcje ogłoszenia';

  @override
  String get myListingsEdit => 'Edytuj';

  @override
  String get myListingsEnd => 'Zakończ ogłoszenie';

  @override
  String get myListingsRefresh => 'Odśwież ogłoszenie';

  @override
  String get myListingsShare => 'Udostępnij';

  @override
  String get myListingsStats => 'Statystyki';

  @override
  String get myListingsEndConfirmTitle => 'Zakończyć ogłoszenie?';

  @override
  String get myListingsEndConfirmBody =>
      'Ogłoszenie zniknie z wyników wyszukiwania. Tej operacji nie można cofnąć.';

  @override
  String get myListingsEnded => 'Ogłoszenie zostało zakończone.';

  @override
  String get myListingsDelete => 'Usuń ogłoszenie';

  @override
  String get myListingsDeleteConfirmTitle => 'Usunąć ogłoszenie?';

  @override
  String get myListingsDeleteConfirmBody =>
      'Ogłoszenie i jego zdjęcia zostaną trwale usunięte. Tej operacji nie można cofnąć.';

  @override
  String get myListingsDeleted => 'Ogłoszenie zostało usunięte.';

  @override
  String get myListingsRefreshed => 'Ogłoszenie zostało odświeżone.';

  @override
  String get myListingsRefreshHint =>
      'Odświeżenie jest dostępne po 14 dniach od publikacji.';

  @override
  String get myListingsStatsTitle => 'Statystyki ogłoszenia';

  @override
  String get myListingsStatsViews => 'Wyświetlenia';

  @override
  String get myListingsStatsWatched => 'Obserwujący';

  @override
  String get myListingsStatsReserved => 'Rezerwacja';

  @override
  String get myListingsStatsReservedYes => 'Tak';

  @override
  String get myListingsStatsReservedNo => 'Nie';

  @override
  String myListingsShareText(String title, String price, String district) {
    return '$title — $price zł, $district. Zobacz w Dziecięcy Lublin!';
  }

  @override
  String get myListingsShareError =>
      'Nie udało się udostępnić ogłoszenia. Spróbuj ponownie.';

  @override
  String get categoryPregnancy => 'Ciąża';

  @override
  String get categoryBabyRegistry => 'Wyprawka';

  @override
  String get categoryInfants => 'Niemowlęta';

  @override
  String get categoryChildren => 'Dzieci';

  @override
  String get categoryHome => 'Dom';

  @override
  String get profileSettings => 'Ustawienia';

  @override
  String get profileHelp => 'Pomoc';

  @override
  String get profilePurchases => 'Kupione';

  @override
  String get purchasesTitle => 'Kupione przedmioty';

  @override
  String get purchasesEmpty => 'Nie masz jeszcze kupionych rzeczy.';

  @override
  String get purchasesEmptyHint =>
      'Kupione przedmioty pojawią się tutaj po kliknięciu „Kup teraz”.';

  @override
  String get purchasesCancel => 'Cofnij zakup';

  @override
  String get purchasesCancelConfirmTitle => 'Cofnąć zakup?';

  @override
  String get purchasesCancelConfirmBody =>
      'Ogłoszenie wróci na stronę główną i będzie znów widoczne dla innych użytkowników.';

  @override
  String get purchasesCancelled =>
      'Zakup cofnięty. Ogłoszenie jest znów aktywne.';

  @override
  String get purchasesMarkReceived => 'Oznacz jako odebrane';

  @override
  String get purchasesReceived => 'Odebrane';

  @override
  String get purchasesReceivedSuccess => 'Oznaczono jako odebrane.';

  @override
  String get purchasesReceivedNotice =>
      'Odebrane przedmioty pozostają w historii.';

  @override
  String get profileOffers => 'Oferty';

  @override
  String get profileContact => 'Kontakt';

  @override
  String get offersTitle => 'Oferty';

  @override
  String get offersEmpty => 'Nie masz jeszcze ofert.';

  @override
  String get offersEmptyHint =>
      'Oferty na Twoje ogłoszenia „Kupię” pojawią się tutaj.';

  @override
  String get offersAccept => 'Akceptuj';

  @override
  String get offersReject => 'Odrzuć';

  @override
  String get offersRejectConfirmTitle => 'Odrzucić ofertę?';

  @override
  String get offersRejectConfirmBody =>
      'Oferta zostanie odrzucona. Nie będzie można tego cofnąć.';

  @override
  String get offersAcceptedSnackbar => 'Oferta zaakceptowana.';

  @override
  String get offersRejectedSnackbar => 'Oferta odrzucona.';

  @override
  String get offersStatusPending => 'Nowa';

  @override
  String get offersStatusAccepted => 'Zaakceptowana';

  @override
  String get offersStatusRejected => 'Odrzucona';

  @override
  String get profileReservationRequests => 'Rezerwacje';

  @override
  String get reservationRequestsTitle => 'Rezerwacje';

  @override
  String get reservationRequestsEmpty => 'Nie masz jeszcze próśb o rezerwację.';

  @override
  String get reservationRequestsEmptyHint =>
      'Gdy ktoś poprosi o rezerwację Twojego ogłoszenia, zobaczysz to tutaj.';

  @override
  String get reservationRequestsAccept => 'Potwierdź';

  @override
  String get reservationRequestsReject => 'Odrzuć';

  @override
  String get reservationRequestsRejectConfirmTitle =>
      'Odrzucić prośbę o rezerwację?';

  @override
  String get reservationRequestsRejectConfirmBody =>
      'Osoba prosząca o rezerwację otrzyma powiadomienie o odrzuceniu.';

  @override
  String get reservationRequestsAcceptedSnackbar => 'Rezerwacja potwierdzona.';

  @override
  String get reservationRequestsRejectedSnackbar => 'Rezerwacja odrzucona.';

  @override
  String get reservationRequestPending => 'Oczekuje';

  @override
  String get reservationRequestAccepted => 'Potwierdzona';

  @override
  String reservationRequestedBy(String name) {
    return 'Prośba od: $name';
  }

  @override
  String reservationAcceptedUntil(String time) {
    return 'Zarezerwowane do $time';
  }

  @override
  String get profileTerms => 'Regulamin';

  @override
  String get profileAbout => 'O aplikacji';

  @override
  String get profileLogout => 'Wyloguj';

  @override
  String get profileHelpIntro =>
      'Potrzebujesz pomocy? Poniżej znajdziesz odpowiedzi na najczęstsze pytania. Jeśli nie znajdziesz rozwiązania, skontaktuj się z autorką aplikacji.';

  @override
  String get profileHelpAddListingQuestion => 'Jak dodać ogłoszenie?';

  @override
  String get profileHelpAddListingAnswer =>
      'W sekcji Sprzedam, Oddam lub Kupię wybierz przycisk dodawania, uzupełnij tytuł, kategorię, opis, dzielnicę i zdjęcia, a następnie zapisz. Cena jest wymagana tylko w sekcji Sprzedam.';

  @override
  String get profileHelpSectionsQuestion =>
      'Czym różnią się sekcje Sprzedam, Oddam i Kupię?';

  @override
  String get profileHelpSectionsAnswer =>
      'Sprzedam pokazuje rzeczy na sprzedaż z ceną większą niż 0 zł. Oddam zawiera darmowe rzeczy do odebrania. Kupię to ogłoszenia osób szukających przedmiotów — odpowiadasz na nie przyciskiem „Mam to”.';

  @override
  String get profileHelpFiltersQuestion => 'Jak filtrować ogłoszenia?';

  @override
  String get profileHelpFiltersAnswer =>
      'Użyj wyszukiwarki i filtrów, aby zawęzić wyniki po dzielnicy, kategorii, rozmiarze, kolorze, stanie i cenie. Możesz też zmienić sposób wyświetlania listy.';

  @override
  String get profileHelpContactQuestion =>
      'Jak skontaktować się ze sprzedającym?';

  @override
  String get profileHelpContactAnswer =>
      'Otwórz szczegóły ogłoszenia i wybierz Czat, Zadzwoń lub SMS. W sekcji Kupię użyj przycisku „Mam to”, który otworzy formularz oferty — oferta trafi do osoby szukającej przedmiotu w zakładce „Oferty”.';

  @override
  String get profileHelpWatchQuestion =>
      'Jak działają obserwowane ogłoszenia i wyszukiwania?';

  @override
  String get profileHelpWatchAnswer =>
      'Serduszkiem dodasz ogłoszenie do obserwowanych, a w wynikach wyszukiwania możesz zapisać bieżące wyszukiwanie. Wrócisz do nich z profilu i powiadomień.';

  @override
  String get profileHelpProfileQuestion => 'Jak zmienić dane lub dzielnicę?';

  @override
  String get profileHelpProfileAnswer =>
      'W Profilu wybierz Edytuj profil i zaktualizuj imię, dzielnicę, telefon lub pozostałe dane. Zmiany zapisują się na koncie.';

  @override
  String get profileHelpReportQuestion =>
      'Jak zgłosić problem lub podejrzane ogłoszenie?';

  @override
  String get profileHelpReportAnswer =>
      'Jeśli ogłoszenie jest nieaktualne, nieprawdziwe lub niebezpieczne, skontaktuj się z autorką aplikacji. Dane autorki znajdziesz w sekcji O aplikacji.';

  @override
  String get profileTermsIntro =>
      'Dziecięcy Lublin to lokalny marketplace dla Mam z Lublina. Korzystając z aplikacji, akceptujesz poniższe zasady. Prosimy o uważną lekturę.';

  @override
  String get profileTermsAccountTitle => '1. Konto i dostęp';

  @override
  String get profileTermsAccountBody =>
      'Możesz korzystać z aplikacji jako gość lub utworzyć konto. Jesteś odpowiedzialna/y za bezpieczeństwo swojego konta i za działania wykonywane w aplikacji. Podając dane, zobowiązujesz się do podania prawdziwych informacji.';

  @override
  String get profileTermsListingsTitle => '2. Ogłoszenia';

  @override
  String get profileTermsListingsBody =>
      'Dodawaj wyłącznie rzeczy, które naprawdę posiadasz i możesz przekazać. Opis, stan, zdjęcia i cena muszą być zgodne z rzeczywistością. Ogłoszenia mogą dotyczyć rzeczy dla dzieci i domowych; nie publikuj ofert usług ani treści niezwiązanych z aplikacją.';

  @override
  String get profileTermsProhibitedTitle => '3. Treści zabronione';

  @override
  String get profileTermsProhibitedBody =>
      'Zabronione jest publikowanie treści niezgodnych z prawem, obraźliwych, wprowadzających w błąd, naruszających prawa osób trzecich oraz przedmiotów, których sprzedaż lub przekazanie jest niedozwolone. Takie ogłoszenia możemy usunąć.';

  @override
  String get profileTermsPickupTitle => '4. Odbiór osobisty i płatności';

  @override
  String get profileTermsPickupBody =>
      'Ogłoszenia dotyczą odbioru osobistego w wybranej dzielnicy Lublina. Aplikacja nie pośredniczy w płatnościach, nie pobiera prowizji od transakcji i nie organizuje dostawy. Warunki przekazania rzeczy ustalasz bezpośrednio z drugą osobą.';

  @override
  String get profileTermsSafetyTitle => '5. Kontakt i bezpieczeństwo';

  @override
  String get profileTermsSafetyBody =>
      'Kontaktuj się przez czat, telefon lub SMS. Spotykaj się w miejscach publicznych, sprawdzaj przedmiot przed odbiorem i nie przekazuj zaliczek osobom, których nie znasz. Zgłaszaj podejrzane ogłoszenia lub zachowania.';

  @override
  String get profileTermsContentTitle => '6. Treści i zdjęcia';

  @override
  String get profileTermsContentBody =>
      'Publikując zdjęcia i opisy, potwierdzasz, że masz prawo do ich udostępnienia. Nie dodawaj zdjęć zawierających dane osobowe innych osób bez ich zgody. Zachowujesz prawa do swoich treści, ale udzielasz aplikacji zgody na ich wyświetlanie w ramach serwisu.';

  @override
  String get profileTermsLiabilityTitle => '7. Odpowiedzialność';

  @override
  String get profileTermsLiabilityBody =>
      'Aplikacja łączy użytkowników i nie jest stroną transakcji. Za zgodność ogłoszenia z rzeczywistością, jakość przedmiotu i przebieg przekazania odpowiadają użytkownicy. Jako twórca aplikacji nie ponoszę odpowiedzialności za treść ogłoszeń, przebieg transakcji ani szkody wynikające z kontaktów między użytkownikami. Korzystasz z aplikacji na własną odpowiedzialność, z zachowaniem ostrożności.';

  @override
  String get profileTermsChangesTitle => '8. Zmiany regulaminu i kontakt';

  @override
  String get profileTermsChangesBody =>
      'Możemy aktualizować regulamin wraz z rozwojem aplikacji. O istotnych zmianach poinformujemy w aplikacji. Dalsze korzystanie z aplikacji po zmianach oznacza ich akceptację. W razie pytań skorzystaj z sekcji Pomoc lub skontaktuj się z autorką aplikacji.';

  @override
  String get profileAboutBody =>
      'Dziecięcy Lublin to lokalny marketplace dla Mam z Lublina, umożliwiający kupno, sprzedaż i oddawanie rzeczy dla dzieci i domowych z odbiorem w swojej dzielnicy — bez wysyłki.\n\nAplikacja łączy Mamy wokół rzeczy, które dzieci szybko wyrastają, i zastępuje chaos grup na Facebooku prostym podziałem na dzielnice.';

  @override
  String get profileAboutAuthor => 'Autorka: Barbara Lato';

  @override
  String get profileAdminBroadcast => 'Wyślij wiadomość do użytkowników';

  @override
  String get adminBroadcastTitle => 'Wiadomość od twórcy';

  @override
  String get adminBroadcastIntro =>
      'Wiadomość pojawi się w powiadomieniach wybranych użytkowników.';

  @override
  String get adminBroadcastMessageLabel => 'Treść wiadomości';

  @override
  String get adminBroadcastMessageHint =>
      'Napisz wiadomość do Mam z Lublina...';

  @override
  String get adminBroadcastAudienceLabel => 'Odbiorcy';

  @override
  String get adminBroadcastAudienceAll => 'Wszyscy użytkownicy';

  @override
  String get adminBroadcastAudienceDistrict =>
      'Użytkownicy z wybranej dzielnicy';

  @override
  String get adminBroadcastAudienceCategory => 'Osoby obserwujące kategorię';

  @override
  String get adminBroadcastDistrictLabel => 'Dzielnica';

  @override
  String get adminBroadcastCategoryLabel => 'Kategoria';

  @override
  String get adminBroadcastSend => 'Wyślij wiadomość';

  @override
  String get adminBroadcastSuccess => 'Wiadomość została wysłana.';

  @override
  String get adminBroadcastForbidden =>
      'Ta sekcja jest dostępna tylko dla twórcy aplikacji.';

  @override
  String get adminBroadcastMessageRequired => 'Wpisz treść wiadomości.';

  @override
  String get adminBroadcastAudienceRequired =>
      'Wybierz dzielnicę lub kategorię.';

  @override
  String get profilePrivacy => 'Polityka prywatności';

  @override
  String get profilePrivacyIntro =>
      'Dbamy o Twoją prywatność. Poniżej wyjaśniamy, jakie dane zbieramy, w jakim celu i jakie masz prawa. Korzystanie z aplikacji oznacza akceptację tej polityki.';

  @override
  String get profilePrivacyDataTitle => '1. Jakie dane zbieramy';

  @override
  String get profilePrivacyDataBody =>
      'Zbieramy dane konta (identyfikator, adres e-mail, imię), dane profilu (dzielnica, telefon, informacje o dzieciach, awatar), treści ogłoszeń i wiadomości oraz podstawowe dane techniczne niezbędne do działania aplikacji.';

  @override
  String get profilePrivacyPurposeTitle => '2. Cel przetwarzania';

  @override
  String get profilePrivacyPurposeBody =>
      'Dane wykorzystujemy do obsługi konta, publikowania ogłoszeń, kontaktu między użytkownikami, powiadomień o dopasowaniach oraz zapewnienia bezpieczeństwa i wsparcia.';

  @override
  String get profilePrivacyStorageTitle => '3. Przechowywanie i zdjęcia';

  @override
  String get profilePrivacyStorageBody =>
      'Dane przechowujemy w usłudze Supabase. Zdjęcia ogłoszeń są publiczne i dostępne pod adresem URL, dlatego nie umieszczaj na nich danych osobowych. Ogłoszenia i wiadomości przechowujemy do momentu ich usunięcia lub usunięcia konta.';

  @override
  String get profilePrivacySharingTitle => '4. Udostępnianie danych';

  @override
  String get profilePrivacySharingBody =>
      'Nie sprzedajemy danych. Korzystamy z dostawcy infrastruktury (Supabase). Dane mogą być ujawnione, gdy wymaga tego prawo.';

  @override
  String get profilePrivacyRightsTitle => '5. Twoje prawa';

  @override
  String get profilePrivacyRightsBody =>
      'Możesz edytować dane w profilu, usunąć ogłoszenia oraz usunąć konto w aplikacji. Masz prawo dostępu, poprawiania i usunięcia danych; w sprawach prywatności skontaktuj się z autorką aplikacji.';

  @override
  String get profilePrivacySecurityTitle => '6. Bezpieczeństwo i zmiany';

  @override
  String get profilePrivacySecurityBody =>
      'Stosujemy środki techniczne i organizacyjne chroniące dane, ale żadna transmisja w internecie nie jest w pełni bezpieczna. Politykę możemy aktualizować wraz z rozwojem aplikacji; o istotnych zmianach poinformujemy w aplikacji.';

  @override
  String get savedSearchesTitle => 'Obserwowane wyszukiwania';

  @override
  String get savedSearchesSaveCurrent => 'Zapisz bieżące wyszukiwanie';

  @override
  String get savedSearchesEmpty =>
      'Nie obserwujesz jeszcze żadnych wyszukiwań.';

  @override
  String get savedSearchesAllListings => 'Wszystkie ogłoszenia';

  @override
  String get savedSearchesDeleteTooltip => 'Usuń wyszukiwanie';

  @override
  String get savedSearchesSavedSnackbar => 'Wyszukiwanie zostało zapisane.';

  @override
  String get savedSearchesRemovedSnackbar => 'Wyszukiwanie zostało usunięte.';

  @override
  String savedSearchesFiltersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# filtra',
      many: '# filtrów',
      few: '# filtry',
      one: '# filtr',
    );
    return '$_temp0';
  }

  @override
  String get notificationsTitle => 'Powiadomienia';

  @override
  String get notificationsEmpty => 'Nie masz jeszcze powiadomień.';

  @override
  String get notificationsMarkAllRead => 'Oznacz wszystkie jako przeczytane';

  @override
  String get notificationsNewMessageTitle => 'Nowa wiadomość';

  @override
  String notificationsNewMessageBody(String listing) {
    return 'Nowa wiadomość w sprawie „$listing”.';
  }

  @override
  String get notificationsListingMatchTitle => 'Nowe ogłoszenie dla Ciebie';

  @override
  String notificationsListingMatchBody(String listing, String search) {
    return '„$listing” pasuje do obserwowanego wyszukiwania „$search”.';
  }

  @override
  String get notificationsListingWatchedTitle =>
      'Nowe dodanie do obserwowanych';

  @override
  String notificationsListingWatchedBody(String listing) {
    return 'Ktoś dodał Twoje ogłoszenie „$listing” do obserwowanych.';
  }

  @override
  String get notificationsReservationTitle => 'Nowa prośba o rezerwację';

  @override
  String get notificationsBroadcastTitle => 'Wiadomość od twórcy aplikacji';

  @override
  String notificationsReservationBody(String listing, String name) {
    return 'Twoje ogłoszenie „$listing” — $name prosi o rezerwację.';
  }

  @override
  String get notificationsReservationAcceptedTitle => 'Rezerwacja potwierdzona';

  @override
  String notificationsReservationAcceptedBody(String listing, String name) {
    return 'Twoja rezerwacja „$listing” została potwierdzona przez $name.';
  }

  @override
  String get notificationsReservationRejectedTitle => 'Rezerwacja odrzucona';

  @override
  String notificationsReservationRejectedBody(String listing) {
    return 'Twoja rezerwacja „$listing” została odrzucona.';
  }

  @override
  String get notificationsReservationUnknownName => 'ktoś';

  @override
  String get notificationsSettingsTitle => 'Powiadomienia';

  @override
  String get notificationsSettingsDescription =>
      'Wybierz, jak chcesz otrzymywać powiadomienia.';

  @override
  String get notificationsMessagesLabel => 'Nowe wiadomości';

  @override
  String get notificationsListingsLabel =>
      'Nowe ogłoszenia z obserwowanych wyszukiwań';

  @override
  String get notificationsWatchedLabel => 'Nowe dodania do obserwowanych';

  @override
  String get notificationsReservationsLabel => 'Nowe rezerwacje';

  @override
  String get reportDialogTitleListing => 'Zgłoś ogłoszenie';

  @override
  String get reportDialogTitleUser => 'Zgłoś użytkownika';

  @override
  String get reportDialogTitleMessage => 'Zgłoś wiadomość';

  @override
  String get reportReasonLabel => 'Powód';

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonProhibited => 'Zabroniony przedmiot';

  @override
  String get reportReasonFraud => 'Oszustwo';

  @override
  String get reportReasonOffensive => 'Nieodpowiednie treści';

  @override
  String get reportReasonOther => 'Inny powód';

  @override
  String get reportDetailsLabel => 'Szczegóły (opcjonalnie)';

  @override
  String get reportDetailsHint => 'Opisz, co jest nie tak';

  @override
  String get reportSubmitButton => 'Wyślij zgłoszenie';

  @override
  String get reportSuccess => 'Dziękujemy, zgłoszenie zostało wysłane.';

  @override
  String get listingShareTooltip => 'Udostępnij';

  @override
  String get listingMoreActionsTooltip => 'Więcej opcji';

  @override
  String get listingReportAction => 'Zgłoś ogłoszenie';

  @override
  String get chatThreadActionsTooltip => 'Opcje rozmowy';

  @override
  String get chatReportPeerAction => 'Zgłoś użytkownika';

  @override
  String get chatBlockPeerAction => 'Zablokuj';

  @override
  String get chatUnblockPeerAction => 'Odblokuj';

  @override
  String get chatBlockConfirmTitle => 'Zablokować użytkownika?';

  @override
  String get chatBlockConfirmBody =>
      'Ta osoba nie będzie mogła wysyłać Ci wiadomości.';

  @override
  String get chatBlockConfirmButton => 'Zablokuj';

  @override
  String get chatBlockSuccess => 'Użytkownik zablokowany.';

  @override
  String get chatUnblockSuccess => 'Użytkownik odblokowany.';

  @override
  String get chatDeleteConversationAction => 'Usuń rozmowę';

  @override
  String get chatDeleteConversationConfirmTitle => 'Usunąć rozmowę?';

  @override
  String get chatDeleteConversationConfirmBody =>
      'Rozmowa zniknie z Twojej listy. Druga osoba nadal widzi wiadomości.';

  @override
  String get chatDeleteConversationConfirmButton => 'Usuń';

  @override
  String get chatDeleteConversationSuccess => 'Rozmowa usunięta.';

  @override
  String get chatAttachPhotoTooltip => 'Dodaj zdjęcie';

  @override
  String get chatAttachmentUploadFailed => 'Nie udało się wysłać zdjęcia.';

  @override
  String get chatPhotoMessageLabel => 'Zdjęcie';

  @override
  String get errorMessageBlocked =>
      'Nie możesz wysłać wiadomości do tego użytkownika.';

  @override
  String get onboardingSkip => 'Pomiń';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingStart => 'Zaczynamy';

  @override
  String get onboardingSlide1Title => 'Kupuj i sprzedawaj lokalnie';

  @override
  String get onboardingSlide1Body =>
      'Znajdź rzeczy dla dzieci w swojej dzielnicy i sprzedaj to, czego już nie potrzebujesz - bez wysyłki i kurierów.';

  @override
  String get onboardingSlide2Title => 'Oddawaj to, z czego dzieci wyrosły';

  @override
  String get onboardingSlide2Body =>
      'Znajdź dom dla ubrań, zabawek i sprzętu, zamiast trzymać je w szafie.';

  @override
  String get onboardingSlide3Title => 'Wszystko dla rodziny w jednym miejscu';

  @override
  String get onboardingSlide3Body =>
      'Kupuj, sprzedawaj i oddawaj rzeczy dla dzieci w swojej dzielnicy. Dodawaj ogłoszenia i kontaktuj się z Mamami z Lublina.';

  @override
  String get onboardingSlide4Title => 'Bądź na bieżąco';

  @override
  String get onboardingSlide4Body =>
      'Obserwuj wyszukiwania i dostawaj powiadomienia, gdy pojawi się coś dla Ciebie.';

  @override
  String get listingSubcategoryPolishOnlyNote =>
      'Nazwy podkategorii są na razie dostępne tylko po polsku.';

  @override
  String listingReservationActiveNotice(String time) {
    return 'Przedmiot jest zarezerwowany do $time. Kupno i odbiór będą dostępne po zakończeniu rezerwacji.';
  }

  @override
  String get listingReservationPendingNotice =>
      'Twoja prośba o rezerwację czeka na potwierdzenie sprzedającego.';
}
