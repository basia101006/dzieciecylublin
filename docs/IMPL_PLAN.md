# Plan implementacji MVP — Dziecięcy Lublin

## 1. Cel i decyzje zakresowe

Celem jest lokalny marketplace dla Mam z Lublina: przeglądanie, wyszukiwanie i filtrowanie ogłoszeń po dzielnicach, dodawanie własnych ogłoszeń ze zdjęciami, kontakt kupujący–sprzedający oraz odbiór osobisty bez wysyłki. Aplikacja ma działać dla gościa bez limitów; założenie konta służy tylko zachowaniu danych po zmianie urządzenia lub reinstalacji.

Stan wyjściowy jest inny niż zakłada etap `plan`: repozytorium zawiera już działający marketplace, czat, powiadomienia, profil, onboarding, moderację i migracje Supabase. Ten plan jest więc planem domknięcia i utwardzenia istniejącego MVP, a nie budową od zera.

### Decyzje zakresowe

1. **MVP to marketplace.** Ekrany Sprzedam, Oddam i Kupię są jedynymi modułami Home w wydaniu. Pozostałe kafle (atrakcje, wydarzenia, edukacja, sklepy stacjonarne, forum, zdrowie, korepetycje, zajęcia dodatkowe, nianie) są poza MVP i nie mogą być widoczne jako „wkrótce”.
2. **Home zachowuje język wizualny** z `home_screen.dart` i `DESIGN.md` (jasne tło, niebieskie kapsułki, wyśrodkowany `Wrap`), ale pokazuje trzy realne tryby marketplace zamiast dziesięciu kafli, z których dziewięć nie ma danych.
3. **Brak płatnego planu i zakupów w MVP.** Wszystkie wejścia, teksty i ekrany związane z płatnym planem, przywracaniem zakupów i bramkowaniem modułów są usuwane z widocznego UI. Kod modułu może pozostać uśpiony poza routingiem, ale nie może być osiągalny ani wspominany w interfejsie.
4. **Brak sztucznych funkcji.** Usuwamy generator opisu AI, opcję dostarczania e-mail oraz odległość w kilometrach i sortowanie „najbliżej”. Nie zostawiamy atrap, pustych mocków ani ekranów „wkrótce”.
5. **Gość bez limitów.** Gość może przeglądać, dodawać ogłoszenia, pisać i rezerwować. Rejestracja jest dostępna wyłącznie z profilu i aktualizuje bieżące konto gościa bez zmiany `user.id`.
6. **Brak klasycznej rejestracji na starcie.** Start bez sesji prowadzi do Welcome z dwiema opcjami: logowanie do istniejącego konta albo kontynuacja jako gość.
7. **Zdjęcia ogłoszeń są publiczne** (tak jak rynek ogłoszeniowy), ale **załączniki czatu są prywatne** i wydawane przez krótkotrwałe podpisane URL-e.
8. **Dane produkcyjne tylko z Supabase.** Preview data sources działają wyłącznie w debug buildzie; release bez kluczy Supabase pokazuje ekran konfiguracji zamiast udawać działającą aplikację.
9. **Bez testów integracyjnych i widgetowych** w tym etapie. Testujemy Cubity, repozytoria i mapowanie danych przez `bloc_test` i `mocktail`.
10. **Nie modyfikujemy wspólnych tabel** `shared_users` i `shared_user_apps` bez wyraźnej potrzeby. Wszystkie nowe obiekty mają prefiks `dzieciecylublin__`.

### Poza zakresem MVP

- Siedem pozostałych platform z Home i wszystkie ekrany „wkrótce”.
- Płatny plan, paywall, zakupy, przywracanie zakupów i teksty z nimi związane.
- Generator opisu AI.
- Dostarczanie powiadomień e-mail.
- Odległość w kilometrach, mapy i geokodowanie.
- Testy integracyjne i widgetowe.
- Zmiany w `shared_users` i `shared_user_apps`.

## 2. Stan obecny i luki

