# 06 - Home marketplace

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Ograniczyć Home do trzech trybów marketplace: Sprzedam, Oddam, Kupię. Usunąć pozostałe moduły, ekrany "wkrótce", blokady i zależność Home od płatnego planu. Po tym kroku Home prowadzi bezpośrednio do feedu w wybranym trybie.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 2, 3 i 4
- `docs/commands/06_build.md`
- `docs/DESIGN.md`
- `lib/features/home/ui/home_screen.dart`
- `lib/features/home/models/home_module.dart`
- `lib/features/home/ui/home_module_labels.dart`
- `lib/app/modules/ui/module_coming_soon_screen.dart`
- `lib/app/router/app_gate.dart`
- `test/features/home/models/home_module_test.dart`

## Wymagany kontekst

- `HomeScreen` przyjmuje `onOpenPaidModule` i `isPro`.
- Home renderuje 10 modułów z `HomeModule`; pierwszy to `salesPlatform`, reszta to placeholdery.
- Kliknięcie `salesPlatform` otwiera `_SellOptionsDialog` z trzema opcjami.
- `AppGate` obsługuje `_openPaidModule` i `ModuleComingSoonScreen`.
- `DESIGN.md` opisuje 10 modułów i odnosi się do nieistniejącego `simple_home_screen.dart`.
- Aplikacja ma już działające `SellScreen` dla trybów `sell`, `give`, `buy`.

## Założenia

- Krok 05 jest wykonany i zacommitowany.
- Logika feedu i `ListingMode` pozostaje bez zmian.
- Nie zmieniaj nazw trybów w `ListingMode`.

## Zależności

Krok 05. Ten krok musi poprzedzać krok 07, ponieważ usuwa bramkę płatnych modułów z Home i `AppGate`.

## Zakres plików

- `lib/features/home/ui/home_screen.dart`
- `lib/app/router/app_gate.dart`
- `lib/features/home/models/home_module.dart` (usunąć)
- `lib/features/home/ui/home_module_labels.dart` (usunąć)
- `lib/app/modules/ui/module_coming_soon_screen.dart` (usunąć)
- `test/features/home/models/home_module_test.dart` (usunąć)
- `docs/DESIGN.md`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiany w `SellScreen`, filtrach, kartach i szczegółach ogłoszeń.
- Usuwanie tekstów płatnego planu z profilu i ARB (krok 07).
- Zmiany w routingu poza Home.
- Nowe Cubity lub dane.
- Testy widgetowe.

## Szczegóły implementacyjne

### 1. HomeScreen

Przebuduj `HomeScreen` tak, aby przyjmował tylko:

```dart
final VoidCallback onOpenSales;
final VoidCallback onOpenGive;
final VoidCallback onOpenBuy;
```

Usuń `isPro`, `onOpenPaidModule`, `_homeModules`, `_CategoryChip`, `_SellOptionsDialog`, `_DialogOption` i import `home_module.dart` oraz `home_module_labels.dart`.

Wyświetl trzy duże, czytelne elementy w `SafeArea` + `SingleChildScrollView`:

- Sprzedam: `l10n.homeSellOptionSell`, opis `l10n.homeSellOptionSellDescription`, ikona `Icons.sell_outlined`, `ValueKey('home-mode-sell')`, `onTap: onOpenSales`.
- Oddam: `l10n.homeSellOptionGive`, opis `l10n.homeSellOptionGiveDescription`, ikona `Icons.volunteer_activism_outlined`, `ValueKey('home-mode-give')`, `onTap: onOpenGive`.
- Kupię: `l10n.homeSellOptionBuy`, opis `l10n.homeSellOptionBuyDescription`, ikona `Icons.shopping_bag_outlined`, `ValueKey('home-mode-buy')`, `onTap: onOpenBuy`.

Zachowaj spójny styl z resztą aplikacji, użyj `context.l10n`, nie hardcoduj tekstów. Nie dodawaj badge'y "wkrótce", ikon lock ani ekranów pośrednich. Kliknięcie ma od razu otwierać właściwy feed.

Home nie ma Cubita i nie ładuje danych. Stan ładowania, błędu i empty należy do `SellScreen`/`ListingSearchCubit`.

### 2. AppGate

W `lib/app/router/app_gate.dart`:

- usuń import `home_module.dart`,
- usuń import `module_coming_soon_screen.dart`,
- usuń import `paywall_presenter.dart`, jeśli nie jest już używany w tym pliku,
- usuń `onOpenPaidModule` z `HomeScreen`,
- usuń `isPro` z `HomeScreen`,
- usuń funkcję `_openPaidModule` w całości.

Zostaw `_SalesScreen` i jego połączenie z powiadomieniami, profilem, czatem i moimi ogłoszeniami bez zmian.

### 3. Usunięcie plików

Usuń:

- `lib/features/home/models/home_module.dart`,
- `lib/features/home/ui/home_module_labels.dart`,
- `lib/app/modules/ui/module_coming_soon_screen.dart`,
- `test/features/home/models/home_module_test.dart`.

Usuń puste katalogi, jeśli powstaną. Nie usuwaj `ModuleComingSoon` tekstów z ARB w tym kroku; zrobi to krok 07/13.

### 4. DESIGN.md

Zaktualizuj `docs/DESIGN.md`:

- opisz Home jako trzy tryby marketplace,
- popraw ścieżkę z `lib/features/home/ui/simple_home_screen.dart` na `lib/features/home/ui/home_screen.dart`,
- usuń opis 10 modułów, blokad i ekranów "wkrótce",
- nie dodawaj obietnic funkcji spoza MVP.

## Komendy weryfikacyjne

```powershell
flutter analyze
flutter test
```

Wyszukaj pozostałości:

```powershell
Get-ChildItem -Recurse -File -Path lib,test -Include *.dart |
  Select-String -Pattern "HomeModule|home_module|module_coming_soon|ModuleComingSoon|onOpenPaidModule|_openPaidModule"
```

Oczekiwany wynik: brak wystąpień. `isPro` może pozostać w sesji i subskrypcjach; nie może pozostać w `HomeScreen` ani `AppGate` jako parametr Home.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 06 na `DONE`,
- dopisz notatkę: `Home ograniczony do trzech trybów marketplace`.

## Commit message

```text
feat(home): limit home to three marketplace modes
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/07_build-remove-paid-plan-ui.md`.
