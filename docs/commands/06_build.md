# Etap `build`

## Cel etapu

Dowiezc MVP marketplace "Dzieciecy Lublin" do spojnej, dzialajacej aplikacji zgodnej z `docs/IMPL_PLAN.md`: marketplace z trzema trybami, czat z prywatnymi zalacznikami, bezpieczne Supabase, Welcome/auth, profil, powiadomienia, stabilne klucze UI i konfiguracja release.

Etap build nie dodaje nowych funkcji produktowych. Domyka i utwardza istniejace MVP oraz usuwa atrapy i zakres, ktory nie nalezy do MVP.

Ten manifest jest instrukcja wykonawcza. `docs/IMPL_PLAN.md` pozostaje pelnym planem produktu i architektury.

## Zasady pracy ze swiezym agentem

Kazdy baby step jest wykonywany w osobnej rozmowie przez agenta, ktory nie zna historii wczesniejszych rozmow. Agent moze polegac wylacznie na:

- aktualnym stanie repo,
- `docs/IMPL_PLAN.md`,
- tym manifeście,
- tresci aktualnego pliku baby stepu,
- `AGENTS.md`, `STATE.md` i dokumentach wskazanych w kroku.

Kazdy krok zaklada, ze wszystkie wczesniejsze kroki zostaly wykonane, zweryfikowane i zacommitowane. Krok nie moze zakladac niezatwierdzonego wyniku innego kroku.

Przed rozpoczeciem kroku agent czyta wszystkie pliki wskazane w sekcji "Pliki do przeczytania". Po zakonczeniu aktualizuje tylko status swojego kroku w tym manifeście.

## Tryb pracy

Przed rozpoczeciem builda sprawdz wszystkie pliki `.md` w `docs/commands/06_build/` i ich zaleznosci. Wszystkie kroki sa sekwencyjne. Zadnego kroku nie oznaczono jako `parallel-safe`, poniewaz zmieniaja wspolne pliki lub kontrakty: ARB/l10n, routing, DI, modele, migracje Supabase, pliki generowane i wspolne ekrany.

Jesli masz dostep do subagentow, nie modyfikuj jeszcze plikow. Poinformuj uzytkownika, ze masz taki dostep, opisz krotko tryb sekwencyjny i zapytaj, czy mimo to chce uruchomic tryb rownolegly. Nie uruchamiaj subagentow bez wyraznej zgody. Domyslny i rekomendowany tryb to sekwencyjny.

W trybie sekwencyjnym wykonaj tylko biezacy krok, zacommituj go, zaktualizuj status i poczekaj na `next`.

## Start standardowy

1. Przeczytaj `AGENTS.md`, `STATE.md`, `docs/IMPL_PLAN.md` i ten manifest.
2. Znajdz pierwszy krok oznaczony jako `IN_PROGRESS`. Jesli nie ma, znajdz pierwszy `NOT_STARTED`.
3. Oznacz go jako `IN_PROGRESS` w tabeli ponizej.
4. Wykonaj tylko ten krok.
5. Po sukcesie zacommituj zmiany, oznacz krok jako `DONE` i zaproponuj uzytkownikowi `next`.
6. Nie przechodz do kolejnego kroku bez `next`.

## Kolejnosc baby stepow