| Obszar | Stan obecny | Luka do domknięcia |
| --- | --- | --- |
| Start aplikacji | `OnboardingScreen` → `AppGate` → `LoginScreen` lub `HomeScreen` | Brak `WelcomeScreen`; login zawiera link do rejestracji i przycisk gościa |
| Sesja i auth | `SessionCubit`, gość przez `signInAnonymously()`, upgrade przez `auth.updateUser()` | Wejście do rejestracji trzeba przenieść wyłącznie do profilu; usunąć teksty o płatnym planie |
| Home | 10 kafli, 9 prowadzi do „wkrótce” za bramką płatnego planu | Zostawić 3 realne tryby marketplace; usunąć placeholdery i bramkę |
| Feed | Realtime z Supabase, filtry, wyszukiwanie, widoki, zapisane wyszukiwania | Usunąć `distanceKm` i sortowanie „najbliżej”; domyślne sortowanie po dacie |
| Formularz ogłoszenia | Zapis do Supabase, zdjęcia, edycja, zakończenie i usuwanie | Usunąć generator AI; dopiąć stabilne `Key` i obsługę niezapisanych zmian |
| Szczegóły ogłoszenia | Zdjęcia, opis, dzielnica, kontakt, rezerwacja, obserwowanie | Usunąć wyświetlanie odległości; dopiąć stany błędów akcji |
| Czat | Realtime, załączniki, blokowanie, zgłaszanie, usuwanie rozmowy | Bucket załączników jest publiczny; błąd uploadu jest pokazywany w `SnackBar` zamiast inline |
| Powiadomienia | Realtime, oznaczanie jako przeczytane, preferencje kanałów | Kanały e-mail są martwe; błędy akcji są niewidoczne, gdy lista nie jest pusta |
| Profil | Imię, dzielnica, telefon, ustawienia, pomoc, polityki, usuwanie konta | Usunąć teksty o płatnym planie i płatnościach; dopiąć wejście do rejestracji tylko tutaj |
| Supabase | Migracje 0001–0012 zaaplikowane, 14 tabel, RLS i Realtime | Polityki wiadomości są zbyt szerokie; brak indeksów FK; funkcje `security definer` są wykonywalne publicznie |
| Konfiguracja | `MissingSupabaseKeysScreen` istnieje, ale nie jest używany | W release brak kluczy nie może uruchamiać preview data sources |
| Lokalizacja | 560 kluczy EN/PL, brak twardych tekstów w UI poza tytułem aplikacji | Dodać `appName`, usunąć klucze po AI, e-mailu, odległości i płatnym planie |
| Testowalność | 37 plików testowych, tylko 2 stabilne `ValueKey` | Dodać `Key` do wszystkich interakcji i kontenerów danych w MVP |
| Tytuł aplikacji | `title: 'XII'` w `lib/app/app.dart` | Użyć lokalizowanego `appName` |

## 3. Nawigacja i wejścia/wyjścia

### Drzewo nawigacji

```text
Onboarding (urządzenie, pierwsze uruchomienie)
  -> Welcome (brak sesji)
       -> Log in (istniejące konto)
       -> Continue as guest (signInAnonymously)
  -> Home
       -> Sprzedam / Oddam / Kupię (feed)
            -> Szczegóły ogłoszenia
                 -> Czat z ogłoszenia
                 -> Telefon / SMS
                 -> Rezerwacja / Obserwowanie / Zgłoszenie
            -> Dodaj ogłoszenie
            -> Edytuj ogłoszenie
            -> Moje ogłoszenia
            -> Obserwowane
            -> Rezerwacje
            -> Zapisane wyszukiwania
       -> Powiadomienia
            -> Szczegóły ogłoszenia
            -> Wątek czatu
       -> Czat
            -> Wątek czatu
       -> Profil
            -> Edycja profilu
            -> Ustawienia (język, powiadomienia)
            -> Rejestracja / zabezpieczenie konta gościa
            -> Moje ogłoszenia
            -> Pomoc, regulamin, polityka prywatności, o aplikacji
            -> Usuń konto
```

### Zasady przejść

- **Start:** brak sesji zawsze prowadzi do Welcome. Welcome nie pokazuje rejestracji.
- **Gość:** „Kontynuuj jako gość” tworzy anonimową sesję i przechodzi do Home. Błąd pozostaje na Welcome jako inline `SelectableText` z przyciskiem retry.
- **Logowanie:** poprawne logowanie zamyka ekran logowania przez `AppGate`; błędne zostaje na ekranie i pokazuje błąd inline. Link „Nie masz konta?” jest usunięty z logowania.
- **Rejestracja:** tylko z profilu, jako upgrade obecnego gościa. Po sukcesie użytkownik zostaje na profilu i widzi komunikat sukcesu.
- **Feed:** wejście z Home przekazuje tryb `sell`, `give` albo `buy`. Powrót wraca na Home. Filtry i wyszukiwanie są lokalnym stanem ekranu.
- **Dodaj/edytuj:** formularz otwiera się jako osobny ekran. Po sukcesie zamyka się i pokazuje success `SnackBar`; po błędzie pozostaje otwarty z błędem inline. Próba wyjścia z niezapisanymi zmianami wymaga potwierdzenia.
- **Szczegóły:** dolny arkusz na feedzie lub pełny ekran z powiadomienia. Powrót zamyka tylko arkusz albo wraca do listy.
- **Czat:** z ogłoszenia otwiera się bezpośrednio wątek; z listy czatu wybór rozmowy. Wysłanie wiadomości nie zamyka ekranu.
- **Powiadomienia:** kliknięcie oznacza jako przeczytane i otwiera ogłoszenie albo wątek; powrót wraca do listy powiadomień.
- **Wylogowanie i usunięcie konta:** czyści stos do roota i prowadzi do Welcome.
- **Zakaz ładowania danych przed nawigacją:** każdy ekran docelowy ładuje własne dane w swoim Cubicie.
- **Streamy:** feed, moje ogłoszenia, czat, powiadomienia i preferencje korzystają ze streamów. Ekrany bez streamu mają pull-to-refresh; nie odświeżamy danych ręcznie po powrocie.

## 4. Ekrany i stany UI

