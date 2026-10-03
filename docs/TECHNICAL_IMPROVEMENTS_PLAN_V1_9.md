# Plan poprawek technicznych Flutter Template v1.9

Status: propozycja do przeglądu. Implementacja nie została rozpoczęta.

Data: 2026-09-12. Punkt odniesienia: branch `versions/v1.9`, commit `3a30e97`, wersja szablonu `1.9.2` w `pubspec.yaml`.

To dokument utrzymaniowy autora szablonu. Nie jest kolejnym etapem kursu, komendą dla osoby budującej aplikację ani powodem do zmiany `STATE.md`. Prace opisane poniżej wymagają osobnego polecenia implementacji.

## 1. Cel i granice

Usunąć problemy z izolacją sesji i zakupów, wyścigami asynchronicznymi, startem aplikacji oraz konfiguracją natywną. Zachować dotychczasową architekturę i zgodność z nagranymi materiałami kursu.

### Zachowania, które muszą zostać

- `start` i początek `home` nie wymagają osobnego automatycznego preflightu Flutter SDK; instalację prowadzą materiały kursowe.
- Przed etapem `supabase` aplikacja działa na lokalnych źródłach danych. Nie dodajemy `LOCAL_PREVIEW_MODE` ani innej flagi w `config/api-keys.json`.
- Początkowy Home pozostaje placeholderem do wyboru liczby wariantów w etapie `home`.
- Przed Supabase można otworzyć prawdziwy interfejs paywalla RevenueCat Test Store i sprawdzić zmianę Free/Pro.
- Po skonfigurowaniu Supabase wybór prawdziwych źródeł danych następuje automatycznie po pełnym restarcie/buildzie.
- Guest w prawdziwym Supabase może kupować Pro; upgrade guest na konto z e-mailem zachowuje `user.id`.
- Logowanie na inne istniejące konto nie scala kont ani danych.
- Stan Pro pozostaje trójwartościowy: `null` oznacza brak potwierdzonego wyniku, nie Free.
- Współdzielone profile nadal znajdują się w `shared_users`.
- Obecne nazwy i kolejność etapów kursu pozostają bez zmian.

### Poza zakresem

- Zmiany w v2.x, starym v1, backendzie platformy kursowej i endpointach synchronizacji postępu.
- Nowe migracje Supabase, RLS, RPC, Edge Functions, webhooki RevenueCat lub zmiana modelu kont.
- Migracja danych i zakupów preview do prawdziwego konta.
- Zmiana systemu nawigacji, Bloc/Cubit, get_it, injectable lub mechanizmu lokalizacji.
- Nowa baza offline, kolejka synchronizacji danych, ogólny system anulowania operacji, circuit breaker, crash reporting.
- Automatyczny restart procesu, naprawianie częściowo uruchomionych SDK i rollback rejestracji DI po błędzie startu.
- Aktualizacja wszystkich paczek, przejście z CocoaPods na SwiftPM lub zmiana wersji Fluttera/AGP/Gradle.
- Automatyczne pisanie testów widgetowych, uruchamianie testów integracyjnych, publikowanie aplikacji albo wykonywanie prawdziwych zakupów.

## 2. Co wiemy z audytu

W audycie wykonano `flutter analyze --no-pub` i `flutter test --no-pub test`: analizator był czysty, wszystkie 92 testy przeszły. Środowisko: Flutter `3.47.1`, Dart `3.13.1`.

To wynik istniejących testów, a nie dowód poprawności opisanych niżej scenariuszy. Nie wykonano buildów natywnych, testów urządzeniowych ani operacji na produkcyjnej bazie. Wyścigi rozpoznano w kodzie; przed poprawianiem należy odtworzyć je deterministycznie w testach jednostkowych.

| ID | Problem | Priorytet | Pakiet prac |
| --- | --- | --- | --- |
| A1 | `refresh()` może opublikować poprzednią sesję po wylogowaniu/przełączeniu | P1 | S1 |
| A2 | UI utrzymuje poprzednie konto podczas ładowania nowego principal | P1 | S1 |
| A3 | Po błędzie logowania RevenueCat uprawnienia mogą pochodzić z poprzedniego konta | P1 | S2 |
| A4 | Stare ponowienie `Purchases.logIn()` może nadpisać nowszą tożsamość | P1 | S2 |
| A5 | Preview i sklepowe RevenueCat mogą używać wspólnego `preview-guest-user` | P1, warunkowy | S3 |
| A6 | Bootstrap brakującego profilu może nadpisać imię wartością `null` | P2 | S4 |
| A7 | Wyjątek przed `runApp()` pozostawia tylko splash i log | P2 | S5 |
| A8 | Cubity profilu/preflight usuwania emitują po zamknięciu | P2 | S6 |
| A9 | `Podfile.lock` zawiera stare zależności RevenueCat mimo nowszych pluginów i integracji SwiftPM | P2, konfiguracja iOS | S7 |
| A10 | Kontrola podpisu release blokuje również debugowe zadania CI | P2 | S8 |
| A11 | Błędy sieci bywają mapowane na hasło/e-mail albo błąd nieznany | P2 | S9 |
| A12 | Baner offline obejmuje tylko trasę Home | P3 | S10 |

P1 oznacza pierwszą kolejność z uwagi na tożsamość użytkownika i zakupy. P2 oznacza błąd wymagający poprawki. P3 to mniejszy problem użytkowy. A5 dotyczy połączenia preview z kluczem sklepowym w odpowiednim wydaniu; sam lokalny preview jest zamierzony.

## 3. Reguły prostoty i sposób pracy

1. Najpierw test pokazujący konkretną regresję, potem najmniejsza poprawka. Dla konfiguracji natywnej zamiast testu Darta użyć zadania Gradle/CocoaPods.
2. Rozszerzać istniejące klasy. Nie wprowadzać osobnych `SessionManager`, `IdentityCoordinator`, event busów ani nowej warstwy use case.
3. Dla wyścigów używać lokalnej generacji operacji i porównania bieżącego użytkownika. Nie tworzyć biblioteki tokenów anulowania.
4. SDK RevenueCat ma jednego właściciela zmian tożsamości: istniejący `RevenueCatSubscriptionDataSource`.
5. Jeśli potrzebna jest serializacja wywołań SDK, wystarcza prywatny łańcuch `Future` w tym Data Source. Nie dodawać paczki do kolejek ani trwałych zadań w tle.
6. Nie dodawać nowych zależności runtime bez wykazania potrzeby. W testach zacząć od `mocktail`, `bloc_test`, `Completer` i mockowania istniejących kanałów Fluttera.
7. Każdy pakiet ma własny niewielki commit z testami. Wygenerowane pliki zmieniać wyłącznie generatorem i tylko wtedy, gdy zmieniły się ich źródła.
8. Nie naprawiać dodatkowych problemów stylistycznych zauważonych przy okazji. Nie podbijać wersji szablonu ani aplikacji w tych commitach.
9. Nie ukrywać błędów przez zwracanie `false`, pustego profilu lub przełączenie na fake. Logować oryginalny błąd, a UI przekazywać istniejący lub nowy precyzyjny `errorKey`.
10. Testy mają sprawdzać wynik widoczny dla warstw aplikacji, nie nazwy prywatnych pól ani dokładną liczbę wewnętrznych wywołań, jeżeli nie jest ona częścią zabezpieczenia.

## 4. Kolejność i podział na commity

| Pakiet | Proponowany commit | Zależności |
| --- | --- | --- |
| S1 | `fix(session): discard stale session results on account changes` | Brak |
| S2 | `fix(subscription): isolate RevenueCat identity and entitlements` | S1 |
| S3 | `fix(preview): isolate test billing from production purchases` | S2 |
| S4 | `fix(profile): preserve existing data during account bootstrap` | Brak |
| S5 | `fix(startup): surface initialization and configuration failures` | Uwzględnia politykę konfiguracji z S3 |
| S6 | `fix(profile): handle disposal during pending operations` | S1, aby zweryfikować automatyczne zamykanie tras |
| S7 | `fix(ios): align RevenueCat pods with Flutter dependencies` | Brak |
| S8 | `fix(android): defer CI signing checks to release tasks` | Brak |
| S9 | `fix(errors): classify transport failures before message heuristics` | Brak |
| S10 | `fix(connectivity): show offline banner across all routes` | Brak |