| # | Krok | Status | Zaleznosc | parallel-safe |
| --- | --- | --- | --- | --- |
| 01 | [Bezpieczenstwo Supabase](06_build/01_build-supabase-security.md) | DONE | brak | Nie |
| 02 | [Usuniecie odleglosci](06_build/02_build-remove-distance.md) | DONE | 01 | Nie |
| 03 | [Podpisane zalaczniki czatu](06_build/03_build-chat-signed-urls.md) | DONE | 01 | Nie |
| 04 | [Prywatny storage czatu](06_build/04_build-private-chat-storage.md) | DONE | 03 | Nie |
| 05 | [Welcome i auth](06_build/05_build-welcome-auth.md) | DONE | brak kodu z 01-04 | Nie |
| 06 | [Home marketplace](06_build/06_build-home-marketplace-scope.md) | DONE | 05 | Nie |
| 07 | [Usuniecie platnego planu z UI](06_build/07_build-remove-paid-plan-ui.md) | DONE | 06 | Nie |
| 08 | [Usuniecie generatora AI](06_build/08_build-remove-ai-description.md) | DONE | 07 | Nie |
| 09 | [Usuniecie kanalu e-mail](06_build/09_build-remove-email-channel.md) | DONE | 08 | Nie |
| 10 | [Klucze listings i stany bledow](06_build/10_build-listing-keys-and-polish.md) | DONE | 09 | Nie |
| 11 | [Klucze czatu, powiadomien i profilu](06_build/11_build-chat-notifications-profile-keys.md) | DONE | 10 | Nie |
| 12 | [Release guard i konfiguracja](06_build/12_build-config-release-guard.md) | DONE | 11 | Nie |
| 13 | [Finalizacja builda](06_build/13_build-finalize.md) | DONE | 12 | Nie |

Statusy:

- `NOT_STARTED` - krok nierozpoczety.
- `IN_PROGRESS` - krok aktualnie wykonywany.
- `DONE` - krok wykonany, zweryfikowany i zacommitowany.

Po zakonczeniu kroku zmien jego status na `DONE` w powyzszej tabeli i dopisz krotka notatke w sekcji "Postep". Nie zmieniaj statusu innych krokow.

## Postep

| Data | Krok | Notatka |
| --- | --- | --- |
| 2026-11-17 | 01 | RLS, granty, indeksy i advisors zweryfikowane |
| 2026-11-17 | 02 | distanceKm usuniete z modelu, UI, testow i Supabase |
| 2026-11-18 | 03 | czat przechowuje sciezki, UI uzywa podpisanych URL-i |
| 2026-11-18 | 04 | prywatny bucket czatu, cleanup plikow przy delete account |
| 2026-11-18 | 05 | Welcome bez rejestracji, rejestracja tylko z profilu |
| 2026-11-18 | 06 | Home ograniczony do trzech trybów marketplace |
| 2026-11-18 | 07 | Płatny plan usunięty z profilu, developer tools i ARB |
| 2026-11-18 | 08 | Generator opisu AI usunięty z formularza i Cubita |
| 2026-11-18 | 09 | Kanał e-mail usunięty; preferencje tylko inApp/off |
| 2026-11-18 | 10 | Klucze feedu, szczegółów, formularza i moich ogłoszeń; empty/error polish |
| 2026-11-18 | 11 | Klucze czatu, powiadomień i profilu; błąd zdjęcia inline |
| 2026-11-18 | 12 | Release guard, preview tylko w debug, lokalizowany appName |
| 2026-11-19 | 13 | Build zakonczony; weryfikacja pelna, STATE przekazany do test |

## Wspolne decyzje architektoniczne i kontrakty

### Zakres produktu

- MVP to marketplace z trzema trybami: Sprzedam, Oddam, Kupie.
- Home pokazuje tylko te trzy tryby. Pozostale moduly i ekrany "wkrotce" sa usuniete z UI i routingu.
- Brak widocznego platnego planu, zakupow, przywracania zakupow i bramkowania modulow w MVP. Kod RevenueCat/subskrypcji moze pozostac nieaktywny w tle, ale UI i teksty nie moga go ujawniac.
- Brak generatora opisu AI.
- Brak kanalow powiadomien e-mail. Dozwolone sa tylko `inApp` i `off`.
- Brak odleglosci w listingach i sortowania "najblizej".
- Rejestracja jest dostepna tylko z profilu dla zalogowanego goscia. Logowanie nie zawiera linku rejestracji ani przycisku goscia.
- Welcome ma dwie akcje: logowanie do istniejacego konta oraz kontynuowanie jako gosc.
- Gosc ma pelny dostep do marketplace bez limitow.