| Ekran / flow | Cubit | Initial / loading | Dane i empty state | Błąd i retry | Akcje i sukces |
| --- | --- | --- | --- | --- | --- |
| Welcome | `WelcomeCubit` | Przyciski aktywne; po kliknięciu gościa spinner na przycisku i blokada obu akcji | Nie dotyczy | Błąd inline `SelectableText`, przycisk retry, bez `SnackBar` | Sukces przechodzi przez `AppGate` do Home |
| Log in | `LoginCubit` | Formularz od razu widoczny; submit ustawia loading i blokuje pola | Nie dotyczy | Błąd inline, retry przez ponowne wysłanie | Sukces zamyka ekran przez zmianę sesji |
| Onboarding | `OnboardingCubit` | Spinner przy odczycie flagi urządzenia | Slajdy; brak danych zdalnych | Błąd inline z retry | Zapis flagi i przejście dalej |
| Home | brak własnego Cubita; `NotificationsCubit` tylko dla badge | Natychmiast widoczne trzy kafle | Trzy realne tryby; brak empty state | Błąd badge nie blokuje Home | Wybór trybu otwiera feed |
| Feed Sprzedam/Oddam/Kupię | `ListingSearchCubit` | `initial` → spinner/szkielet | Lista, licznik wyników, empty state z CTA dodania lub czyszczenia filtrów | Błąd inline nad listą, retry, zachowanie filtrów | Filtry, sort, widok, zapis wyszukiwania, obserwowanie |
| Szczegóły ogłoszenia (sheet i pełny ekran) | `ListingContactCubit`, `ListingByIdCubit` dla deep linku | Spinner dla deep linku; dane z listy bez ładowania | Pełne dane ogłoszenia; empty tylko dla usuniętego ogłoszenia | Błąd inline z retry; błąd akcji inline | Kontakt, rezerwacja, obserwowanie, zgłoszenie |
| Dodaj/edytuj ogłoszenie | `ListingFormCubit` | Formularz z wartościami początkowymi; brak ukrytego ładowania | Pola, zdjęcia, walidacja | Błąd inline; save zostaje otwarty | Save blokuje interakcje; sukces zamyka i pokazuje `SnackBar` |
| Moje ogłoszenia | `MyListingsCubit` | Spinner | Trzy zakładki: aktywne, zakończone, zarezerwowane; empty per zakładka | Błąd listy inline z retry; błąd akcji jako inline banner | Zakończ, usuń, odśwież, udostępnij; sukces przez `SnackBar` |
| Obserwowane (sheet) | `ListingSearchCubit` lub dedykowany stream obserwowanych | Spinner | Lista obserwowanych; empty | Błąd inline z retry | Usunięcie z obserwowanych |
| Rezerwacje (sheet) | `ListingSearchCubit` lub dedykowany stream rezerwacji | Spinner | Lista rezerwacji z czasem wygaśnięcia; empty | Błąd inline z retry | Anulowanie rezerwacji |
| Zapisane wyszukiwania (sheet) | `SavedSearchesCubit` | Spinner | Lista zapisanych filtrów; empty | Błąd inline z retry | Zapis i usunięcie; sukces przez `SnackBar` |
| Czat — lista | `ChatCubit` | Spinner przy pustej liście | Rozmowy bieżące i archiwum; empty per zakładka | Błąd inline z retry | Otwarcie wątku, archiwizacja |
| Czat — wątek | `ChatThreadCubit` | Spinner historii | Wiadomości, zdjęcia, empty | Błąd historii inline z retry; błąd wysyłki i uploadu inline | Wyślij, dodaj zdjęcie, zablokuj, zgłoś, usuń rozmowę |
| Powiadomienia | `NotificationsCubit` | Spinner | Lista; empty | Błąd inline także przy niepustej liście; retry | Oznacz jako przeczytane, oznacz wszystkie |
| Profil | `ProfileCubit`, `SessionCubit`, `AccountActionsCubit` | Spinner profilu; akcje zablokowane podczas zapisu | Dane konta, wejścia do ustawień i rejestracji | Błąd profilu i akcji inline | Edycja, wylogowanie, usunięcie konta |
| Edycja profilu | `ProfileCubit` | Formularz z danymi; save loading | Pola profilu i dzielnica | Błąd inline; formularz otwarty | Sukces zamyka i pokazuje `SnackBar` |
| Ustawienia | `NotificationPreferencesCubit`, `AppLocaleCubit` | Spinner preferencji | Przełączniki kanałów i język | Błąd inline z retry | Zapis z blokadą; sukces przez `SnackBar` |
| Rejestracja / zabezpieczenie konta | `RegisterCubit` | Formularz; submit loading | Pola e-mail i hasło | Błąd inline | Sukces wraca do profilu z `SnackBar` |
| Reset hasła | `ForgotPasswordCubit`, `ResetPasswordCubit` | Formularz; submit loading | Kod z e-maila | Błąd inline | Sukces wraca do logowania z `SnackBar` |
| Usuń konto | `DeleteAccountPreflightCubit`, `AccountActionsCubit` | Preflight loading | Ostrzeżenia o innych aplikacjach | Błąd inline; ekran otwarty | Potwierdzenie, usunięcie i powrót do Welcome |

Zasady wspólne:

- `initial` jest krótkim stanem przed pierwszym ładowaniem; UI nie może pokazywać pustego ekranu ani danych z poprzedniego konta.
- Błędy zawsze przez `errorKey` i `SelectableText` inline. `SnackBar` tylko dla sukcesu.
- Operacje zapisu i usuwania blokują interakcje, pokazują postęp i nie zamykają widoku przed potwierdzeniem sukcesu.
- Formularze mają `SafeArea`, scroll, zamykanie klawiatury i walidację przed wysłaniem.
- Wszystkie listy mają sensowny empty state z konkretnym CTA, a nie pustą przestrzeń.

