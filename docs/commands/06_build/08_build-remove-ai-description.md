# 08 - Usunięcie generatora opisu AI

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Usunąć z formularza ogłoszenia generator opisu AI oraz całą logikę i teksty z nim związane. Opis ogłoszenia pozostaje zwykłym polem tekstowym wypełnianym przez użytkownika.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 2, 3 i 4
- `docs/commands/06_build.md`
- `lib/features/listings/presentation/cubit/listing_form_cubit.dart`
- `lib/features/listings/presentation/ui/listing_form_screen.dart`
- `lib/features/listings/models/listing_description_generator.dart`
- `test/features/listings/presentation/cubit/listing_form_cubit_test.dart`
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`

## Wymagany kontekst

- `ListingFormCubit` ma `isGeneratingDescription` i metodę `generateDescription()`.
- Generator jest lokalną atrapą: `buildAiListingDescription()` składa opis z pól formularza.
- Formularz pokazuje przycisk `Generate AI description`, spinner i hint o AI.
- Test `generateDescription fills the description from the form fields` sprawdza tę funkcję.
- Opis ogłoszenia jest wymagany w formularzu i zapisywany w `ListingDraft`.

## Założenia

- Krok 07 jest wykonany i zacommitowany.
- Nie zmieniaj walidacji ani zapisu opisu.
- Nie usuwaj pól `title`, `description`, `category`, `condition`, `brand`, `district` ani `price`.
- Nie zmieniaj innych miejsc, które używają słowa "AI" w kontekście konfiguracji Supabase/MCP.

## Zależności

Krok 07. Ten krok musi poprzedzać krok 09, ponieważ zmienia stan `ListingFormCubit` i jego testy.

## Zakres plików

- `lib/features/listings/presentation/cubit/listing_form_cubit.dart`
- `lib/features/listings/presentation/cubit/listing_form_cubit.freezed.dart` (wygenerowany)
- `lib/features/listings/presentation/ui/listing_form_screen.dart`
- `lib/features/listings/models/listing_description_generator.dart` (usunąć)
- `test/features/listings/presentation/cubit/listing_form_cubit_test.dart`
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiany w opublikowanych ogłoszeniach i ich opisach.
- Zmiany w polach formularza, walidacji i zapisie.
- Usuwanie konfiguracji AI/MCP z ekranu brakujących kluczy Supabase.
- Nowe funkcje zastępcze.
- Testy widgetowe.

## Szczegóły implementacyjne

### 1. Cubit

W `lib/features/listings/presentation/cubit/listing_form_cubit.dart`:

- usuń import `../../models/listing_description_generator.dart`,
- usuń pole `@Default(false) bool isGeneratingDescription` ze stanu,
- usuń metodę `generateDescription()` w całości,
- usuń `debugPrint` i `debugPrintStack` związane z tą metodą, jeśli nie są używane gdzie indziej,
- pozostaw `descriptionChanged()` i zapis opisu bez zmian.

Po zmianie stanu uruchom:

```powershell
dart run build_runner build -d
```

### 2. UI

W `lib/features/listings/presentation/ui/listing_form_screen.dart` usuń z sekcji opisu:

- `OutlinedButton.icon` z `Icons.auto_awesome` i `cubit.generateDescription`,
- warunkowy spinner `isGeneratingDescription`,
- tekst `listingFormAiHint`,
- nadmiarowe `SizedBox` pozostawione po usuniętych elementach.

Pole `TextField` opisu ma pozostać bez zmian: wieloliniowe, z hintem, walidacją i zapisem.

### 3. Usunięcie generatora

Usuń plik `lib/features/listings/models/listing_description_generator.dart`. Nie przenoś jego logiki do innego miejsca.

### 4. Testy

W `test/features/listings/presentation/cubit/listing_form_cubit_test.dart` usuń test `generateDescription fills the description from the form fields` w całości. Nie zastępuj go testem widgetowym.

Pozostałe testy formularza muszą nadal przechodzić, w szczególności walidacja, zapis, edycja i cleanup zdjęć.

### 5. ARB

Usuń z `app_en.arb` i `app_pl.arb`:

- `listingFormGenerateDescription`,
- `listingFormGeneratingDescription`,
- `listingFormAiHint`.

Nie usuwaj tekstów o AI agent/MCP z ekranu konfiguracji Supabase.

## Komendy weryfikacyjne

```powershell
dart run build_runner build -d
flutter gen-l10n
flutter analyze
flutter test test/features/listings
```

Wyszukaj pozostałości:

```powershell
Get-ChildItem -Recurse -File -Path lib,test -Include *.dart |
  Select-String -Pattern "generateDescription|isGeneratingDescription|buildAiListingDescription|listingFormGenerateDescription|listingFormGeneratingDescription|listingFormAiHint|auto_awesome"
```

Oczekiwany wynik: brak wystąpień. W formularzu nie może być przycisku ani tekstu sugerującego automatyczne generowanie opisu.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 08 na `DONE`,
- dopisz notatkę: `Generator opisu AI usunięty z formularza i Cubita`.

## Commit message

```text
refactor(listings): remove ai description generator
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/09_build-remove-email-channel.md`.