Nie dzielić S2 na commit przenoszący kod i późniejszy commit dopiero dodający zabezpieczenia. Przejściowy stan nie powinien osłabiać poprawności. S4, S7, S8 i S9 można przygotować równolegle w rozłącznych plikach. S1-S3 oraz S5 należy prowadzić kolejno, bo współdzielą kontrakty sesji, konfiguracji i DI.

Po każdym pakiecie sprawdzić diff i wykonać najwęższy zestaw testów. Pełny zestaw jednostkowy uruchomić na końcu połączonych prac. Nie robić zbiorczego `git add .`.

## 5. S1: nieaktualne wyniki i zmiana konta

### Miejsca w kodzie

- [SessionRepository](../lib/app/session/data/repositories/session_repository.dart): `refresh()`, `_buildSessionStream()`, `_startSessionStream()`, `dispose()`.
- [SessionCubit](../lib/app/session/presentation/cubit/session_cubit.dart): propagacja stanu i błędów.
- [SessionNavigationObserver](../lib/app/navigation/session_navigation_observer.dart): warunki czyszczenia stosu.
- [AppGate](../lib/app/router/app_gate.dart): istniejący `ValueKey(userId)`.
- Istniejące testy w `test/app/session/` i `test/app/navigation/session_navigation_observer_test.dart`.

### Docelowe zachowanie

- Po wylogowaniu żadne żądanie rozpoczęte wcześniej nie przywraca lokalnego stanu authenticated.
- Po przełączeniu z `user-1` na `user-2` UI nie używa profilu, e-maila ani Pro `user-1`.
- Późniejszy błąd starego żądania również nie zastępuje nowej sesji ekranem błędu.
- Upgrade guest zachowujący ID aktualizuje principal bez resetowania poddrzewa Home.
- Powtarzane `refresh()` są bezpieczne. Wygrywa bieżąca operacja dla bieżącego principal.

### Implementacja

1. Dodać do repozytorium licznik generacji aktywnej pracy. Unieważniać stare wyniki przy zmianie principal, zastąpieniu aktywnego odświeżenia i `dispose()`.
2. `refresh()` ma pobierać principal z `AuthRepository.currentPrincipal`, nie opierać identyfikacji wyłącznie na zapisanym stanie UI.
3. Po każdym `await`, przed publikacją wyniku albo błędu, sprawdzić generację, otwarcie kontrolera i zgodność principal. Uwzględnić ID, e-mail i `isAnonymous`, żeby odświeżenie nie cofało również upgrade'u tego samego ID.
4. Zostawić obecny kontrakt `Future<void> refresh()`. Nie wprowadzać globalnego cache ani drugiego repozytorium sesji. Samo `cancel()` subskrypcji nie anuluje rozpoczętych Future.
5. Na zdarzenie nowego, niepustego principal natychmiast opublikować sesję z jego ID/e-mailem/typem konta, `sharedUser: null` i `isPro: null`, zanim zaczną się odczyty zewnętrzne. Dalsze emisje uzupełniają dane tylko dla tego principal.
6. To wykorzystuje istniejące `UserSessionModel` i `SessionStatusModel`, bez nowego wariantu stanu. Przy zmianie ID istniejący observer usuwa poprzednie trasy, a `AppGate` wymienia poddrzewo. Nie emitować pośredniego `initial` jako sposobu na przełączenie konta: observer celowo ignoruje takie przejścia.
7. Dla tego samego ID zachować dane należące do tego użytkownika podczas ponownego podłączenia strumieni; zaktualizować pola principal. Nie tworzyć sztucznego przejścia Pro -> unknown -> Pro przy zwykłym odświeżeniu.
8. `null` principal ma natychmiast dawać unauthenticated. Token refresh niezmieniający principal nie powinien resetować ekranów.
9. Przejrzeć wywołania `refresh()` z retry i po paywallu. Błąd aktualnego odczytu nadal ma być obsłużony, błąd nieaktualnej operacji ma być zalogowany i pominięty. Nie pozwalać na nieobsłużony Future z callbacka UI.
10. W S2 przekazać nowy principal do warstwy zakupów przed uruchomieniem jej odczytów. S1 nie przenosi jeszcze SDK do nowej architektury.

### Testy regresyjne

Użyć sterowanych `Completer` i fałszywego repozytorium auth, które naprawdę potrafi emitować zmianę principal. Obecny fake w teście repozytorium ma stały principal i wymaga małego rozszerzenia.

| Scenariusz | Oczekiwany wynik |
| --- | --- |
| `refresh(user-1)`, następnie logout, następnie zakończenie pobrań | Ostatni stan pozostaje unauthenticated |
| `refresh(user-1)`, następnie login `user-2`, następnie stary wynik | Brak ponownej emisji `user-1` |
| Stare pobranie kończy się błędem po przełączeniu | Brak błędu nowej sesji |
| Dwa odświeżenia kończą się w odwrotnej kolejności | Starsze nie nadpisuje nowszego |
| Nowy principal, wolny profil i wolne RevenueCat | Od razu widoczne ID nowego konta, bez cudzych danych |
| Guest upgrade przy tym samym ID podczas refresh | `isAnonymous` nie wraca do starej wartości; Home nie jest resetowany |
| Zwykły token refresh tego samego principal | Brak resetu nawigacji |
| Zamknięcie repozytorium podczas pobrań | Brak emisji/błędu po zamknięciu |
| Dotychczasowy retry wygasłego Realtime JWT | Obecny test nadal przechodzi |

**Odbiór:** `SessionCubit`, nawigacja i `SessionRepository.current` opisują to samo konto; powrót Back z logowania nie odsłania działającego profilu poprzedniego konta podczas wolnego odczytu.

## 6. S2: jedna tożsamość RevenueCat i odczyty dla właściwego konta

### Miejsca w kodzie

- [RevenueCatSubscriptionDataSource](../lib/features/subscription/data/datasources/revenuecat_subscription_data_source.dart).
- [SubscriptionDataSource](../lib/features/subscription/data/datasources/subscription_data_source.dart), razem z fake.
- [SubscriptionRepository](../lib/features/subscription/data/repositories/subscription_repository.dart).
- [AuthRepository](../lib/features/auth/data/repositories/auth_repository.dart): usunięcie bezpośrednich zmian tożsamości RevenueCat przy logout/usunięciu konta oraz odpowiednie testy repozytorium auth.
- `SessionRepository`, `AppModule` i wygenerowana konfiguracja DI tylko w potrzebnym zakresie.
- [PaywallPresenter](../lib/app/paywall/presentation/paywall_presenter.dart), [AccountActionsCubit](../lib/app/profile/presentation/cubit/account_actions_cubit.dart), `PostAuthPaywallMixin`.
- Nowy `test/features/subscription/data/datasources/revenuecat_subscription_data_source_test.dart` oraz rozszerzenie istniejących testów sesji i restore.

### Właściciel i minimalny stan

Przenieść bezpośrednie `Purchases.logIn()` z `SessionRepository` do istniejącego RevenueCat Data Source. Usunąć obecną drugą ścieżkę zmian tożsamości przez `Purchases.logOut()` w `AuthRepository`, zgodnie z polityką poniżej. Repozytorium sesji zna tylko kontrakt `SubscriptionRepository`. Nie tworzyć osobnego serwisu tożsamości.

Data Source potrzebuje: aktualnie żądanego ID lub `null`, generacji, prywatnej serializacji zmian tożsamości oraz informacji o aktywnej operacji płatniczej. Nazwy pól pozostają szczegółem implementacji. Nie utrzymywać kolejki użytkowników historycznych ani harmonogramu ponowień w tle.

### Aktywacja użytkownika i logowanie SDK