## 5. Cubity i testy jednostkowe

Nie tworzymy nowych Cubitów, jeśli istniejący pokrywa ekran. `WelcomeCubit` już istnieje i obsłuży nowy ekran. Zmiany dotyczą głównie usunięcia martwych funkcji, obsługi błędów inline i domknięcia stanów.

| Cubit | Odpowiedzialność | Testy do utrzymania lub rozszerzenia |
| --- | --- | --- |
| `WelcomeCubit` | Gość z Welcome, blokada wielokrotnego kliknięcia | `welcome_cubit_test` |
| `LoginCubit` | Logowanie e-mail/hasło, błąd inline | `login_cubit_test` |
| `RegisterCubit` | Upgrade gościa z profilu | `register_cubit_test` |
| `ForgotPasswordCubit` | Wysłanie kodu resetu | `forgot_password_cubit_test` |
| `ResetPasswordCubit` | Ustawienie nowego hasła | `reset_password_cubit_test` |
| `OnboardingCubit` | Flaga urządzenia i retry | `onboarding_cubit_test` |
| `SessionCubit` | Sesja, gość, zmiana konta | `session_cubit_test` |
| `ListingSearchCubit` | Feed, filtry, sort, obserwowane, rezerwacje | `listing_search_cubit_test` (usunąć nearest) |
| `ListingByIdCubit` | Deep link do ogłoszenia | `listing_by_id_cubit_test` |
| `ListingFormCubit` | Create/edit, walidacja, zdjęcia | `listing_form_cubit_test` (usunąć AI) |
| `MyListingsCubit` | Własne ogłoszenia i mutacje | `my_listings_cubit_test` |
| `SavedSearchesCubit` | Zapisane wyszukiwania | `saved_searches_cubit_test` |
| `ListingContactCubit` | Kontakt z ogłoszenia | `listing_contact_cubit_test` |
| `ChatCubit` | Lista rozmów i archiwum | `chat_cubit_test` |
| `ChatThreadCubit` | Wiadomości, upload, blokada | `chat_thread_cubit_test` (błąd uploadu inline) |
| `NotificationsCubit` | Lista i nieprzeczytane | `notifications_cubit_test` (błąd przy niepustej liście) |
| `NotificationPreferencesCubit` | Kanały in-app/off | `notification_preferences_cubit_test` (usunąć e-mail) |
| `ProfileCubit` | Profil i zapis | `profile_cubit_test` |
| `AccountActionsCubit` | Wylogowanie, usunięcie konta | `account_actions_cubit_test` |
| `DeleteAccountPreflightCubit` | Sprawdzenie innych aplikacji | `delete_account_preflight_cubit_test` |
| `BlockedUserCubit` | Blokowanie użytkownika | `blocked_user_cubit_test` |
| `ReportCubit` | Zgłoszenie ogłoszenia/użytkownika | `report_cubit_test` |
| `AppLocaleCubit` | Język aplikacji | `app_locale_cubit_test` |
| `ConnectivityCubit` | Baner offline | `connectivity_cubit_test` |

Wymagania testowe:

- Każdy zmieniony Cubit ma zaktualizowany test; nowe zachowanie najpierw jako test, potem implementacja.
- Testy używają `bloc_test` i `mocktail`.
- Sprawdzamy `retry()` przy wielokrotnym wywołaniu i po błędzie.
- Sprawdzamy, że Cubit emituje tylko `errorKey`, a nie gotowe teksty.
- Sprawdzamy, że po `close()` nie ma emisji.
- Dla mapowania załączników dodajemy test repozytorium/data source na ścieżkę i podpisany URL, w tym przypadek błędu podpisywania.

## 6. Supabase: schemat, RLS, granty i Realtime

Migracje `0001`–`0012` są już zaaplikowane na zdalnym projekcie. Plan nie odtwarza ich od zera; dodaje jedną migrację porządkową `0013_dzieciecylublin_hardening.sql` i weryfikuje istniejący stan.

### Tabele i dostęp

| Tabela | Zastosowanie | RLS i dostęp | Realtime | Zmiany |
| --- | --- | --- | --- | --- |
| `shared_users` | Wspólny profil użytkownika | Tylko własny wiersz | Tak | Bez zmian |
| `shared_user_apps` | Wspólne przypisanie aplikacji | Tylko własny wiersz | Nie | Bez zmian |
| `dzieciecylublin__user_profiles` | Dzielnica, telefon, preferencje profilu | Własny wiersz | Nie | Bez zmian |
| `dzieciecylublin__listings` | Ogłoszenia | Odczyt wszyscy zalogowani; zapis tylko sprzedawca | Tak | Usunąć `distance_km`; dodać indeksy |
| `dzieciecylublin__saved_searches` | Zapisane filtry | Własne wiersze | Nie | Bez zmian |
| `dzieciecylublin__notifications` | Powiadomienia in-app | Własne wiersze | Tak | Bez zmian |
| `dzieciecylublin__notification_preferences` | Kanały powiadomień | Własny wiersz | Tak | Dozwolone tylko `inApp` i `off` |
| `dzieciecylublin__conversations` | Rozmowy | Uczestnicy; bez twardego delete | Tak | Ograniczyć update do pól archiwizacji i usunięcia po stronie |
| `dzieciecylublin__messages` | Wiadomości | Uczestnicy; edycja i delete tylko nadawca | Tak | Rozdzielić polityki select/insert/update/delete |
| `dzieciecylublin__listing_views` | Wyświetlenia | Własne wiersze | Nie | Dodać indeks FK |
| `dzieciecylublin__listing_reservations` | Rezerwacje 8h | Rezerwujący lub sprzedawca | Tak | Dodać indeks FK |
| `dzieciecylublin__listing_watches` | Obserwowane | Własne wiersze | Tak | Dodać indeks FK |
| `dzieciecylublin__reports` | Zgłoszenia | Wstawianie i odczyt własnych | Nie | Dodać indeks FK |
| `dzieciecylublin__blocked_users` | Blokady | Własne wiersze | Tak | Dodać indeks FK |