### Warstwy i zaleznosci

- Obowiazuje `UI -> Cubit -> Repository -> Data Source`.
- Cubity nie komunikuja sie bezposrednio. Wspolpraca tylko przez UI (`BlocListener`/`BlocConsumer`).
- Dane wspoldzielone przez ekrany ida przez `Repository` jako `Stream`; subskrypcja jest anulowana w `close()`.
- `Data Source` zwraca surowe mapy. `Repository` mapuje je na modele.
- `Cubit` emituje `errorKey`, a UI tlumaczy go przez `context.l10n`.
- `Repository` i `Data Source` nie polykaja bledow. Kazdy przechwycony blad jest logowany przez `debugPrint` i mapowany albo rethrowowany.
- UI nie uruchamia pierwszego ladowania. Kazdy Cubit startuje od `initial` i laduje dane w konstruktorze, a `retry()` jest bezpieczne wielokrotnie.

### Supabase

- Wszystkie zasoby specyficzne dla aplikacji maja prefix `dzieciecylublin__`.
- Migracje `0001`-`0012` sa zaaplikowane. Kolejne migracje sa numerowane rosnaco i nie modyfikuja historii.
- `docs/IMPL_PLAN.md` opisuje `0013` jako migracje porzadkowa. W buildzie dzielimy ja na mniejsze, bezpieczne wdrozeniowo migracje:
  - `0013_dzieciecylublin_hardening.sql` - RLS, granty, indeksy FK.
  - `0014_dzieciecylublin_remove_distance.sql` - usuniecie `distance_km`.
  - `0015_dzieciecylublin_private_chat_storage.sql` - prywatny bucket czatu.
  - `0016_dzieciecylublin_notification_channels.sql` - ograniczenie kanalow do `inApp`/`off`.
- Kazda migracja jest najpierw zapisana w repo, potem zaaplikowana przez Supabase MCP. Nie edytuj zaaplikowanych migracji.
- Bucket `dzieciecylublin__listing-photos` pozostaje publiczny.
- Bucket `dzieciecylublin__chat-attachments` jest prywatny. W bazie trzymamy sciezke, a UI dostaje podpisany URL wazny 1 godzine.
- `delete-account` pozostaje wspolna funkcja. Aplikacja przed jego wywolaniem usuwa pliki uzytkownika z obu bucketow.
- Po kazdej migracji uruchom Supabase security i performance advisors.

### Czat

- `messages.attachment_url` przechowuje surowa sciezke w prywatnym buckecie, mimo nazwy kolumny.
- `ConversationRepository` mapuje sciezke na podpisany URL przed przekazaniem do modelu/UI.
- Repozytorium buforuje podpisane URL-e do wygasniecia i nie podpisuje wielokrotnie tego samego pliku w krotkim czasie.
- Upload zdjecia konczy sie przed utworzeniem wiadomosci. Blad uploadu jest pokazywany inline, nie przez `SnackBar`.

### Lokalizacja i klucze

- Wszystkie teksty widoczne dla uzytkownika sa w ARB i uzywane przez `context.l10n`.
- Po zmianach ARB uruchom `flutter gen-l10n`.
- `MaterialApp.title` uzywa `onGenerateTitle` i klucza `appName`.
- Konwencja kluczy: `ValueKey('<ekran>-<element>-<opcjonalny-id>')`.
- Klucze sa stabilne i oparte na identyfikatorze danych, nie na indeksie. Dotycza interakcji i kontenerow danych, nie dekoracji.

### Testy i commity

