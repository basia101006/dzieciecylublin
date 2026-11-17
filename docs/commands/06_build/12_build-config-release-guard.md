# 12 - Release guard i konfiguracja

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Dopiąć start aplikacji bez kluczy Supabase: release ma pokazywać `MissingSupabaseKeysScreen` i nie uruchamiać preview data sources, a preview ma działać wyłącznie w debug buildzie. Zastąpić twardy tytuł `XII` lokalizowanym `appName`.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 2, 7, 8 i 10
- `docs/commands/06_build.md`
- `lib/main.dart`
- `lib/app/app.dart`
- `lib/app/ui/missing_supabase_keys_screen.dart`
- `lib/core/config/app_config.dart`
- `lib/core/config/api_keys.dart`
- `lib/core/di/app_module.dart`
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`
- `config/api-keys.example.json`

## Wymagany kontekst

- `AppConfig.hasSupabaseKeys` sprawdza obecność URL i publishable key.
- `AppConfig.usesPreviewDataSources` obecnie zwraca `true` dla każdego builda bez kluczy, także release.
- `AppModule` wybiera preview data sources na podstawie `hasSupabaseKeys`.
- `main.dart` inicjalizuje Supabase tylko przy kluczach, ale zawsze uruchamia RevenueCat i DI.
- `MissingSupabaseKeysScreen` istnieje i jest w pełni zlokalizowany, ale nie jest podłączony do startu aplikacji.
- `MaterialApp.title` ma twarde `XII` w `lib/app/app.dart`.
- W ARB brakuje klucza `appName`.
- `config/api-keys.json` jest ignorowany przez git; `config/api-keys.example.json` pozostaje w repo jako wzór.
- Release bez kluczy nie może wywołać `Supabase.instance.client`, bo klient nie został zainicjalizowany.

## Założenia

- Krok 11 jest wykonany i zacommitowany.
- Brak kluczy w debug buildzie nadal uruchamia preview data sources, żeby można było rozwijać UI bez backendu.
- Brak kluczy w release buildzie zatrzymuje bootstrap przed Supabase, RevenueCat i `configureDependencies()`.
- Nie dodawaj nowych funkcji marketplace ani zmian w ekranach poza niezbędnym wrapperem startowym.
- Nie commituj `config/api-keys.json` ani żadnych sekretów.

## Zależności

Krok 11. Ten krok poprzedza finalizację w kroku 13.

## Zakres plików

- `lib/core/config/app_config.dart`
- `lib/core/di/app_module.dart`
- `lib/main.dart`
- `lib/app/app.dart`
- `lib/app/ui/missing_supabase_keys_app.dart` (nowy minimalny wrapper)
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`
- pliki generowane l10n po `flutter gen-l10n`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiany wyglądu `MissingSupabaseKeysScreen`.
- Usuwanie kodu RevenueCat lub subskrypcji.
- Zmiany w DI niezwiązane z wyborem preview/Supabase.
- Nowe testy widgetowe.
- Konfiguracja sklepów, podpisywanie i publikacja.

## Szczegóły implementacyjne

### 1. `AppConfig`

W `app_config.dart`:

- dodaj import `package:flutter/foundation.dart` dla `kDebugMode`,
- ustaw `usesPreviewDataSources => kDebugMode && !hasSupabaseKeys`,
- dodaj `requiresSupabaseSetup => !hasSupabaseKeys && !kDebugMode`.

Dzięki temu preview data sources są możliwe wyłącznie w debug buildzie bez kluczy. Release bez kluczy jest jawnie rozpoznawany jako brak konfiguracji, a nie jako tryb preview.

### 2. Guard w `main.dart`

Po `WidgetsFlutterBinding.ensureInitialized()` sprawdź:

```dart
if (AppConfig.requiresSupabaseSetup) {
  runApp(const MissingSupabaseKeysApp());
  return;
}
```

Guard musi wykonać się przed `Supabase.initialize()`, `configureRevenueCat()` i `configureDependencies()`. W tym trybie nie wolno tworzyć `SupabaseClient` ani żadnego obiektu z DI zależnego od Supabase.

W debug buildzie bez kluczy zachowaj dotychczasowy start z preview data sources.

### 3. Minimalna aplikacja konfiguracyjna

Dodaj `lib/app/ui/missing_supabase_keys_app.dart` z lekkim `MaterialApp`, który nie korzysta z DI:

- `debugShowCheckedModeBanner: false`,
- `onGenerateTitle: (context) => context.l10n.appName`,
- `localizationsDelegates: AppLocalizations.localizationsDelegates`,
- `supportedLocales: AppLocalizations.supportedLocales`,
- motyw Material 3 z tym samym seed color `0xFF2196F3` co główna aplikacja,
- `home: const MissingSupabaseKeysScreen()`.

Wrapper ma być samowystarczalny: ekran nie może wymagać `SessionCubit`, `NotificationsCubit` ani żadnego repozytorium.

### 4. DI

W `AppModule` zmień wybór każdego preview data source z `AppConfig.hasSupabaseKeys ? Supabase... : Preview...` na `AppConfig.usesPreviewDataSources ? Preview... : Supabase...`.

Dotyczy wszystkich data sources wybieranych w `app_module.dart`, w tym auth, profilu, listingów, czatu, powiadomień, moderacji i wyszukiwań. Celem jest brak fallbacku do preview w release.

Nie zmieniaj `subscriptionDataSource` ani logiki RevenueCat, chyba że kompilator wymaga korekty przez nowy getter.

### 5. Lokalizowany tytuł aplikacji

W `app_en.arb` dodaj:

```json
"appName": "Kids' Lublin",
```

W `app_pl.arb` dodaj:

```json
"appName": "Dziecięcy Lublin",
```

W `lib/app/app.dart` usuń `title: 'XII'` i użyj:

```dart
onGenerateTitle: (context) => context.l10n.appName,
```

Upewnij się, że `MissingSupabaseKeysApp` używa tego samego mechanizmu.

Po zmianach ARB uruchom `flutter gen-l10n`.

### 6. Weryfikacja

```powershell
flutter gen-l10n
flutter analyze
flutter test
```

Sprawdź, że nie ma twardego tytułu ani niekontrolowanego preview:

```powershell
Select-String -Path lib\app\app.dart,lib\main.dart,lib\app\ui\missing_supabase_keys_app.dart -Pattern "XII|onGenerateTitle|MissingSupabaseKeysApp|requiresSupabaseSetup"
Select-String -Path lib\core\di\app_module.dart -Pattern "usesPreviewDataSources|hasSupabaseKeys"
```

Oczekiwany wynik:

- `XII` nie występuje jako tytuł aplikacji,
- `appName` jest używany przez `onGenerateTitle`,
- release bez kluczy kończy bootstrap na `MissingSupabaseKeysScreen`,
- preview data sources są wybierane tylko przez `usesPreviewDataSources`,
- `flutter analyze` i `flutter test` przechodzą.

Jeśli masz podłączone urządzenie lub emulator, wykonaj ręczny smoke check: uruchom build debug bez kluczy i potwierdź, że preview nadal działa, a następnie build release bez kluczy i potwierdź, że widać ekran konfiguracji, nie dane preview.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 12 na `DONE`,
- dopisz notatkę: `Release guard, preview tylko w debug, lokalizowany appName`.

## Commit message

```text
fix(config): guard release without Supabase keys
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/13_build-finalize.md`.