### Mini-checklista dla schemy

- [ ] `create table` tylko dla nowych obiektów; istniejące tabele pozostają bez zmian poza `0013`.
- [ ] Jawne `GRANT` dla każdej tabeli: `select`, `insert`, `update`, `delete` tylko w zakresie potrzebnym.
- [ ] `enable row level security` na każdej tabeli aplikacyjnej.
- [ ] Policies dla `select`, `insert`, `update`, `delete`; brak polityki `for all`, jeśli różne role mają różne uprawnienia.
- [ ] Indeksy dla kluczy obcych i najczęstszych filtrów (`status`, `created_at`, `user_id`, `conversation_id`).
- [ ] Publikacja `supabase_realtime` dla tabel używanych w streamach.
- [ ] `REPLICA IDENTITY FULL` dla tabel, których `update`/`delete` ma wracać z poprzednimi danymi.
- [ ] Smoke test przez rolę klienta: gość może czytać aktywne ogłoszenia i tworzyć własne; nie może czytać cudzych wiadomości; nadawca nie może edytować cudzej wiadomości.
- [ ] Po migracji uruchomić Supabase security i performance advisors i naprawić wszystkie błędy oraz zasadne ostrzeżenia.

### Migracja 0013 — zakres

1. **Wiadomości:**
   - `select` dla uczestników rozmowy,
   - `insert` tylko gdy `sender_id = auth.uid()` i nadawca jest uczestnikiem,
   - `update` i `delete` tylko gdy `sender_id = auth.uid()`,
   - odebrać `update` na tabeli, jeśli UI nie edytuje wiadomości.

2. **Rozmowy:**
   - `select` i `insert` dla uczestników,
   - `update` tylko dla pól `buyer_archived`, `seller_archived`, `buyer_deleted_at`, `seller_deleted_at` przez `grant update (...)` na kolumnach,
   - brak polityki `delete`; usuwanie rozmowy to soft delete po stronie użytkownika.

3. **Funkcje `security definer`:**
   - `dzieciecylublin__sync_listing_reservation()`,
   - `dzieciecylublin__sync_listing_watch()`,
   - `dzieciecylublin__reject_blocked_message()` — odebrać `execute` od `anon`, `authenticated` i `public`,
   - `dzieciecylublin__expire_reservations()` — odebrać od `anon` i `public`, zostawić tylko `authenticated`.

4. **Indeksy FK:**
   - `blocked_users(blocked_id)`,
   - `conversations(listing_id)`,
   - `listing_reservations(reserver_id)`,
   - `listing_views(listing_id)`,
   - `listing_watches(listing_id)`,
   - `messages(sender_id)`,
   - `reports(reporter_id)`.

5. **Listingi:**
   - usunąć `distance_km` po potwierdzeniu, że tabela nie ma danych zależnych; aplikacja przestaje używać odległości w tym samym wdrożeniu.

6. **Storage:**
   - ustawić bucket `dzieciecylublin__chat-attachments` jako prywatny,
   - polityka `select` tylko dla uczestników rozmowy, gdzie `conversationId` jest drugim segmentem ścieżki,
   - `insert` i `delete` tylko dla własnego folderu `{userId}/...`,
   - nie dodawać polityki `update` dla załączników czatu.

7. **Sprzątanie konta:**
   - przed wywołaniem wspólnego `delete-account` usunąć pliki użytkownika z obu bucketów po prefiksie `{userId}/`,
   - błędy sprzątania logować, ale nie blokować usunięcia konta; użytkownik ma dostać sukces, a osierocone pliki nie mogą wyciekać.

### Storage

| Bucket | Publiczny | Odczyt | Zapis | Uwagi |
| --- | --- | --- | --- | --- |
| `dzieciecylublin__listing-photos` | Tak | Publiczny URL | Własny folder `{userId}/...` | Świadoma decyzja dla marketplace |
| `dzieciecylublin__chat-attachments` | Nie | Podpisany URL dla uczestników | Własny folder `{userId}/...` | URL ważny 1 godzinę; przechowywać ścieżkę, nie publiczny URL |

### RPC i Edge Functions

- Nie dodajemy nowych RPC w MVP.
- Nie deployujemy `dzieciecylublin__send-email`; funkcja nie jest wdrożona i zostaje usunięta wraz z opcją e-mail.
- Wspólne `delete-account` pozostaje bez zmian; aplikacja wywołuje je po własnym sprzątaniu plików.

## 7. Warstwa danych i logika

### Repozytoria i data sources

