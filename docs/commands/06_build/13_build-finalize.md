# 13 - Finalizacja builda

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Zamknąć etap builda: zweryfikować całość po krokach 01-12, naprawić ostatnie rozjazdy, zaktualizować manifest i `STATE.md` oraz przekazać projekt do etapu testów.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 2, 8, 10 i 11
- `docs/commands/06_build.md`
- `docs/commands/07_test.md`
- `lib/main.dart`
- `lib/app/app.dart`
- `lib/app/ui/missing_supabase_keys_screen.dart`
- `lib/app/ui/missing_supabase_keys_app.dart`
- `lib/core/config/app_config.dart`
- `lib/core/di/app_module.dart`
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`
- `docs/DESIGN.md`
- `test/`

## Wymagany kontekst

- Kroki 01-12 są wykonane, zweryfikowane i zacommitowane.
- Etap build usuwa z MVP płatny plan, AI, e-mail, odległość i moduły „wkrótce”.
- Home pokazuje tylko Sprzedam, Oddam i Kupię.
- Rejestracja jest dostępna tylko z profilu dla gościa.
- Załączniki czatu są prywatne i mapowane na podpisane URL-e; błąd uploadu jest inline.
- Release bez kluczy Supabase pokazuje `MissingSupabaseKeysScreen` i nie uruchamia preview.
- Testy integracyjne i widgetowe nie są uruchamiane w tym etapie.
- Testy manualne i screenshoty należą do etapu `test`; ten krok tylko domyka build i sprawdza gotowość.

## Założenia

- Nie dodawaj nowych funkcji produktowych.
- Napraw tylko problemy wykryte przez weryfikację, w zakresie wcześniejszych kroków.
- Nie usuwaj świadomych, opisanych ostrzeżeń Supabase bez zrozumienia przyczyny.
- Nie modyfikuj ani nie resetuj zaaplikowanych migracji.
- Nie commituj sekretów, `config/api-keys.json`, buildów ani plików spoza zakresu.
- Nie twórz testów widgetowych ani integracyjnych bez zgody użytkownika.

## Zależności

Krok 12. To jest ostatni krok etapu build.

## Zakres plików

- wszystkie pliki zmienione przez kroki 01-12, jeśli weryfikacja wykaże błąd,
- `docs/commands/06_build.md` statusy i notatka,
- `STATE.md` stan etapów,
- pliki generowane przez `flutter gen-l10n` lub `build_runner`, jeśli się zmienią.

## Poza zakresem

- Nowe funkcje, ekrany, tabele i migracje.
- Testy manualne całego golden path i screenshoty (etap `test`).
- Publikacja, podpisywanie, wersjonowanie i konfiguracja sklepów.
- Zmiany w tabelach współdzielonych `shared_users` i `shared_user_apps`.

## Szczegóły implementacyjne

### 1. Kontrola repo przed weryfikacją

Uruchom:

```powershell
git status
git diff --stat
git log --oneline -15
```

Upewnij się, że nie ma niepowiązanych zmian. Jeśli są, zatrzymaj się i opisz je użytkownikowi. Nie commituj cudzych zmian.

### 2. Pełna weryfikacja techniczna

Uruchom po kolei:

```powershell
flutter gen-l10n
dart run build_runner build -d
flutter analyze
flutter test
```

Wymagany wynik: brak błędów, warningów i info; wszystkie testy jednostkowe przechodzą. Jeśli `build_runner` zmieni pliki generowane, dołącz je do commita tylko wtedy, gdy wynikają z wcześniejszych zmian w źródłach.

### 3. Kontrola Supabase

Przez Supabase MCP:

- uruchom `list_migrations` i potwierdź, że `0013`-`0016` są zaaplikowane,
- uruchom advisors security i performance,
- potwierdź, że nie ma niezaadresowanych błędów bezpieczeństwa,
- opisz świadome ostrzeżenia i zostaw je bez zmian, jeśli są zgodne z planem,
- potwierdź, że bucket czatu jest prywatny, a bucket ogłoszeń publiczny,
- potwierdź, że zdalna Edge Function `dzieciecylublin__send-email` nie istnieje,
- potwierdź, że `delete-account` pozostaje dostępne.

Nie wykonuj destrukcyjnych zmian ani nie edytuj zaaplikowanych migracji.

### 4. Kontrola pozostałości produktowych

Wyszukaj w `lib/` i `supabase/` pozostałości po usuniętym zakresie:

```powershell
Get-ChildItem -Recurse -File -Path lib,supabase -Include *.dart,*.sql,*.ts,*.json |
  Select-String -Pattern "HomeModule|ModuleComingSoon|distanceKm|ListingSortOption.nearest|generateDescription|ListingDescriptionGenerator|notificationChannelEmail|notificationChannelBoth|NotificationChannel.email|NotificationChannel.both|Welcome.*guest|profile-register|send-email"
