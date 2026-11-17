# 02 - Usunięcie odległości

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Usunąć odległość z modelu, danych, sortowania i UI oraz usunąć kolumnę `distance_km` z Supabase. Po tym kroku feed pokazuje wszystkie aktywne ogłoszenia bez limitu odległości, a domyślne sortowanie to `newest`.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 6 i 7
- `docs/commands/06_build.md`
- `lib/features/listings/models/listing_model.dart`
- `lib/features/listings/models/listing_sort_option.dart`
- `lib/features/listings/data/datasources/listing_data_source.dart`
- `lib/features/listings/data/repositories/listing_repository.dart`
- `lib/features/listings/presentation/cubit/listing_search_cubit.dart`
- `lib/features/listings/presentation/ui/listing_filter_labels.dart`
- `lib/features/listings/presentation/ui/widgets/listing_sort_sheet.dart`
- `lib/features/listings/presentation/ui/widgets/listing_result_card.dart`
- `lib/features/listings/presentation/ui/widgets/listing_details_sheet.dart`
- `lib/app/notifications/presentation/cubit/notifications_cubit.dart`
- `test/features/listings/presentation/cubit/listing_search_cubit_test.dart`
- `test/app/notifications/presentation/cubit/notifications_cubit_test.dart`
- `supabase/migrations/0007_dzieciecylublin_tables.sql`

## Wymagany kontekst

- `ListingModel` ma pole `distanceKm` z domyślną wartością `0`.
- Feed korzysta z `watchNearbyListings()`, które pobiera wszystkie aktywne ogłoszenia, ale nazwa sugeruje filtrowanie po odległości.
- Domyślny sort to `ListingSortOption.nearest`, a `ListingSortOption` zawiera `nearest`.
- Karty i szczegóły pokazują `_DistanceRow` oraz `sellDistanceLabel`.
- `nearestListingColorKey` w `listing_color_matcher.dart` dotyczy dopasowania koloru zdjęcia, nie lokalizacji. Nie usuwaj go.
- Tabela ogłoszeń nie ma danych zależnych od `distance_km`. Kolumna jest nieużywana po zmianie kodu.

## Założenia

- Krok 01 jest wykonany i zacommitowany.
- Nie ma niezatwierdzonych zmian w plikach listings.
- Możesz zastosować migrację Supabase przez MCP.

## Zależności

Krok 01. Ten krok nie może być wykonany równolegle z krokiem 03, ponieważ oba dotykają `ListingRepository`/testów i generowanych plików.

## Zakres plików