Wszystkie istniejące pary abstrakcja + implementacja pozostają w jednym pliku. Data source zwraca surowe mapy; repozytorium mapuje je na modele.

| Obszar | Zmiana |
| --- | --- |
| `ListingRepository` / `ListingDataSource` | Usunąć `distanceKm` i `watchNearbyListings` przemianować na `watchActiveListings`; feed bez limitu odległości |
| `ListingPhotoRepository` | Bez zmian; publiczny bucket i własny folder |
| `ConversationRepository` / `ConversationDataSource` | Przechowywać ścieżkę załącznika; przed mapowaniem wiadomości generować podpisane URL-e; buforować je do wygaśnięcia |
| `NotificationPreferencesRepository` | Tylko `inApp` i `off`; usunąć mapowanie e-mail/both |
| `AuthRepository` | Bez zmian; Welcome korzysta z istniejącego `continueAsGuest()` |
| `ProfileRepository` | Bez zmian |
| `SavedSearchesRepository` | Bez zmian |
| `SessionRepository` | Bez zmian poza guardem konfiguracji przy starcie |

Zasady:

- Dane współdzielone między ekranami przez `Stream`; subskrypcja anulowana w `close()`.
- Brak ręcznego odświeżania po powrocie; stream albo pull-to-refresh.
- Błędy nie są połykane. Każdy przechwycony błąd ma `debugPrint` z surowym wyjątkiem i jest mapowany na `errorKey` lub rethrowowany.
- Żadnych pustych mocków ani danych zastępczych w release. Preview data sources tylko w debug.

### Usunięcie odległości

- Usunąć `distanceKm` z `ListingModel`, mapowania repozytorium i preview data sources.
- Usunąć `ListingSortOption.nearest`; domyślne sortowanie to `newest`.
- Usunąć `_DistanceRow` z kart i szczegółów oraz klucze ARB `sellDistanceLabel` i `sortNearest`.
- Usunąć kolumnę `distance_km` w migracji 0013.
- Nie ruszać `nearestListingColorKey` w wyszukiwaniu po zdjęciu; to dopasowanie koloru, nie lokalizacja.

### Usunięcie e-maila i AI

- Usunąć `email` i `both` z `NotificationChannel` oraz wszystkie gettery `email*` z modelu preferencji.
- W ustawieniach zostawić wyłącznie „W aplikacji” i „Wyłączone”.
- Usunąć klucze ARB `notificationChannelEmail` i `notificationChannelBoth`.
- Usunąć lokalny folder `supabase/functions/dzieciecylublin__send-email` oraz wpis w konfiguracji funkcji.
- Usunąć `ListingDescriptionGenerator`, przycisk generowania i wszystkie klucze ARB `listingFormGenerate*` i `listingFormAiHint`.

### Konfiguracja startowa

- W release `AppConfig.hasSupabaseKeys == false` ma pokazywać `MissingSupabaseKeysScreen`, a nie rejestrować preview data sources.
- Preview data sources są dozwolone tylko przy `kDebugMode`.
- W `main.dart` nie inicjalizować Supabase ani modułów zależnych, jeśli kluczy brak; pokazać ekran konfiguracji i zakończyć bootstrap.
- `AppConfig.usesPreviewDataSources` ma być prawdziwe wyłącznie w debug buildzie bez kluczy.

## 8. Lokalizacja i stabilne klucze

### Lokalizacja

