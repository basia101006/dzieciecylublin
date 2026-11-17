# 09 - Usunięcie kanału e-mail

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Ograniczyć preferencje powiadomień do dwóch stanów: w aplikacji albo wyłączone. Usunąć kanał e-mail, opcję "oba" oraz nieużywaną funkcję Edge wysyłającą e-maile. Dodać migrację normalizującą istniejące dane.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 2, 3, 4 i 6
- `docs/commands/06_build.md`
- `lib/features/notifications/models/notification_channel.dart`
- `lib/features/notifications/models/notification_preferences_model.dart`
- `lib/features/notifications/data/repositories/notification_preferences_repository.dart`
- `lib/features/notifications/presentation/cubit/notification_preferences_cubit.dart`
- `lib/features/profiles/presentation/ui/profile_settings_screen.dart`
- `test/features/notifications/presentation/cubit/notification_preferences_cubit_test.dart`
- `supabase/migrations/0007_dzieciecylublin_tables.sql`
- `supabase/functions/dzieciecylublin__send-email/index.ts`

## Wymagany kontekst

- `NotificationChannel` ma warianty `inApp`, `email`, `both`, `off`.
- Model ma gettery `emailMessages`, `emailListings`, `emailWatched`, `emailReservations`.
- Repozytorium mapuje `email` i `both` do bazy.
- Ustawienia profilu pokazują dropdown z czterema opcjami.
- Lokalna funkcja `dzieciecylublin__send-email` istnieje, ale nie jest wdrożona na zdalnym projekcie; nie ma triggera, który ją wywołuje.
- Tabela `dzieciecylublin__notification_preferences` ma kolumny `messages_channel`, `listings_channel`, `watched_channel`, `reservations_channel` z domyślnym `inApp`.

## Założenia

- Krok 08 jest wykonany i zacommitowany.
- Powiadomienia in-app pozostają bez zmian.
- Nie zmieniaj tabeli `dzieciecylublin__notifications` ani logiki tworzenia powiadomień.
- Migracja `0016` jest nowa; nie edytuj zaaplikowanych migracji `0001`-`0015`.

## Zależności

Krok 08. Ten krok musi poprzedzać krok 10, ponieważ zmienia model preferencji i UI ustawień.

## Zakres plików

- `lib/features/notifications/models/notification_channel.dart`
- `lib/features/notifications/models/notification_preferences_model.dart`
- `lib/features/notifications/data/repositories/notification_preferences_repository.dart`
- `lib/features/profiles/presentation/ui/profile_settings_screen.dart`
- `test/features/notifications/presentation/cubit/notification_preferences_cubit_test.dart`
- `supabase/migrations/0016_dzieciecylublin_notification_channels.sql` (nowy)
- `supabase/functions/dzieciecylublin__send-email/` (usunąć lokalnie)
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiany w Realtime powiadomień.
- Dodawanie nowych kanałów powiadomień.
- Wysyłanie e-maili przez Supabase Auth (reset hasła pozostaje).
- Usuwanie pól `messages`, `listings`, `watched`, `reservations`.
- Testy widgetowe.

## Szczegóły implementacyjne

### 1. Model

W `notification_channel.dart` zmień enum na:

```dart
enum NotificationChannel { inApp, off }
```

W `notification_preferences_model.dart`:

- pozostaw cztery pola kanałów,
- usuń gettery `emailMessages`, `emailListings`, `emailWatched`, `emailReservations`,
- uprość gettery `inAppMessages`, `inAppListings`, `inAppWatched`, `inAppReservations` do porównania z `NotificationChannel.inApp`,
- zaktualizuj komentarz klasy, usuwając wzmiankę o e-mailu.

### 2. Repozytorium

W `notification_preferences_repository.dart` mapuj tylko:

- `NotificationChannel.inApp` → `'inApp'`,
- `NotificationChannel.off` → `'off'`.

Przy odczycie:

- `'both'` → `NotificationChannel.inApp` (użytkownik miał włączone powiadomienia in-app),
- `'email'` → `NotificationChannel.off` (e-mail znika, więc nie zostaje żaden kanał),
- `'off'` → `NotificationChannel.off`,
- `'inApp'` i nieznane wartości → `NotificationChannel.inApp`.

Nie połykaj błędów zapisu; zachowaj `debugPrint` i `rethrow`.

### 3. Ustawienia

W `profile_settings_screen.dart` zastąp cztery `_ChannelDropdown` czterema przełącznikami:

- wartość: odpowiednio `state.preferences.inAppMessages`, `inAppListings`, `inAppWatched`, `inAppReservations`,
- `onChanged`: `canEdit ? (value) => cubit.setMessages(value ? NotificationChannel.inApp : NotificationChannel.off) : null`,
- analogicznie dla `setListings`, `setWatched`, `setReservations`,
- etykiety: istniejące `notificationsMessagesLabel`, `notificationsListingsLabel`, `notificationsWatchedLabel`, `notificationsReservationsLabel`,
- użyj `SwitchListTile.adaptive`, wyrównania i stylu spójnego z ekranem ustawień,
- usuń klasę `_ChannelDropdown` i nieużywane importy.

Nie dodawaj nowych tekstów o e-mailu. Klucze `notificationChannelEmail` i `notificationChannelBoth` usuń z ARB.

### 4. Migracja 0016

Utwórz `supabase/migrations/0016_dzieciecylublin_notification_channels.sql`:

1. Znormalizuj istniejące wiersze:
   - `both` → `inApp`,
   - `email` → `off`,
   - każdą inną wartość spoza `inApp`/`off` → `inApp`.
2. Ustaw domyślne wartości kolumn na `inApp`.
3. Dodaj constraint sprawdzający, że każda z czterech kolumn należy do `('inApp', 'off')`.

Użyj `if exists`/`if not exists` tam, gdzie to bezpieczne. Constraint nazwij `dzieciecylublin__notification_preferences_channels_check`. Migracja nie może usuwać tabeli ani danych użytkowników.

Po zapisaniu pliku zastosuj migrację przez `Supabase MCP` jako `0016_dzieciecylublin_notification_channels`. Nie uruchamiaj `supabase db push` dla całego projektu.

### 5. Edge Function

Usuń lokalny katalog `supabase/functions/dzieciecylublin__send-email/`. Funkcja nie jest wdrożona; nie próbuj jej deployować. Jeśli w przyszłości pojawi się na liście funkcji zdalnych, usuń ją osobno przez panel Supabase lub CLI, ale nie nadpisuj innych funkcji.

### 6. Testy

W `notification_preferences_cubit_test.dart`:

- zamień `NotificationChannel.both` i `NotificationChannel.email` na `inApp`/`off`,
- pozostaw testy ładowania, zapisu, blokady i revertu,
- nie usuwaj testów Cubita.

## Komendy weryfikacyjne

```powershell
flutter gen-l10n
flutter analyze
flutter test test/features/notifications
flutter test test/features/profiles/presentation/cubit/profile_cubit_test.dart
```

Wyszukaj pozostałości:

```powershell
Get-ChildItem -Recurse -File -Path lib,test -Include *.dart |
  Select-String -Pattern "NotificationChannel\.email|NotificationChannel\.both|notificationChannelEmail|notificationChannelBoth|emailMessages|emailListings|emailWatched|emailReservations|_ChannelDropdown"
```

Oczekiwany wynik: brak wystąpień. Słowo "email" może pozostać wyłącznie w kontekście logowania, resetu hasła, pól profilu i adresów e-mail, nie powiadomień.

Sprawdź migrację:

```sql
select messages_channel, listings_channel, watched_channel, reservations_channel
from public.dzieciecylublin__notification_preferences
limit 20;
```

Wszystkie wartości muszą być `inApp` albo `off`.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 09 na `DONE`,
- dopisz notatkę: `Kanał e-mail usunięty; preferencje tylko inApp/off`.

## Commit message

```text
refactor(notifications): remove email channel
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/10_build-listing-keys-and-polish.md`.
