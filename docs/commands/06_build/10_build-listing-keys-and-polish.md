# 10 - Klucze listingów i stany akcji

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Dodać stabilne `ValueKey` do wszystkich interakcji i kontenerów danych w feedzie, szczegółach ogłoszenia, formularzu i „Moich ogłoszeniach”. Dopiąć empty state z akcją dodania, błędy inline także przy niepustych listach oraz potwierdzanie utraty niezapisanych zmian.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 3, 4, 7 i 9
- `docs/commands/06_build.md`
- `lib/features/listings/presentation/ui/sell_screen.dart`
- `lib/features/listings/presentation/ui/widgets/listing_result_card.dart`
- `lib/features/listings/presentation/ui/widgets/listing_details_sheet.dart`
- `lib/features/listings/presentation/ui/listing_details_screen.dart`
- `lib/features/listings/presentation/ui/listing_form_screen.dart`
- `lib/features/listings/presentation/ui/my_listings_screen.dart`
- `test/features/listings/presentation/cubit/listing_search_cubit_test.dart`
- `test/features/listings/presentation/cubit/my_listings_cubit_test.dart`

## Wymagany kontekst

- Feed ma już wyszukiwanie, filtry, sort, widoki, zapis wyszukiwania, obserwowanie i retry, ale prawie bez stabilnych kluczy.
- `ListingResultCard` przyjmuje `super.key`, ale nie dostaje klucza z feedu.
- `_WatchButton` nie zna `listing.id`.
- `_EmptyResults` nie ma akcji dodania ogłoszenia; ma tylko czyszczenie filtrów.
- `_ResultsArea` pokazuje błąd tylko wtedy, gdy lista wyników jest pusta.
- Formularz ma `PopScope` i dialog utraty zmian, ale `_hasUnsavedChanges()` nie wykrywa usunięcia istniejącego zdjęcia.
- „Moje ogłoszenia” mają zakładki i menu akcji bez stabilnych kluczy.
- Szczegóły pokazują błąd akcji inline, ale nie mają kluczy akcji.

## Założenia

- Kroki 01-09 są wykonane i zacommitowane.
- Nie zmieniaj logiki `ListingSearchCubit`, `MyListingsCubit` ani `ListingFormCubit` poza tym, co konieczne dla nowych callbacków UI.
- Klucze mają identyfikować dane po `id`, nie po indeksie, z wyjątkiem zdjęć formularza (`form-photo-<index>`) i galerii (`details-photo-<index>`).
- `form-delete` nie jest dodawany w tym kroku: usuwanie ogłoszenia odbywa się z menu „Moich ogłoszeń” i ma klucz `my-listings-action-<id>`. Nie dodawaj nowej akcji usuwania do formularza.

## Zależności

Krok 09. Ten krok musi poprzedzać krok 11; krok 11 dodaje klucze czatu, powiadomień i profilu.

## Zakres plików

- `lib/features/listings/presentation/ui/sell_screen.dart`
- `lib/features/listings/presentation/ui/widgets/listing_result_card.dart`
- `lib/features/listings/presentation/ui/widgets/listing_details_sheet.dart`
- `lib/features/listings/presentation/ui/listing_details_screen.dart` tylko jeśli trzeba przekazać nowe parametry
- `lib/features/listings/presentation/ui/listing_form_screen.dart`
- `lib/features/listings/presentation/ui/my_listings_screen.dart`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiany logiki filtrów, sortowania, wyszukiwania i rezerwacji.
- Nowe ekrany i Cubity.
- Klucze czatu, powiadomień i profilu (krok 11).
- Testy widgetowe.

## Szczegóły implementacyjne

### 1. Feed

W `sell_screen.dart` dodaj:

- `ValueKey('feed-search')` do `TextField` w `_SearchRow`,
- `ValueKey('feed-save-search')` do `IconButton` zapisu wyszukiwania,
- `ValueKey('feed-filter')` do `IconButton` w `_FilterButton`,
- `ValueKey('feed-sort')` do `TextButton.icon` sortowania,
- `ValueKey('feed-view-toggle')` do `SegmentedButton<ListingViewMode>`,
- `ValueKey('feed-empty')` do korzenia `_EmptyResults`,
- `ValueKey('feed-empty-add')` do przycisku dodania ogłoszenia w empty state,
- `ValueKey('feed-error')` do korzenia `_SearchError` oraz do bannera błędu,
- `ValueKey('feed-retry')` do przycisku retry.

W `_ResultsArea`:

- gdy `state.errorKey != null` i `state.results.isNotEmpty`, pokaż nad listą banner `SelectableText` z `messageForErrorKey` i przyciskiem retry, zamiast ukrywać błąd,
- gdy `state.results.isEmpty`, zachowaj pełny empty state,
- dodaj `onAddListing` do `_EmptyResults` i pokaż `sellNavAddListing` także wtedy, gdy filtry są aktywne,
- nie zmieniaj zachowania czyszczenia filtrów.