- Wszystkie nowe i zmienione teksty trafiają do `lib/l10n/arb/app_en.arb` i `app_pl.arb`; zero twardych stringów w UI.
- Dodać `appName` (PL: „Dziecięcy Lublin”, EN: „Kids' Lublin”) i użyć w `MaterialApp.title`.
- Usunąć klucze po AI, e-mailu, odległości, „wkrótce” i płatnym planie.
- Usunąć z tekstów wzmianki o płatnościach, przywracaniu zakupów i płatnym planie; polityka prywatności wymienia tylko Supabase jako dostawcę infrastruktury.
- Po zmianach uruchomić `flutter gen-l10n` i sprawdzić parytet EN/PL.

### Klucze

Konwencja: `ValueKey('<ekran>-<element>-<opcjonalny-id>')`, np. `ValueKey('feed-card-$id')`. Klucz musi być stabilny między przebudowaniami i unikalny w obrębie ekranu.

| Ekran | Wymagane klucze |
| --- | --- |
| Welcome | `welcome-login`, `welcome-guest` |
| Log in / Register | `login-email`, `login-password`, `login-submit`, `register-email`, `register-password`, `register-submit` |
| Home | `home-mode-sell`, `home-mode-give`, `home-mode-buy` |
| Feed | `feed-search`, `feed-filter`, `feed-sort`, `feed-view-toggle`, `feed-save-search`, `feed-card-<id>`, `feed-watch-<id>`, `feed-empty`, `feed-error`, `feed-retry` |
| Szczegóły | `details-photo-<index>`, `details-chat`, `details-call`, `details-sms`, `details-reserve`, `details-watch`, `details-report` |
| Formularz | `form-title`, `form-description`, `form-price`, `form-district`, `form-category`, `form-photo-add`, `form-photo-<index>`, `form-save`, `form-delete` |
| Moje ogłoszenia | `my-listings-tab-active`, `my-listings-tab-finished`, `my-listings-tab-reserved`, `my-listings-card-<id>`, `my-listings-action-<id>` |
| Czat | `chat-conversation-<id>`, `chat-thread-message-<id>`, `chat-input`, `chat-send`, `chat-attach`, `chat-block-<id>`, `chat-delete-<id>` |
| Powiadomienia | `notifications-item-<id>`, `notifications-mark-all` |
| Profil i ustawienia | `profile-edit`, `profile-settings`, `profile-register`, `profile-logout`, `profile-delete`, `settings-language`, `settings-channel-<key>` |
| Arkusze | `watched-item-<id>`, `reservations-item-<id>`, `saved-search-<id>`, `saved-search-delete-<id>` |

Klucze są dodawane do interaktywnych widgetów i kontenerów danych, nie do dekoracji. Przy listach klucz elementu zawiera identyfikator danych, a nie indeks.

## 9. Must-Have i plan screenshotów

### Mapowanie Must-Have

| Wymaganie z `IDEA.md` | Realizacja | Weryfikacja |
| --- | --- | --- |
| Marketplace z kategoriami | Feed z filtrami kategorii i podkategorii | Ręczny golden path + testy `ListingSearchCubit` |
| Filtr dzielnic | Filtr dzielnicy w feedzie i formularzu | Testy filtrów + ręczny test |
| Dodawanie ogłoszeń ze zdjęciami | Formularz create/edit, upload do Supabase Storage | Testy `ListingFormCubit` + ręczny test |
| Opis i cena/za darmo | Tryby Sprzedam/Oddam/Kupię | Walidacja formularza + testy |
| Kontakt kupujący–sprzedający | Czat in-app, telefon i SMS | Testy `ListingContactCubit`, `ChatThreadCubit` + ręczny test |
| Gość bez logowania | Welcome → gość → pełny marketplace | Testy `WelcomeCubit`, `SessionCubit` + ręczny test |
| Zachowanie danych po rejestracji | Upgrade gościa z profilu na tym samym `user.id` | Testy `RegisterCubit` + ręczny test |
| Odbiór w dzielnicy bez wysyłki | Dzielnica w ogłoszeniu, brak dostawy i płatności | Ręczny test + teksty UI |

### Store Screenshots Plan

Wszystkie screenshoty wykonujemy na finalnym buildzie, z realnymi danymi z Supabase, na koncie demonstracyjnym. Zdjęcia muszą być własne, bez danych osobowych i bez widocznych powiadomień systemowych.

1. **Lista ogłoszeń z filtrem dzielnic**
   - Ekran: feed Sprzedam z aktywnym filtrem dzielnicy i wyszukiwaniem.
   - Dane: 4–6 ogłoszeń w LSM, Śródmieściu i na Czechowie.
   - Klucze do ujęcia: `feed-search`, `feed-filter`, `feed-card-<id>`.
   - Tekst marketingowy EN: „Find items in your district”.

2. **Szczegóły ogłoszenia ze zdjęciami**
   - Ekran: pełne szczegóły ogłoszenia z karuzelą zdjęć, ceną, stanem i dzielnicą.
   - Dane: ogłoszenie z 3 zdjęciami i opisem.
   - Klucze: `details-photo-0`, `details-chat`, `details-reserve`.
   - Tekst EN: „See details, pick up today”.

3. **Dodawanie nowego ogłoszenia**
   - Ekran: formularz z tytułem, kategorią, dzielnicą, opisem i zdjęciami.
   - Dane: wypełniony formularz, zdjęcia dodane, przycisk zapisu widoczny.
   - Klucze: `form-title`, `form-description`, `form-district`, `form-photo-add`, `form-save`.
   - Tekst EN: „List in 2 minutes”.

4. **Czat i ustalanie odbioru**
   - Ekran: wątek czatu z 3–4 wiadomościami o odbiorze.
   - Dane: rozmowa kupującego ze sprzedającym, bez danych wrażliwych.
   - Klucze: `chat-thread-message-<id>`, `chat-input`, `chat-send`.
   - Tekst EN: „Chat & arrange pickup”.

5. **Moje ogłoszenia i obserwowane**
   - Ekran: `MyListingsScreen` z zakładkami oraz otwartym arkuszem obserwowanych.
   - Dane: 2 aktywne, 1 zakończone, 2 obserwowane.
   - Klucze: `my-listings-tab-active`, `my-listings-card-<id>`, `watched-item-<id>`.
   - Tekst EN: „Your listings, your picks”.

Screenshoty robimy po etapie testów, gdy dane i empty states są już finalne. Nie dodajemy osobnego trybu demo ani sztucznych danych w release.

## 10. Kolejność implementacji

### Pakiet 1: Supabase i bezpieczeństwo

- Dodać migrację `0013_dzieciecylublin_hardening.sql` przez Supabase MCP.
- Zmienić polityki wiadomości i rozmów, odebrać `execute` funkcjom technicznym, dodać indeksy FK.
- Ustawić prywatny bucket czatu i politykę uczestników.
- Usunąć `distance_km`.
- Uruchomić advisors i smoke testy RLS.
- Zaktualizować warstwę danych czatu do ścieżek i podpisanych URL-i.
- Dodać sprzątanie plików przy usuwaniu konta.

### Pakiet 2: Wejście i sesja

- Dodać `WelcomeScreen` z dwoma akcjami.
- Usunąć link rejestracji i przycisk gościa z `LoginScreen`.
- Przenieść rejestrację wyłącznie do profilu.
- Usunąć teksty o płatnym planie z ostrzeżeń i ekranów auth.
- Dopiąć `Key` i stany inline.

### Pakiet 3: Home i zakres MVP

- Ograniczyć Home do trzech trybów marketplace, zachowując styl kapsułek.
- Usunąć `ModuleComingSoonScreen`, `HomeModule` i etykiety nieużywanych modułów.
- Usunąć wejścia do płatnego planu z Home i profilu.
- Zaktualizować `docs/DESIGN.md` oraz test `home_module_test`.
- Ustawić lokalizowany tytuł aplikacji.

### Pakiet 4: Ogłoszenia

- Usunąć odległość i sortowanie „najbliżej” z modelu, repozytorium, UI, testów i ARB.
- Usunąć generator AI i jego klucze.
- Dodać stabilne `Key` do feedu, szczegółów, formularza i moich ogłoszeń.
- Dopiąć empty states, błędy inline, blokadę zapisu i potwierdzenie utraty zmian.
- Sprawdzić streamy i brak ręcznego odświeżania po powrocie.

### Pakiet 5: Czat i powiadomienia

- Pokazywać błąd uploadu i wysyłki inline w wątku, bez `SnackBar`.
- Pokazywać błędy oznaczania powiadomień także przy niepustej liście.
- Usunąć kanały e-mail i martwą funkcję Edge.
- Dodać `Key` do rozmów, wiadomości, załączników i akcji moderacji.

### Pakiet 6: Konfiguracja i release guard

- Podłączyć `MissingSupabaseKeysScreen` w release.
- Ograniczyć preview data sources do debug.
- Usunąć hardcoded `XII` i dodać `appName` do ARB.
- Sprawdzić, że release nie startuje bez kluczy i nie pokazuje danych preview.

### Pakiet 7: Testy i domknięcie

- Zaktualizować testy wszystkich zmienionych Cubitów i repozytoriów.
- Uruchomić `flutter gen-l10n`, `dart run build_runner build -d`, `flutter analyze`, `flutter test`.
- Naprawić wszystkie błędy, warningi i info.
- Przejść ręczny golden path jako gość i jako konto zarejestrowane.
- Wykonać screenshoty zgodnie z planem.
- Sprawdzić advisors po migracji i potwierdzić brak otwartych TODO/atrap.

## 11. Kryteria akceptacji

- Gość uruchamia aplikację, przechodzi onboarding, wybiera „Kontynuuj jako gość” i widzi Home.
- Home pokazuje wyłącznie trzy działające tryby marketplace; nie ma kafli „wkrótce” ani wejść do płatnego planu.
- Feed pokazuje realne ogłoszenia z Supabase, filtruje po dzielnicy i kategorii, ma empty state i retry.
- Ogłoszenie można dodać, edytować, zakończyć i usunąć; zdjęcia trafiają do Storage, a błędy są inline.
- Szczegóły pokazują zdjęcia, opis, cenę/za darmo, dzielnicę i aktywne akcje kontaktu.
- Czat działa w czasie rzeczywistym; wiadomość i załącznik można wysłać, a błąd widać inline.
- Załączniki czatu nie są publicznie dostępne bez podpisanego URL-a.
- Powiadomienia i obserwowane aktualizują się bez ręcznego odświeżania po powrocie.
- Rejestracja jest dostępna tylko z profilu i zachowuje dane gościa.
- Brak w UI tekstów o AI, e-mailowych powiadomieniach, odległości, płatnym planie i zakupach.
- Wszystkie widoczne teksty są w ARB i mają wersję PL oraz EN.
- Wszystkie interaktywne widgety i kontenery danych w MVP mają stabilne `Key`.
- `flutter analyze` jest czyste; testy jednostkowe przechodzą.
- Release bez kluczy Supabase pokazuje ekran konfiguracji, nie preview.
- Supabase advisors nie zgłaszają niezałatwionych błędów bezpieczeństwa; świadome ostrzeżenia są opisane.

## 12. Ryzyka i decyzje do potwierdzenia

- **Zakres Home:** ograniczenie z 10 do 3 kafli zmienia dotychczasowy wygląd Home. To świadoma decyzja, bo pozostałe moduły nie mają danych. Jeśli mają zostać, potrzebny jest osobny, większy plan i nowe źródła danych.
- **Płatny plan:** usunięcie wejść i tekstów jest zgodne z zasadą, że na tym etapie nie implementujemy zakupów. Sam moduł może pozostać nieosiągalny w kodzie.
- **Prywatne załączniki czatu:** podpisane URL-e wymagają buforowania i obsługi wygaśnięcia. Bez tego każde odświeżenie wiadomości generowałoby nowe URL-e.
- **Brak testów integracyjnych:** kluczowe flow trzeba zweryfikować ręcznie na Androidzie i iOS przed publikacją.
- **Wspólne tabele:** nie zmieniamy `shared_users` ani `shared_user_apps`; wszelkie potrzeby tej aplikacji realizujemy w tabelach z prefiksem.
- **Pusta baza:** advisors zgłaszają nieużywane indeksy, bo tabele są puste. Nie usuwamy indeksów tylko dlatego, że nie mają jeszcze ruchu.