- Kazdy Cubit ma testy `bloc_test` z mockami `mocktail`.
- Zmiana Cubita wymaga aktualizacji jego testow.
- Nie tworz testow widgetowych ani integracyjnych bez wyraznej prosby uzytkownika.
- Kazdy krok konczy sie `flutter analyze` bez bledow, warningow i info.
- Po zmianach `freezed` lub `injectable` uruchom `dart run build_runner build -d`.
- Kazdy krok konczy sie jednym commitem obejmujacym tylko jego zmiany. Commit message jest podany w pliku kroku.
- Nie commituj sekretow, plikow konfiguracji z kluczami ani zmian z innych krokow.

## Zaleznosci i punkty integracyjne

Kroki sa sekwencyjne, poniewaz wiele z nich dotyka tych samych punktow:

- `lib/l10n/arb/app_en.arb`, `lib/l10n/arb/app_pl.arb` i pliki generowane l10n.
- `lib/app/router/app_gate.dart`, `lib/app/app.dart`, `lib/main.dart`.
- `lib/features/home/ui/home_screen.dart` i powiazane modele.
- `lib/features/listings/models/listing_model.dart` i pliki `freezed`.
- `lib/features/chat/data/**`, `lib/features/chat/models/**` i ekrany czatu.
- `lib/app/profile/presentation/cubit/account_actions_cubit.dart`.
- `supabase/migrations/**`, `supabase/functions/**`.
- `lib/core/di/injection.config.dart` i inne pliki generowane.
- `test/**` dla zmienianych Cubitow.

Nie wprowadzaj zmian w punkcie integracyjnym poza zakresem aktualnego kroku. Jesli zmiana jest konieczna, opisz ja i wykonaj w tym kroku, ktory jest za nia odpowiedzialny.

## Weryfikacja

Dla kazdego kroku:

1. `git status` przed praca - upewnij sie, ze nie ma niezwiazanych zmian.
2. Wykonaj zmiany i testy wskazane w kroku.
3. `flutter analyze` - zero problemow.
4. `flutter test` - jesli krok zmienia Cubit, repozytorium, model lub logike.
5. `dart run build_runner build -d` - jesli zmieniasz `freezed` lub `injectable`.
6. `flutter gen-l10n` - jesli zmieniasz ARB lub konfiguracje l10n.
7. Dla migracji: zapisz plik, zastosuj przez Supabase MCP, sprawdz `list_migrations`, uruchom advisors i wykonaj sensowny smoke check.
8. `git diff` - sprawdz, ze commit zawiera tylko zmiany z kroku.
9. Commit z message z pliku kroku.
10. Zaktualizuj status w tym manifeście i dopisz notatke.

Jesli weryfikacja nie przechodzi, nie oznaczaj kroku jako `DONE`. Napraw problem albo zatrzymaj sie i opisz blokade.

## Definicja ukonczenia etapu build

Etap build jest ukonczony, gdy:

- wszystkie 13 krokow ma status `DONE`,
- `flutter analyze` przechodzi bez problemow,
- `flutter test` przechodzi,
- aplikacja dziala w debug i release configuration bez kluczy Supabase pokazuje ekran konfiguracji,
- Home ma trzy tryby marketplace,
- brak widocznego platnego planu, AI, e-maila i odleglosci,
- czat dziala z prywatnym bucketem i podpisanymi URL-ami,
- Supabase advisors nie zglaszaja bledow ani zasadnych ostrzezen,
- `STATE.md` zostal zaktualizowany przez ostatni krok.

## FINISH

Ostatni krok `13_build-finalize.md` aktualizuje `STATE.md`:

- etap `build`: `DONE`,
- `Ostatni zakonczony etap`: `build`,
- `Aktualny etap`: `test`,
- status etapu `test`: `NOT_STARTED`.

Po zakonczeniu ostatniego kroku i zapisaniu `STATE.md` zsynchronizuj etap z platforma wedlug sekcji `Synchronizacja platformy` w `STATE.md`. Nastepnie zaproponuj uzytkownikowi `next`, ktory prowadzi do `docs/commands/07_test.md`.