- `lib/features/listings/models/listing_model.dart`
- `lib/features/listings/models/listing_model.freezed.dart` (generowany)
- `lib/features/listings/models/listing_sort_option.dart`
- `lib/features/listings/data/datasources/listing_data_source.dart`
- `lib/features/listings/data/repositories/listing_repository.dart`
- `lib/features/listings/presentation/cubit/listing_search_cubit.dart`
- `lib/features/listings/presentation/cubit/listing_search_cubit.freezed.dart` (generowany)
- `lib/features/listings/presentation/ui/listing_filter_labels.dart`
- `lib/features/listings/presentation/ui/widgets/listing_sort_sheet.dart`
- `lib/features/listings/presentation/ui/widgets/listing_result_card.dart`
- `lib/features/listings/presentation/ui/widgets/listing_details_sheet.dart`
- `lib/app/notifications/presentation/cubit/notifications_cubit.dart`
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`
- `test/features/listings/presentation/cubit/listing_search_cubit_test.dart`
- `test/app/notifications/presentation/cubit/notifications_cubit_test.dart`
- Nowy plik `supabase/migrations/0014_dzieciecylublin_remove_distance.sql`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiany w `listing_color_matcher.dart` i `nearestListingColorKey`.
- Zmiany w czacie, auth, Home i profilu.
- Nowe filtry lokalizacji.
- Testy widgetowe i integracyjne.

## Szczegóły implementacyjne

### 1. Model i sortowanie

W `ListingModel` usuń pole `distanceKm` i wszystkie jego wystąpienia w konstruktorach, testach i danych preview. Uruchom `dart run build_runner build -d`, aby odświeżyć `listing_model.freezed.dart`.

W `ListingSortOption` pozostaw tylko:

```dart
enum ListingSortOption { newest, cheapest, mostExpensive }
```

W `ListingSearchState` ustaw domyślne sortowanie na `ListingSortOption.newest`. Usuń gałąź `nearest` z `_comparatorFor`. Domyślne sortowanie ma sortować po `createdAt` malejąco, zgodnie z istniejącym `newest`.

### 2. Repozytorium i data source

Przemianuj `watchNearbyListings()` na `watchActiveListings()` w:

- abstrakcji i implementacji `ListingDataSource`,
- `PreviewListingDataSource`,
- abstrakcji i implementacji `ListingRepository`,
- `ListingSearchCubit`,
- `NotificationsCubit`,
- testach i mockach.

Zmień logi `debugPrint`, aby używały nowej nazwy. Nie zmieniaj zapytania Supabase: nadal pobiera `status = 'active'` i sortuje po `created_at` malejąco. Usuń mapowanie `distance_km` z repozytorium i wszystkie wpisy `'distance_km'` z danych preview.

W `PreviewListingDataSource` możesz przemianować `_initialNearbyListings` na `_initialActiveListings`; identyfikatory `nearby-*` nie mają znaczenia funkcjonalnego, ale jeśli je zmieniasz, zaktualizuj wszystkie odwołania.

### 3. UI

- W `listing_result_card.dart` usuń `_DistanceRow` i wszystkie trzy użycia.
- W `listing_details_sheet.dart` usuń obliczanie `distance` i dopisz samą dzielnicę. Nie zostawiaj podwójnych separatorów ani pustych miejsc.
- W `listing_sort_sheet.dart` usuń ikonę i opcję `nearest`.
- W `listing_filter_labels.dart` usuń mapowanie `ListingSortOption.nearest`.
- Usuń z ARB `sellDistanceLabel` i `sortNearest` w EN i PL.
- Nie usuwaj `sellNearbyTitle`, chyba że w tym samym kroku zastąpisz je nowym sensownym kluczem; brak zmiany tego klucza jest akceptowalny.

### 4. Migracja

Utwórz `supabase/migrations/0014_dzieciecylublin_remove_distance.sql`:

```sql
-- Distance is not part of the MVP; listings are filtered by district.
alter table public.dzieciecylublin__listings
  drop column if exists distance_km;
```

Zastosuj migrację przez Supabase MCP po tym, jak kod przestanie czytać `distance_km` i testy przejdą.

### 5. Testy

W `listing_search_cubit_test.dart`:

- usuń wszystkie argumenty `distanceKm`,
- zmień nazwę testu `sorts nearby listings by distance by default` na test domyślnego sortowania `newest`,
- zaktualizuj oczekiwane kolejności wyników zgodnie z `createdAt`: `far` (28.10), `middle` (25.10), `nearest` (20.10),
- zmień weryfikacje `watchNearbyListings` na `watchActiveListings`.

W `notifications_cubit_test.dart` zmień mock `watchNearbyListings` na `watchActiveListings`. Sprawdź też inne testy, które mogą używać starej nazwy lub pola `distanceKm`.

## Komendy weryfikacyjne

```powershell
dart run build_runner build -d
flutter gen-l10n
flutter analyze
flutter test
```

Wyszukaj pozostałości:

```powershell
Get-ChildItem -Recurse -File -Path lib,test -Include *.dart |
  Select-String -Pattern "distanceKm|distance_km|ListingSortOption\.nearest|sortNearest|sellDistanceLabel|watchNearbyListings"
```

Dozwolone pozostałości to `nearestListingColorKey` i `bestDistance` w `listing_color_matcher.dart` oraz test tego dopasowania koloru. Poza tym wynik ma być pusty.

Zastosuj migrację i sprawdź:

```sql
select column_name
from information_schema.columns
where table_schema = 'public'
  and table_name = 'dzieciecylublin__listings'
  and column_name = 'distance_km';
```

Wynik ma być pusty. Uruchom `supabase_mcp_get_advisors` dla `performance` i `security`.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 02 na `DONE`,
- dopisz notatkę: `distanceKm usunięte z modelu, UI, testów i Supabase`.

## Commit message

```text
refactor(listings): remove distance filtering from marketplace
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/03_build-chat-signed-urls.md`.