1. Dodać wąską operację `setActiveUserId(String? userId)` do istniejącego kontraktu źródła/repozytorium. Tylko `SessionRepository` ustawia docelowe ID, włącznie z `null` przy logout. Ponowne ustawienie tego samego ID jest no-op; zwykły refresh i zmiana e-maila tego samego konta nie resetują generacji RevenueCat.
2. Aktywacja nowego ID zmienia cel synchronicznie, unieważnia stare odczyty i usuwa uprawnienia poprzedniego konta. Fake realizuje ten sam kontrakt bez SDK. `watchIsPro`, `getIsPro` i pozostałe wejścia sprawdzają aktualność przed `_controllerFor`: ten helper zamyka kontrolery innych kont, więc samo odrzucenie późniejszego wyniku nie wystarczy.
3. Zachować `ensureRevenueCatIdentity(userId)` do potwierdzania gotowości, ale nie pozwalać mu zmieniać docelowego użytkownika. Stare wywołanie z UI dla innego ID ma zwrócić brak gotowości.
4. Wszystkie `Purchases.logIn()` przechodzą przez jedno miejsce i wykonują się kolejno. Współbieżne prośby dla tego samego ID i generacji korzystają z trwającej synchronizacji. Zgodne chwilowo `Purchases.appUserID` nie oznacza gotowości, jeśli wcześniejszy login nadal trwa: najpierw poczekać na jego zakończenie, następnie uzgodnić bieżące ID i ponownie sprawdzić generację.
5. Zachować najwyżej istniejące trzy próby z opóźnieniami 500 ms i 1500 ms. Przed próbą, po opóźnieniu i po odpowiedzi sprawdzić generację/ID. Nie dodawać nieskończonego retry.
6. Rozpoczętego natywnego logowania nie można uznać za anulowane przez anulowanie subskrypcji Darta. Jeśli zakończy się po zmianie principal, nie publikować wyniku, a przed kolejnym odczytem/zakupem zsynchronizować SDK z najnowszym ID.
7. Logout czyści lokalnie aktywne ID i obserwowane uprawnienia. Usunąć istniejące `_logOutRevenueCat()` oraz jego wywołania w `AuthRepository.signOut()` i `deleteAccount()`, razem z nieużywanymi importami. Nie zastępować ich kolejnym wylogowaniem SDK poza bramką. Kolejny prawdziwy principal zostanie jawnie zalogowany przez `logIn`; przełączenie między własnymi ID nie wymaga pośredniego anonimowego ID RevenueCat. Bez aktywnego principal zakupy są niedostępne. [Przełączanie kont RevenueCat](https://www.revenuecat.com/docs/customers/identifying-customers#switching-accounts).

### Odczyty uprawnień

1. `getIsPro(userId)` i `_fetchAndEmitProStatus(userId)` nie mogą czytać wyniku dla przypadkowego aktualnego klienta SDK. Użyć jednego prywatnego helpera odczytu również dla callbacka i foreground; najpierw potwierdzić gotowość i zgodność docelowego ID z ID SDK.
2. Sprawdzić generację i tożsamość również po odczycie CustomerInfo. Dla streamu pominąć nieaktualną emisję; dla jednorazowego `Future<bool>` zakończyć błędem gotowości. Nie pozostawiać nierozwiązanego Future i nie zwracać wyniku poprzednika.
3. Stream nowego konta pozostaje `null` do uzyskania wiarygodnego wyniku. Błąd nie może dawać ani Pro poprzednika, ani sztucznego Free.
4. Dla odczytu jednorazowego zachować `Future<bool> getIsPro`; brak zgodnej tożsamości sygnalizować błędem mapowanym na `purchase_identity_not_ready`, nie `false`. W `SessionRepository.refresh()` potraktować brak wyniku subskrypcji niezależnie od poprawnego profilu: nie usuwać zalogowanej sesji, nie wymyślać uprawnienia i nie publikować wyniku starego użytkownika.
5. Ostatnie potwierdzone Pro można zachować przy przejściowym błędzie sieci tylko dla tej samej tożsamości. Po zmianie ID nie przenosić wartości.
6. Globalny callback CustomerInfo traktować jako sygnał do odświeżenia aktualnego klienta przez zabezpieczoną ścieżkę. Nie przepisywać bezpośrednio callbacka do kontrolera `_activeUserId`, ponieważ callback może być opóźniony.
7. Nie porównywać bezwarunkowo `CustomerInfo.originalAppUserId` z Supabase ID: aliasy RevenueCat mogą powodować poprawną różnicę. Aktualną tożsamość sprawdzać przez SDK. [Zasady identyfikacji RevenueCat](https://www.revenuecat.com/docs/customers/identifying-customers).
8. Koaleskować odświeżenia wyzwolone równocześnie przez foreground/callback. Nie budować osobnego cache; wykorzystać istniejący SDK i BehaviorSubject.
9. Nie tworzyć cyklicznego oczekiwania: synchronizacja ID nie może czekać na odczyt, który sam oczekuje na tę synchronizację. Jeśli trwająca płatność opóźnia przełączenie na nowe ID, jego odczyt jednorazowy kończy się błędem gotowości, a callback niczego dla niego nie publikuje. Zwolnienie bramki inicjuje uzgodnienie najnowszego ID i zabezpieczony odczyt.

### Paywall i restore

1. Oba wejścia mają korzystać z tej samej bramki tożsamości. Samo jednorazowe sprawdzenie ID, po którym stare zadanie może wykonać `logIn`, nie wystarcza.
2. Dodać do istniejącego kontraktu dwie wąskie operacje, np. `Future<bool> beginBilling(userId)` i `endBilling()`. Para należy do Presentera dla paywalla i do `AccountActionsCubit` dla restore. Istniejące `restorePurchases()` nie może drugi raz zajmować tej samej bramki wewnątrz Data Source. Nie tworzyć ogólnego mechanizmu transakcji.
3. Rozpoczęcie: odrzucić brak ID, nieaktualnego użytkownika i drugą równoczesną operację. Zarezerwować operację synchronicznie przed pierwszym `await`, zsynchronizować SDK, ponownie sprawdzić generację i dopiero wtedy zwrócić sukces. Nieudane rozpoczęcie sprząta wyłącznie własną rezerwację.
4. Od chwili dopuszczenia operacji do zakończenia natywnego Future nie wykonywać `logIn` dla innego konta. Zmianę docelowego ID zapamiętać i obsłużyć po zakończeniu operacji. Nie kolejkuj starych próśb zakupu do późniejszego wykonania.
5. Tylko udane `beginBilling` wymaga `endBilling()` w `finally`, także przy anulowaniu, wyjątku lub wcześniejszym wyjściu przez `!mounted`/`isClosed`. Odrzucone drugie kliknięcie nie może zwolnić pierwszej operacji. Nie zwalniać i nie zajmować bramki ponownie wewnątrz jednej operacji.
6. Presenter sprawdza `context.mounted` i inicjujące ID po oczekiwaniu, zanim wywoła natywne UI. `PostAuthPaywallMixin` pilnuje tego samego ID po oczekiwaniu na Pro oraz `endOfFrame`, a restore korzysta z już wstrzykniętego `AuthRepository.currentPrincipal`. Samo `isClosed` nie dowodzi, że konto nadal jest to samo.
7. Przy zmianie sesji podczas już rozpoczętej operacji nie pokazywać komunikatu sukcesu ani Pro na nowym koncie. Nie obiecywać anulowania zakupu, który sklep już rozpoczął. Najpierw domknąć natywną operację dla inicjującego ID, następnie uzgodnić aktualne ID.
8. Nie dodawać automatycznego restore, transferu zakupów ani modyfikacji ustawień transferu w dashboardzie RevenueCat.
9. Zwolnić bramkę przed zewnętrznym odświeżaniem sesji i komunikatem sukcesu; sprawdzić wtedy ponownie inicjujące ID. Nie oczekiwać pod zajętą bramką na operację, której ukończenie wymaga jej zwolnienia.

### Testy

Mockować kanał `purchases_flutter` przez mechanizmy `flutter_test`. Są to testy jednostkowe Data Source z fałszywą odpowiedzią SDK, nie testy widgetowe i nie transakcje w sklepie. Użyć prawidłowych minimalnych danych CustomerInfo dla wersji zapisanej w lockfile.

| Scenariusz | Oczekiwany wynik |
| --- | --- |
| Pro `user-1`, zmiana na `user-2`, wszystkie próby logowania SDK zawodzą | `user-2` nie dostaje Pro `user-1`; stream pozostaje unknown |
| Stara próba czeka na retry, nowy principal zostaje aktywowany | Stara próba nie jest ponawiana po zmianie generacji |
| Stare natywne `logIn` kończy się już po zmianie principal | Przed zakupem/odczytem SDK zostaje uzgodniony z nowym ID |
| SDK chwilowo wskazuje właściwe ID, ale wcześniejszy `logIn` jeszcze trwa | Zakup czeka na zakończenie i ponowną kontrolę, nie przechodzi skrótem |
| Spóźniony odczyt lub callback CustomerInfo starego konta | Brak emisji cudzych uprawnień |
| `originalAppUserId` jest poprawnym aliasem | Poprawne uprawnienie nie jest odrzucone tylko z powodu aliasu |
| Dwie prośby o synchronizację tego samego aktualnego konta | Brak konkurencyjnych zmian ID |
| Stare UI próbuje `ensure`/zakupu dla nieaktualnego ID | Operacja odrzucona, docelowe ID pozostaje nowe |
| Stary odczyt próbuje utworzyć kontroler po zmianie ID | Nie zamyka kontrolera aktualnego konta |
| Zmiana principal pomiędzy kontrolą a otwarciem paywalla | Nie otwiera się paywall dla nieaktualnej sesji |
| Zmiana principal podczas natywnego paywalla/restore | Brak podmiany SDK identity w środku operacji i brak sukcesu na nowym koncie |
| Błąd/anulowanie/dwa kliknięcia paywalla | Bramka zwolniona; najwyżej jedna natywna prezentacja |
| Drugie kliknięcie odrzucone, pierwsza operacja nadal trwa | Druga próba nie zwalnia rezerwacji pierwszej |
| Logout/usunięcie konta podczas płatności | Auth nie wykonuje bocznego `Purchases.logOut`; brak podmiany identity w natywnej operacji |
| Zmiana konta podczas oczekiwania w `PostAuthPaywallMixin` | Stara próba nie otwiera paywalla i nie pokazuje sukcesu dla nowego konta |
| Zwykły zakup/restore tego samego użytkownika | Aktualizacja Pro bez restartu |
| Data Source zostaje zamknięty z aktywnym listenerem | Listener/lifecycle/subskrypcje posprzątane, brak późnych emisji |

**Odbiór:** nie ma bezpośrednich zmian tożsamości RevenueCat poza uzgodnionym miejscem, również przez stare `logOut`. Testy obejmują rzeczywisty kod RevenueCat Data Source, a nie wyłącznie fake. Potwierdzenie działania natywnego paywalla wymaga późniejszego testu urządzeniowego.

## 7. S3: preview, które nadal pozwala testować paywall

### Miejsca w kodzie

- [AppConfig](../lib/core/config/app_config.dart), [RevenueCatConfig](../lib/core/config/revenuecat_config.dart).
- [AppModule](../lib/core/di/app_module.dart), `PreviewAuthDataSource` w `auth_data_source.dart`.
- `PreviewSharedUserDataSource` w `shared_user_data_source.dart`: dopasowanie seedowania do zmienionego ID.
- `HomePlaceholderScreen`, teksty w `lib/l10n/arb/app_en.arb` i `app_pl.arb`; ekran diagnostyczny tylko jeśli wymaga precyzyjnego powodu wyłączenia SDK.
- Testy konfiguracji RevenueCat, preview auth/profiles i DI.

### Polityka konfiguracji

| Supabase | Tryb buildu | Klucze RevenueCat | Wynik |
| --- | --- | --- | --- |
| Oba puste | Debug | Brak | Preview i dotychczasowy komunikat o kluczach |
| Oba puste | Debug | Klucz platformy + Test Store | Preview + prawdziwy paywall Test Store |
| Oba puste | Debug | Klucz platformy bez Test Store | Bez zakupów sklepowych; prośba o Test Store |
| Oba puste | Profile/release | Dowolne | Lokalny preview dostępny, sklepowe SDK/płatności wyłączone |
| Oba poprawnie skonfigurowane | Debug | Klucz platformy + Test Store | Supabase auth + Test Store |
| Oba poprawnie skonfigurowane | Profile/release | Poprawny klucz właściwego sklepu | Dotychczasowe sklepowe RevenueCat |
| Oba poprawnie skonfigurowane | Dowolny | Brak | Dotychczasowy fake subskrypcji, bez prawdziwych zakupów |
| Tylko jedno pole Supabase lub niepoprawny URL | Dowolny | Dowolne | Czytelny błąd konfiguracji startu w S5, bez cichego preview |

Nie zmieniać obecnej zasady wymagania klucza platformowego do konfiguracji debug RevenueCat. Nie dodawać flagi środowiska do JSON. Tryb danych wynika z kluczy Supabase; polityka płatności korzysta z niego oraz istniejącego trybu buildu.

### Implementacja

1. Rozszerzyć istniejące rozwiązywanie konfiguracji RevenueCat o informację o preview. Zablokować użycie kluczy sklepowych w preview zanim nastąpi `Purchases.configure()`.
2. Nie zastępować Test Store lokalną atrapą: kursant nadal ma widzieć i testować ten sam paywall.
3. Zastąpić globalne `preview-guest-user` i `preview-email-user` identyfikatorami z losowym składnikiem właściwym dla instalacji. Przykładowy format: `preview:<installation-id>:guest` oraz `preview:<installation-id>:registered`.
4. Zapisać wyłącznie losowy identyfikator instalacji w istniejącym `SharedPreferences`, pod jednym nowym kluczem. Generować go raz przy pierwszym preview, nie na każdy restart ani odczyt. Nie zapisywać tokenów, haseł czy fikcyjnej bazy kont.
5. Użyć standardowego generatora losowego z Darta i kodowania, bez nowej paczki UUID tylko dla tego zadania. Identyfikator ma zapobiegać przypadkowym kolizjom, nie służy jako sekret autoryzacji.
6. Przygotowanie ID włączyć w istniejącą fabrykę DI preview. Jeżeli zapis preferencji jest asynchroniczny, zaczekać w przygotowaniu zależności przed uruchomieniem sesji. Nie przełączać całego get_it na scope'y ani środowiska injectable.
7. Testy przekazują stały seed instalacji albo mock SharedPreferences. Nie utrwalać losowych wartości w snapshotach testów.
8. Dopasować lokalne seedowanie profilu do aktualnego preview user ID. Nie zmieniać kształtu kontraktu prawdziwego profilu.
9. Po uzupełnieniu Supabase używać prawdziwego `user.id`. Nie aliasować go automatycznie z fikcyjnym ID ani nie przenosić testowego Pro.
10. Dla zablokowanych płatności preview w profile/release pokazać precyzyjny komunikat: testowanie paywalla przed Supabase odbywa się w debug przez Test Store; płatności sklepowe wymagają prawdziwej konfiguracji auth. Nie informować błędnie, że brakuje wpisanego klucza RevenueCat.

### Testy i odbiór

- Test tabeli konfiguracji dla iOS i Androida; dotychczasowe zachowanie niewspieranych platform pozostaje.
- Dwie niezależne instalacje mają różne ID; restart tej samej zachowuje ID.
- Guest upgrade w preview zachowuje guest ID, a symulowany account switch używa drugiego ID tej samej instalacji.
- Seedowanie profilu, logout i ponowne wejście do preview nadal działają.
- W preview profile/release mock kanału potwierdza brak `configure`, `logIn`, paywalla i restore dla sklepu.
- Debug Test Store: zakup zmienia Free na Pro; ponowne uruchomienie tej samej instalacji nie gubi tożsamości testera.
- Po przejściu na Supabase brak danych lub uprawnień odziedziczonych z preview.

Ostatnie dwa scenariusze sprawdzić także na urządzeniu po osobnej zgodzie. Nie wykonywać prawdziwego płatnego zakupu jako części automatycznych testów.

## 8. S4: bootstrap profilu bez nadpisywania danych

### Zakres

- `SupabaseSharedUserDataSource.ensureSharedUser()` w [shared_user_data_source.dart](../lib/features/profiles/data/datasources/shared_user_data_source.dart).
- [AccountBootstrapRepository](../lib/features/auth/data/repositories/account_bootstrap_repository.dart): zachować responsywność po auth.
- Nowy test prawdziwej implementacji Data Source z mockowanym klientem/transportem. Test samego preview nie wystarcza.

### Implementacja

1. Zachować szybki odczyt istniejącego profilu i zwrot bez zapisu.
2. Jeśli go brakuje, wysłać atomowe utworzenie z `onConflict: 'id'` oraz `ignoreDuplicates: true`. Payload potrzebuje tylko `id`.
3. Nie używać zwykłego `upsertSharedUser({'id': ..., 'first_name': null})` dla bootstrapu. Metoda edycji profilu nadal może aktualizować `first_name` zgodnie z intencją użytkownika.
4. Po próbie utworzenia ponownie odczytać rzeczywisty rekord. Przy konflikcie nie zakładać, że API zwróciło wstawiony wiersz; nie doklejać bezwarunkowo `.select().single()` do operacji ignorującej duplikaty.
5. Jeśli końcowy odczyt nie zwróci rekordu, zgłosić/logować błąd zamiast zwracać fikcyjny profil jako sukces.
6. Nie dodawać RPC, transakcji aplikacyjnej, mutexa ani nowej migracji. Ochronę konfliktu zapewnia istniejący klucz główny tabeli. [Semantyka `ignoreDuplicates` w Supabase](https://supabase.com/docs/reference/dart/upsert).
7. Nie zmieniać triggerów auth ani polityk tabeli współdzielonej. Jeśli test na prawdziwym projekcie wykaże brak uprawnień, potraktować to jako osobny problem konfiguracji, nie rozszerzać automatycznie grants.

### Testy

- Istniejący profil z imieniem wraca bez modyfikacji.
- Brakujący profil powstaje z właściwym ID.
- Odczyt zwraca brak; w międzyczasie inny zapis tworzy imię; bootstrap ignoruje konflikt i zwraca zachowane imię.
- Dwie równoczesne próby bootstrapu nie nadpisują się i nie powodują fałszywego błędu konfliktu.
- Błąd zapisu/odczytu jest obsłużony; brak rekordu po zapisie nie daje pozornego sukcesu.

Nie budować rozbudowanej atrapy PostgREST. Zacząć od małych mocków używanych metod buildera. Jeśli test transportu wymaga bezpośredniego importu `http`, jawna zależność testowa jest dopuszczalna tylko dla tego testu; nie dodawać frameworka HTTP do kodu aplikacji.

## 9. S5: widoczny błąd startu

### Zakres

- [main.dart](../lib/main.dart), `AppConfig`, `configureRevenueCat()`, `configureDependencies()`.
- Jeden prosty nowy widok, np. `lib/app/ui/startup_failure_screen.dart`.
- ARB i testy walidacji konfiguracji/inicjalizacji. Bez nowego globalnego Cubita od startu aplikacji.

### Implementacja

1. Zachować `runZonedGuarded`, `FlutterError.onError` i zasadę tej samej strefy dla bindingu oraz `runApp`.
2. Oddzielić błędy przygotowania aplikacji od globalnych błędów runtime. Nie przełączać działającej aplikacji na ekran awarii startu przy każdym późniejszym wyjątku.
3. W istniejącym bootstrapie dodać lokalny `try/catch`. Przy sukcesie uruchomić `App`, przy błędzie pokazać mały widok błędu startu. Nie uruchamiać `App` z niekompletnym DI.
4. Widok awarii ma działać bez get_it, SessionCubit i Supabase. Zapewnić lokalizację przez istniejące delegaty ARB w minimalnym kontenerze `MaterialApp`; nie zagnieżdżać go w drugim `MaterialApp`.
5. Użytkownik widzi zlokalizowaną informację o etapie błędu i zalecenie ponownego uruchomienia aplikacji, a przy rozpoznanym problemie konfiguracji również wskazanie wymaganej korekty. Nie pokazywać tokenów, całego JSON ani stack trace. Surowy błąd i stack logować zgodnie z konwencją projektu, bez dodatkowego dumpu konfiguracji.
6. Dla Supabase rozróżnić: oba pola puste -> świadomy preview; jedno puste -> błąd; oba obecne -> walidacja struktury URL, następnie prawdziwa inicjalizacja. Nie sprawdzać poprawności klucza przez zgadywanie długości/JWT i nie odrzucać poprawnego legacy anon tam, gdzie obecny SDK go wspiera.
7. Walidacja URL ma sprawdzić poprawny URI, host i dozwolony schemat HTTP/HTTPS. Zachować możliwość lokalnego Supabase; nie wymagać domeny `supabase.co`. Do inicjalizacji przekazywać wartości po `trim()`.
8. Dla komunikatu wystarczy lokalna informacja, czy trwała konfiguracja Supabase, RevenueCat czy DI. Nie tworzyć osobnych obiektów opisujących etapy inicjalizacji ani globalnego kontrolera bootstrapu.
9. W tym pakiecie nie dodawać przycisku wykonującego ponownie cały bootstrap w działającym procesie. Częściowo uruchomione SDK i DI nie są automatycznie bezpieczne do ponownej inicjalizacji. Pełny restart procesu jest jawną drogą ponowienia.
10. Nie dodawać `getIt.reset()`, rekursywnego `main()`, paczki do restartowania aplikacji ani ręcznego rollbacku listenerów. Czytelny ekran błędu wystarcza do usunięcia regresji z audytu.
11. Zachować obecną obsługę wygasłego tokena oraz retry JWT w `SessionRepository`. Przenoszenie odświeżania do tła zmienia kolejność uruchamiania auth/Realtime i nie należy do tej poprawki widoczności wyjątków. Długie zawieszenie bez wyjątku wymaga osobnego odtworzenia przed rozszerzeniem zakresu.
12. Nie dodawać samego `Future.timeout` jako rzekomego anulowania inicjalizacji. Przeterminowany Future może nadal zakończyć się później; nie uruchamiać równoległej drugiej konfiguracji tego samego SDK.

Klucze pochodzą z `--dart-define-from-file`, a nie z odczytu JSON w runtime. Po zmianie pliku konfiguracji potrzebny jest ponowny build/pełne uruchomienie z odpowiednimi defines. Samo zamknięcie i otwarcie już skompilowanej aplikacji nie wczyta zmienionego JSON. Dla przejściowego błędu inicjalizacji wystarczy ponownie uruchomić proces.

### Testy i odbiór

- Walidacja: obie wartości puste, jedna pusta, białe znaki, błędny URI, poprawny hosted URL, poprawny lokalny URL.
- Błąd Supabase, RevenueCat i DI osobno kończy się kontrolowaną informacją o awarii startu.
- Po wyjątku nie uruchamia się `App` ani dalsza inicjalizacja wymagająca niegotowych zależności.
- Ekran błędu nie uruchamia automatycznych ponowień, drugiego klienta ani kolejnych listenerów.
- Błąd po uruchomieniu właściwej aplikacji nie resetuje jej do bootstrapu.
- Testy jednostkowe dotyczą walidacji i prostego wyboru wyniku bootstrapu. Jeżeli do kontrolowanego rzucenia wyjątku potrzebny jest punkt podmiany, wystarczy funkcja przyjmująca trzy istniejące operacje; nie dodawać rejestru etapów i osobnych klas inicjalizatorów. Widok sprawdzić ręcznie, bez `testWidgets` bez osobnej prośby.
- Kontrolowana błędna konfiguracja na urządzeniu daje widok błędu, a nie nieruchomy splash. Brak kluczy nadal daje początkowy Home preview.

## 10. S6: zamykanie ekranów i trwające operacje

### Zakres

- [ProfileCubit](../lib/features/profiles/presentation/cubit/profile_cubit.dart).
- [DeleteAccountPreflightCubit](../lib/app/profile/presentation/cubit/delete_account_preflight_cubit.dart).
- `ProfileScreen` i `DeleteAccountConfirmationScreen` tylko w zakresie zachowania podczas pracy.
- Istniejące testy obu Cubitów; testy AccountActionsCubit, jeśli zmieni się jego zachowanie UI.

### Implementacja

1. Po `await` oraz w `catch` sprawdzać `isClosed` przed `emit`. Zamknięcie ma kończyć obsługę wyniku, nie wywoływać drugiego błędu w `catch`.
2. Profil podczas zapisu ma blokować pola, akcje i zwykłą nawigację Back, niezależnie od tego, czy wpisane imię różni się od zapisanego.
3. `PopScope` musi faktycznie przebudowywać się po zmianie `ProfileState.isSaving`; samo dopisanie warunku poza `BlocBuilder` nie wystarczy. Obecną obsługę niezapisanych zmian zachować.
4. Automatyczne usunięcie trasy po zmianie sesji nadal może nastąpić, więc blokada Back nie zastępuje kontroli `isClosed`.
5. Podczas samego odczytu preflight usuwania pozwolić użytkownikowi wrócić. Po powrocie wynik zapytania ma zostać pominięty.
6. Podczas faktycznej operacji usunięcia konta zablokować ponowne potwierdzenie i zwykłe Back; automatyczne zakończenie sesji obsługuje istniejąca nawigacja.
7. `retry()` preflight ma mieć prostą ochronę przed równoległym odczytem. Bez ogólnego request managera.
8. Nie zmieniać biznesowego znaczenia globalnego usuwania konta ani procedury potwierdzania wpływu na inne aplikacje.

### Testy

- Zamknięcie ProfileCubit przed sukcesem oraz przed błędem zapisu: brak późnych emisji/wyjątków.
- Zamknięcie preflight przed sukcesem oraz przed błędem odczytu: brak późnych emisji/wyjątków.
- Dwa równoczesne retry nie tworzą dwóch konkurencyjnych operacji.
- Zwykły sukces i błąd nadal dają dotychczasowy stan.
- Ręcznie: Save bez zmiany imienia blokuje Back do zakończenia; po błędzie można dalej edytować; preflight można opuścić podczas ładowania.

## 11. S7: spójne zależności natywne iOS

### Stan bazowy

[pubspec.lock](../pubspec.lock) wybiera `purchases_flutter` i `purchases_ui_flutter` `10.2.3`. [ios/Podfile.lock](../ios/Podfile.lock) ma pluginy `10.0.1` i `PurchasesHybridCommon`/`PurchasesHybridCommonUI` `18.1.0`. Podspecy wybranych pluginów wymagają natywnych bibliotek `18.14.1`.

Projekt ma już śledzoną integrację SwiftPM. Bieżące lokalne metadane kierują RevenueCat przez SwiftPM, natomiast symlinki CocoaPods nadal wskazują starsze pluginy. Dlatego poprawnym wynikiem odświeżenia może być usunięcie nieużywanych wpisów RevenueCat z `Podfile.lock`, nie podniesienie ich wersji.

Te liczby służą do odtworzenia niespójności z audytu. Przed wykonaniem pakietu ponownie odczytać aktualny lockfile, manifesty i wygenerowane wskazania pluginów. Nie kodować tych wersji ręcznie i nie wnioskować, że każdy obecny build iOS musi się nie udać.

### Procedura

1. Odczytać konfigurację projektu i lokalnego SDK, `pubspec.lock`, metadane pluginów oraz podspecy/manifesty wybranych wersji. Nie wykonywać `flutter pub upgrade` i nie zmieniać globalnego `flutter config`.
2. Odświeżyć narzędziowe pliki wygenerowane na podstawie istniejącego lockfile, potem spróbować zwykłej instalacji. Polecenia z głównego katalogu projektu:

   ```bash
   flutter pub get --enforce-lockfile
   pod install --project-directory=ios
   ```

3. Ponownie sprawdzić faktycznie wybrany manager pluginów. Przy zachowanym SwiftPM usunąć przez narzędzia nieużywane pody RevenueCat; nie dodawać drugiej kopii SDK przez CocoaPods. Usunięcie innych wpisów pluginów już obsługiwanych przez SwiftPM jest dopuszczalne po sprawdzeniu każdego z nich. [Integracja SwiftPM i fallback CocoaPods we Flutterze](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers).
4. Tylko jeśli odświeżona konfiguracja rzeczywiście używa RevenueCat przez CocoaPods, a `pod install` zgłasza konflikt wersji, odblokować tę grupę zależności:

   ```bash
   pod update purchases_flutter purchases_ui_flutter PurchasesHybridCommon PurchasesHybridCommonUI RevenueCat RevenueCatUI --no-repo-update --project-directory=ios
   ```

5. Jeśli brakuje wymaganych lokalnych speców, ponowić tę samą nazwaną aktualizację bez `--no-repo-update`. Nie używać samego `pod update`, kasowania lockfile ani ręcznych pinów natywnego SDK. [Różnica między install i update](https://guides.cocoapods.org/using/pod-install-vs-update.html).
6. Przejrzeć diff: wymagane usunięcia, wersje i checksumy muszą wynikać z istniejącego lockfile Darta i wybranej integracji. Nie zmieniać `pubspec.yaml`, `pubspec.lock`, deployment target iOS 16 ani ustawień SwiftPM. Nie dołączać przypadkowej migracji projektu Xcode.
7. Sprawdzić odtwarzalność instalacji i kompilację:

   ```bash
   pod install --deployment --project-directory=ios
   xcodebuild -resolvePackageDependencies -workspace ios/Runner.xcworkspace -scheme Runner
   flutter build ios --simulator --debug --no-pub
   git diff --check
   git diff --stat
   ```

8. `pod install --deployment` ma przejść bez zmiany odświeżonego lockfile. Przejrzeć rozwiązaną wersję SwiftPM, ale nie dodawać ignorowanego obecnie `Package.resolved` do Git. RevenueCat ma trafiać do buildu jedną ścieżką, bez podwójnych modułów.
9. W raporcie nazwać faktycznie zweryfikowaną integrację. Jeśli RevenueCat obsługuje SwiftPM, poprawny wynik oznacza usunięte stare pody i działający build SwiftPM z CocoaPods dla pozostałych pluginów. Nie deklarować na tej podstawie osobnego testu pełnego fallbacku CocoaPods. Nie dodawać macierzy dwóch managerów jako warunku tej małej poprawki.

**Commit:** oczekiwany zakres to `ios/Podfile.lock`. Inne wygenerowane pliki tylko po wyjaśnieniu bezpośredniej konieczności; nie śledzić lokalnych ścieżek, cache ani symlinków. Samo rozwiązanie zależności nie zastępuje udanej kompilacji.

## 12. S8: podpis Androida wyłącznie dla właściwych zadań

### Zakres

[android/app/build.gradle.kts](../android/app/build.gradle.kts). Aktualny punkt odniesienia: AGP `8.11.1`, Gradle `8.14`.

### Wymagane zachowanie

| Środowisko i zadanie | Podpis release | Wynik |
| --- | --- | --- |
| Lokalnie, debug | Brak | Działa jak obecnie |
| Lokalnie, release | Brak | Zachowany obecny fallback do debug signing |
| CI, `help`, `assembleDebug`, `lintDebug` | Brak | Brak błędu wymagającego podpisu release |
| CI, natywne testy jednostkowe debug | Brak | Nie potrzebują klucza release |
| CI, prace zależne od `preReleaseBuild`, w tym APK/AAB release | Brak/niekompletny | Czytelna odmowa przed pracą wariantu release |
| CI, APK/AAB release | Poprawny | Podpis przez wskazaną konfigurację |

### Minimalna poprawka

1. Rozwiązać cztery wartości podpisu raz. Zachować pierwszeństwo `key.properties` przed istniejącymi zmiennymi Codemagic dla każdego pola osobno. Brak/puste pole w properties pozwala użyć odpowiednika `CM_*`.
2. Używać `isNullOrBlank` do walidacji. Nie przycinać ani zmieniać niepustych haseł i aliasu; sprawdzenie pustki nie oznacza normalizacji sekretu.
3. Usunąć wyjątek rzucany podczas konfiguracji `buildTypes.release`. W CI wybierać release signing config również przy niekompletnych danych, nigdy debug fallback. Poza CI zachować obecny fallback przy braku kompletnej konfiguracji. Kompletna konfiguracja ze złą ścieżką ma dawać błąd, nie cichy fallback.
4. Do istniejącego zadania `preReleaseBuild` dodać `doFirst` przez leniwe `tasks.matching { it.name == "preReleaseBuild" }.configureEach`. Nie tworzyć dodatkowego zadania ani pluginu. Walidacja wykonuje się dopiero po wejściu tego zadania do wykonywanego grafu.
5. Gdy CI wymaga podpisu lub lokalnie wybrano kompletną konfigurację release, sprawdzić cztery niepuste wartości oraz to, że keystore jest istniejącym, czytelnym zwykłym plikiem. W błędzie podawać nazwy brakujących pól albo ogólny problem pliku, nigdy wartości sekretów.
6. Nie opierać całej kontroli na `validateSigningRelease`: zainstalowany AGP nie rejestruje go dla niekompletnej konfiguracji podpisu. Nie analizować też `startParameter.taskNames` przez `contains("release")`, bo agregaty i skróty nazw mogą ominąć taką kontrolę.
7. W akcji zadania korzystać z wcześniej obliczonych wartości i pliku, nie odwołań do `Project`/obiektu Android DSL. Zachować rozwiązywanie `file(storeFile)` względem modułu `android/app` i obecną definicję CI (`CI == "true"`). [Ograniczenia Gradle podczas wykonywania zadań](https://docs.gradle.org/current/userguide/upgrading_version_8.html).
8. Nie tworzyć `buildSrc`, frameworka TestKit, nowego skryptu podpisującego ani nowej konfiguracji CI. Po przyszłej aktualizacji AGP zweryfikować nazwę i zależności tego zadania.

Świadomy kompromis: `preReleaseBuild` obejmuje także kompilację i testy wariantu release, jeśli od niego zależą. W CI wymagają więc konfiguracji release. Obecny problem dotyczy blokowania debugowych zadań; nie ma potrzeby budować bardziej złożonego rozróżnienia wszystkich zadań release wyłącznie na zapas.

### Weryfikacja

Polecenia z głównego katalogu projektu, w kontrolowanym środowisku bez rzeczywistego `key.properties` i czterech zmiennych `CM_*`:

| Sprawdzenie | Polecenie | Oczekiwany wynik |
| --- | --- | --- |
| Konfiguracja i przygotowanie debug bez podpisu | `CI=true ./android/gradlew -p android help :app:preDebugBuild` | Sukces bez żądania klucza release |
| Debug CI | `CI=true ./android/gradlew -p android :app:assembleDebug :app:testDebugUnitTest :app:lintDebug` | Nie wymaga podpisu release |
| Brak lub błędna konfiguracja testowa | `CI=true ./android/gradlew -p android :app:preReleaseBuild` | Czytelny błąd walidacji |
| Podłączenie walidacji do APK/AAB | `CI=true ./android/gradlew -p android :app:assembleRelease :app:bundleRelease --dry-run` | Obie ścieżki zawierają `preReleaseBuild`; dry-run nie wykonuje walidacji |
| Rzeczywisty artefakt | `CI=true ./android/gradlew -p android :app:assembleRelease :app:bundleRelease` | Brak danych daje błąd; kompletna testowa konfiguracja daje podpisane APK/AAB |

Dodatkowo sprawdzić agregat `:app:assemble`, brak każdego pola, puste pole, fallback pustego properties do środowiska, pierwszeństwo properties, nieistniejący plik, katalog zamiast pliku oraz brak prawa odczytu. Usunięcie wyłącznie testowego keystore po wcześniejszym sukcesie również ma zostać wykryte.

Hasło lub alias mogą być niepuste, ale błędne. To weryfikuje faktyczne podpisywanie, nie sama kontrola pliku. Podpisy gotowych artefaktów sprawdzić przez `apksigner verify --print-certs` i `jarsigner -verify -verbose -certs`, porównując certyfikat z przygotowanym testowym kluczem. Nie odczytywać produkcyjnych sekretów dla tej weryfikacji. Lokalny debug i lokalny release bez konfiguracji zachowują dotychczasowe działanie.

Nie usuwać prywatnego `key.properties` użytkownika w celu symulacji braku konfiguracji. Użyć kontrolowanego katalogu roboczego poza aktywnym repo albo już dostępnego czystego środowiska CI, bez tworzenia nowego brancha.

## 13. S9: błędy transportu przed heurystyką hasła i e-maila

### Zakres

[lib/shared/error_messages.dart](../lib/shared/error_messages.dart), istniejący `test/shared/error_messages_test.dart`. Testy odpowiednich Cubitów rozszerzyć tylko jeśli zmieni się ich obserwowalne zachowanie.

### Implementacja

1. Zachować pierwszeństwo rozpoznanych kodów biznesowych Auth, np. `invalid_credentials`, `email_exists`, `weak_password`.
2. Rozpoznawać rzeczywiste błędy transportu przed ogólnymi warunkami `message.contains('email')` i `message.contains('password')`.
3. Obsłużyć timeout, błąd socket/DNS i typowy wyjątek klienta HTTP. W `AuthRetryableFetchException` rozróżnić błąd transportu od odpowiedzi serwera 5xx; nie każdy retryable error oznacza brak internetu.
4. Dla owijających wyjątków SDK dodać wyłącznie potrzebne sygnatury, np. `SocketException`, `Failed host lookup`, `Connection refused`, `Connection reset`, `TimeoutException`. Nie budować parsera wszystkich komunikatów wszystkich bibliotek.
5. Użyć istniejącego `network_error` i lokalizacji. Nie wprowadzać nowych tekstów dla każdego kodu systemowego.
6. Jeżeli potrzebny jest typ `ClientException`, zadeklarować bezpośrednią zależność albo skorzystać z istniejącego typu SDK; nie opierać importu produkcyjnego na przypadkowej zależności transytywnej. Zachować kompilowalność dotychczas obsługiwanych celów.
7. Poza rozpoznanymi przypadkami zachować fallback do `unknown_error`. Nie pokazywać użytkownikowi surowego adresu żądania ani jego parametrów.

### Testy

- DNS/socket bez dosłownego słowa `network` -> `network_error`.
- Błąd transportu zawierający URL z `grant_type=password` -> `network_error`, nie `password_error`.
- Błąd transportu zawierający w treści `email` -> `network_error`, nie `email_error`.
- Timeout i przerwane połączenie -> `network_error`.
- Prawdziwe `invalid_credentials`, `weak_password` i konflikt e-maila zachowują znaczenie.
- Auth retryable 5xx z błędem backendu nie jest automatycznie diagnozowane jako brak sieci.
- Dotychczasowe mapowanie resetu OTP, konfiguracji `shared_users` i usuwania konta pozostaje poprawne.

## 14. S10: baner offline na wszystkich trasach

### Zakres

[lib/app/app.dart](../lib/app/app.dart), [ConnectivityBanner](../lib/features/connectivity/presentation/widgets/connectivity_banner.dart). Nie przepisywać repozytorium łączności.

### Implementacja

1. Przenieść pojedynczy `ConnectivityBanner` z właściwości `home` do `MaterialApp.builder`, tak aby obejmował przekazany przez Fluttera `child`, czyli Navigator i jego trasy. [Kontrakt `MaterialApp.builder`](https://api.flutter.dev/flutter/material/MaterialApp/builder.html).
2. W `home` pozostawić właściwy shell aplikacji. Nie tworzyć drugiego Navigatora i nie owijać każdej trasy osobno.
3. Zachować globalny ConnectivityCubit, lokalizację, animację banera, przycisk retry i neutralne zachowanie stanu unknown.
4. Sprawdzić SafeArea, wysokość banera, przewijanie formularzy i klawiaturę. Status bar oraz treść aplikacji nie mogą otrzymać podwójnego niezamierzonego odstępu.
5. Baner nie blokuje interakcji ani nie zmienia zasad obsługi błędów w formularzach.
6. Natywne okno paywalla może być poza drzewem Fluttera. Nie obiecywać wyświetlania Flutterowego banera nad natywnym interfejsem sklepu.

### Odbiór

Ręcznie sprawdzić offline/online na Home, Profile, Login, resecie hasła i ekranie potwierdzenia usunięcia konta, także z otwartą klawiaturą i dialogiem Fluttera. Baner ma pojawiać się raz i nie powodować overflow. Testy widgetowe dodać dopiero po osobnej prośbie.

## 15. Małe korekty instrukcji kursowych

Zmieniać dokumentację razem z pakietem, który rzeczywiście zmienia opisywane zachowanie. Nie renumerować etapów, nie dodawać aliasów i nie aktualizować postępu na platformie.

| Plik | Potrzebna korekta |
| --- | --- |
| [04_supabase/07_supabase-api-keys-fill.md](commands/04_supabase/07_supabase-api-keys-fill.md) | Oba pola muszą być uzupełnione; pełny restart; brak przenoszenia testowego Pro z preview |
| [04_supabase/10_supabase-checklist.md](commands/04_supabase/10_supabase-checklist.md) | Potwierdzenie prawdziwego auth po restarcie, bez podmieniania poprawnych źródeł na fake w razie błędu |
| [11_revenuecat/11_api-keys.md](commands/11_revenuecat/11_api-keys.md) | Zachować istniejące klucze; bez nowej flagi trybu preview |
| [11_revenuecat/12_debug-verify.md](commands/11_revenuecat/12_debug-verify.md) | Test Store oraz poprawna tożsamość; test przed Supabase nadal możliwy |
| [11_revenuecat/13_test-scenarios.md](commands/11_revenuecat/13_test-scenarios.md) | Scenariusz zmiany konta i brak dziedziczenia Pro poprzednika |
| [08_publish/08_publish-codemagic.md](commands/08_publish/08_publish-codemagic.md) | Krótkie sprawdzenie kompletnej konfiguracji Supabase przed sklepowym wydaniem, jeśli potrzebne po S3/S5 |

Nie dopisywać pełnego opisu mechanizmów synchronizacji do promptów kursowych. Wystarczy zachowanie, które kursant ma zweryfikować. Placeholder Home przed `home` pozostaje obsługiwany; nie wymagać tam wejścia do Profile, którego jeszcze nie udostępnia.

## 16. Weryfikacja implementacji

### Przygotowanie

1. Ponownie przeczytać najbliższe `AGENTS.md`, potwierdzić katalog Git i aktywny branch `versions/v1.9`.
2. Sprawdzić status oraz HEAD; nie zakładać, że snapshot `3a30e97` nadal jest aktualny. Istniejące zmiany użytkownika zachować.
3. Sprawdzić SDK i zgodność `.dart_tool/package_config.json` z `pubspec.lock`. Nie wykonywać masowego upgrade'u, żeby tylko uruchomić testy.
4. Nie czytać `.env`, `config/api-keys.json` ani prywatnych sekretów, jeśli dany test ich nie wymaga. Do testów używać jawnie fikcyjnych wartości.

### Komendy po zmianach Darta

Poniższe komendy dotyczą przyszłej implementacji. Nie wykonywać generatorów w ramach samego przygotowania tego planu.

```bash
# Tylko gdy zmieniły się modele Freezed lub rejestracje injectable:
dart run build_runner build -d

# Tylko gdy zmieniły się ARB:
flutter gen-l10n

# Po pakiecie zawierającym Dart:
flutter analyze --no-pub

# Przykładowy zakres regresji S1-S3; uruchamiać adekwatnie do zmian:
flutter test --no-pub test/app/session test/app/navigation test/features/subscription test/core

# Końcowa kontrola istniejących i nowych testów jednostkowych:
flutter test --no-pub test

git diff --check
git status --short
```

Nowe pliki testów mają trafiać do `test/`. Nie nazywać testów z mockowanym SDK testami integracyjnymi. Nie dodawać `testWidgets`, nie uruchamiać `integration_test/` ani urządzeniowego E2E bez osobnej zgody.

### Deterministyczne sprawdzanie wyścigów

- Sterować kolejnością przez `Completer`, a nie przypadkowe `sleep` liczone w sekundach.
- W teście sprawdzać wszystkie istotne emisje, nie tylko ostatni stan, bo krótkie pokazanie cudzego Pro też jest regresją.
- Zbierać błędy streamów i Future, aby test nie przechodził mimo późnego wyjątku.
- Usuwać listener native SDK, zamykać kontrolery i czyścić DI w teardown tylko w zakresie utworzonym przez test.
- Nie dodawać automatycznych testów każdej możliwej permutacji. Wystarczą scenariusze z tabel i ich istotne granice.

### Osobna weryfikacja urządzeniowa po zgodzie

| Scenariusz | Co potwierdzić |
| --- | --- |
| Świeża instalacja bez kluczy Supabase/RevenueCat | Placeholder Home, Free, czytelny komunikat przy Upgrade |
| Preview z Test Store | Prawdziwy paywall, Free -> Pro, Pro po restarcie |
| Druga niezależna instalacja preview | Nie dziedziczy tożsamości i zakupów testowych pierwszej |
| Preview profile/release z kluczem sklepu | Brak uruchomienia płatności sklepowych, precyzyjny komunikat |
| Uzupełnienie Supabase i pełny restart | Prawdziwy auth; brak testowego profilu/Pro |
| Guest -> rejestracja na tym samym ID | Zachowana sesja/dane i brak resetu Home |
| Guest/registered -> inne istniejące konto | Natychmiastowe usunięcie poprzednich tras i danych |
| Błąd RevenueCat podczas zmiany konta | Brak cudzego Pro i zakupów dla niezgodnego ID |
| Błąd startu, potem ponowne uruchomienie procesu | Widoczny błąd zamiast splasha; brak prób częściowego restartowania SDK |
| Słaba sieć, Back podczas preflight | Brak późnych wyjątków |
| Offline na dodatkowych trasach | Baner widoczny raz, błędy transportu poprawnie opisane |

Używać kont i środowisk testowych. Operacji usuwania prawdziwych kont, zakupu produkcyjnego i publikacji w sklepach nie traktować jako domyślnej weryfikacji. Build bez podpisu lub same testy jednostkowe nie potwierdzają poprawności płatności na urządzeniu.

## 17. Checklista zakończenia przyszłych prac

- [ ] S1: stare wyniki i błędy nie przywracają poprzedniej sesji.
- [ ] S2: jedna ścieżka zmian RevenueCat identity; brak cudzych uprawnień i konkurujących operacji płatniczych.
- [ ] S3: zachowany paywall Test Store przed Supabase, oddzielne ID instalacji, brak sklepowych płatności preview.
- [ ] S4: atomowe tworzenie profilu nie nadpisuje danych.
- [ ] S5: kontrolowany błąd startu i jasna droga ponownego uruchomienia, bez cichego fallbacku błędnej konfiguracji.
- [ ] S6: brak emisji po zamknięciu i poprawne blokady interakcji.
- [ ] S7: lockfile odzwierciedla rzeczywistą integrację iOS; stabilna instalacja i udany build bez podwójnego RevenueCat.
- [ ] S8: debug CI działa bez podpisu release; artefakty release CI wymagają podpisu.
- [ ] S9: transport klasyfikowany przed ogólnymi heurystykami pól formularza.
- [ ] S10: pojedynczy baner offline obejmuje wszystkie trasy Fluttera.
- [ ] Skorygowano tylko bezpośrednio powiązane instrukcje kursowe.
- [ ] Analizator i odpowiednie testy przeszły; wyniki urządzeniowe opisano osobno od testów z mockami.
- [ ] Diff nie zawiera sekretów, niepowiązanych zmian, upgrade'ów ani zmian w innych liniach template.
- [ ] Każdy gotowy pakiet ma osobny commit; zakres publikacji repozytorium jest zgodny z aktualnym poleceniem użytkownika.

Jeżeli podczas implementacji pojawi się potrzeba nowej migracji, backendowego endpointu albo większej przebudowy architektury, zatrzymać rozszerzanie tego zakresu i opisać konkretną przyczynę. Żaden punkt tego planu nie wymaga tego z góry.