```

Sprawdź wyniki ręcznie. Dozwolone są:

- `profile-register` jako akcja rejestracji w profilu,
- wzmianki w komentarzach lub testach dokumentujące usunięcie,
- nieaktywny kod RevenueCat/subskrypcji, o ile nie jest widoczny w UI.

Niedozwolone są:

- preview data sources wybierane w release,
- twardy tytuł `XII`,
- widoczne teksty o płatnym planie, zakupach, przywracaniu zakupów, AI, e-mailu lub odległości,
- wejścia do modułów „wkrótce”,
- lokalna funkcja `dzieciecylublin__send-email`.

### 5. Kontrola lokalizacji i kluczy

Uruchom:

```powershell
flutter gen-l10n
```

Sprawdź, że `appName` istnieje w EN i PL oraz że `MaterialApp` używa `onGenerateTitle`.

Sprawdź obecność kluczy z kroków 10-11:

```powershell
Get-ChildItem -Recurse -File -Path lib -Include *.dart |
  Select-String -Pattern "feed-card-|details-chat|form-title|my-listings-card-|chat-conversation-|chat-thread-message-|chat-input|chat-send|notifications-item-|profile-settings|settings-language"
```

Oczekiwany wynik: klucze istnieją i używają identyfikatorów danych, nie indeksów.

### 6. Kontrola gotowości release

Bez uruchamiania testów integracyjnych:

- sprawdź konfigurację `AppConfig.requiresSupabaseSetup` i `usesPreviewDataSources`,
- sprawdź, że `main.dart` kończy bootstrap przed Supabase, RevenueCat i DI, gdy brakuje kluczy w release,
- jeśli masz dostępne urządzenie lub emulator, wykonaj ręczny smoke check release bez kluczy: ma pojawić się `MissingSupabaseKeysScreen`, bez danych preview,
- w debug bez kluczy preview ma nadal działać.

Nie dodawaj sztucznych danych ani trybu demo do release.

## Weryfikacja końcowa

Przed commitem potwierdź:

- `flutter gen-l10n` bez błędów,
- `flutter analyze` bez problemów,
- `flutter test` przechodzi,
- manifest ma wszystkie kroki `DONE`,
- `STATE.md` wskazuje `build` jako zakończony i `test` jako następny,
- release bez kluczy nie uruchamia preview,
- debug bez kluczy nadal używa preview,
- brak widocznych pozostałości płatnego planu, AI, e-maila, odległości i modułów „wkrótce”,
- Supabase advisors nie zgłaszają niezaadresowanych błędów bezpieczeństwa,
- `dzieciecylublin__send-email` nie istnieje na zdalnym projekcie,
- w repo nie ma sekretów ani `config/api-keys.json`.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 13 na `DONE`,
- upewnij się, że kroki 01-13 mają status `DONE`,
- dopisz notatkę: `Build zakonczony; weryfikacja pelna, STATE przekazany do test`.

Nie zmieniaj historii ani opisów kroków.

## Commit message

Sprawdź `git diff`, aby commit zawierał tylko zmiany z tego kroku. Użyj:

```text
chore(build): finalize build stage
```

Jeśli weryfikacja wymagała poprawek kodu z wcześniejszych kroków, opisz je w commicie lub podziel na małe commity przed commitem finalizacyjnym, zgodnie z `AGENTS.md`.

## FINISH

Zaktualizuj `STATE.md`:

- etap `plan`: `done`,
- etap `build`: `done`,
- `Ostatni zakończony etap`: `build`,
- `Aktualny etap`: `test`,
- status etapu `test`: `not-started`.

Nie zmieniaj statusów innych etapów kursu.

Po zapisaniu `STATE.md` zsynchronizuj zmienione etapy z platformą według sekcji `Synchronizacja platformy`:

- `build` → `done`,
- `test` → `not_started`,
- `plan` → `done`, jeśli platforma nadal pokazuje go jako `in_progress`.

Jeśli endpoint przyjmuje tylko aktualny etap, wyślij `test` ze statusem `not_started` i zgłoś krótko, których wcześniejszych etapów nie udało się zsynchronizować.

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, że etap build jest zamknięty, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/07_test.md`.