W `_EmptyResults` dodaj przycisk dodania obok lub pod przyciskiem czyszczenia filtrów. Oba przyciski mają być widoczne, jeśli mają akcję.

W `_ListResults` i `_GridResults` przekaż `key: ValueKey('feed-card-${listing.id}')` do `ListingResultCard`.

W `ListingResultCard`:

- dodaj `listingId` do `_Thumbnail` lub przekaż `listing.id` do `_WatchButton`,
- ustaw `ValueKey('feed-watch-${listing.id}')` na przycisku obserwowania.

### 2. Szczegóły

W `listing_details_sheet.dart`:

- dodaj `ValueKey('details-photo-$index')` do elementów `_PhotoGallery`,
- dodaj `ValueKey('details-chat')` do przycisku czatu,
- dodaj `ValueKey('details-call')` i `ValueKey('details-sms')` do przycisków telefonu i SMS,
- dodaj `ValueKey('details-reserve')` do głównego przycisku akcji (kupię/oddam/mam to),
- dodaj `ValueKey('details-report')` do `PopupMenuButton`,
- dodaj opcjonalne `isWatched` i `onToggleWatched` do `ListingDetailsSheet` oraz `showListingDetailsSheet`,
- gdy callback jest przekazany, pokaż przycisk obserwowania z `ValueKey('details-watch')` i etykietą `sellWatchTooltip`/`sellUnwatchTooltip`; gdy go nie ma, nie pokazuj przycisku.

W `sell_screen.dart` przekaż `isWatched: state.watchedIds.contains(listing.id)` i `onToggleWatched: () => cubit.toggleWatched(listing.id)`.

W `listing_details_screen.dart` nie dodawaj obserwowania; ten ekran otwiera się z powiadomienia i nie ma stanu obserwowanych.

Błędy `ListingContactCubit` pozostają inline i mają być widoczne przy błędzie wysłania wiadomości.

### 3. Formularz

W `listing_form_screen.dart` dodaj:

- `ValueKey('form-title')` do pola tytułu,
- `ValueKey('form-description')` do pola opisu,
- `ValueKey('form-category')` i `ValueKey('form-district')` do `_DropdownField`,
- `ValueKey('form-price')` do pola ceny, jeśli jest widoczne,
- `ValueKey('form-photo-add')` do kafelka dodawania zdjęcia,
- `ValueKey('form-photo-$index')` do nowych i istniejących zdjęć,
- `ValueKey('form-save')` do przycisku zapisu.

Uzupełnij `_hasUnsavedChanges()` o porównanie `state.existingPhotoUrls` z `_initialState.existingPhotoUrls`, aby usunięcie istniejącego zdjęcia również wymagało potwierdzenia. Zachowaj `PopScope` i blokadę przycisku podczas `isSaving`.

Nie zmieniaj zasady: sukces zamyka formularz i pokazuje `SnackBar`, błąd zostawia formularz otwarty z `SelectableText` inline.

### 4. Moje ogłoszenia

W `my_listings_screen.dart` dodaj:

- `ValueKey('my-listings-tab-active')`, `my-listings-tab-finished`, `my-listings-tab-reserved` do `Tab`,
- `ValueKey('my-listings-card-${listing.id}')` do `_ListingCard`,
- `ValueKey('my-listings-action-${listing.id}')` do `PopupMenuButton` w `_ListingMenu`,
- `ValueKey('my-listings-error')` do błędu listy,
- `ValueKey('my-listings-retry')` do retry,
- `ValueKey('my-listings-action-error')` do bannera błędu akcji.

Gdy `state.errorKey != null` i lista nie jest pusta, pokaż banner błędu z retry nad listą; nie ukrywaj istniejących danych. Gdy lista jest pusta, zachowaj pełny `_ListingsError`.

Nie zmieniaj logiki potwierdzeń zakończenia i usunięcia ani success `SnackBar` po akcji.

### 5. Weryfikacja

```powershell
flutter analyze
flutter test test/features/listings
```

Wyszukaj wymagane klucze:

```powershell
Get-ChildItem -Recurse -File -Path lib\features\listings -Include *.dart |
  Select-String -Pattern "feed-search|feed-filter|feed-sort|feed-view-toggle|feed-save-search|feed-card-|feed-watch-|feed-empty|feed-error|feed-retry|details-photo-|details-chat|details-call|details-sms|details-reserve|details-watch|details-report|form-title|form-description|form-price|form-district|form-category|form-photo-add|form-photo-|form-save|my-listings-tab-|my-listings-card-|my-listings-action-"
```

Oczekiwany wynik: wszystkie klucze występują w kodzie, a lista elementów używa `listing.id`, nie `index`.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 10 na `DONE`,
- dopisz notatkę: `Klucze feedu, szczegółów, formularza i moich ogłoszeń; empty/error polish`.

## Commit message

```text
feat(listings): add stable keys and polish list states
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/11_build-chat-notifications-profile-keys.md`.
