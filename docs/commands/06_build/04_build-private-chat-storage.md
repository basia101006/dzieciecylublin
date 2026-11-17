# 04 - Prywatny storage czatu i sprzątanie konta

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Uczynić bucket `dzieciecylublin__chat-attachments` prywatnym, ograniczyć odczyt do uczestników rozmowy i usuwać pliki użytkownika z obu bucketów przed usunięciem konta. Po tym kroku publiczny URL załącznika czatu nie działa, a osierocone pliki nie pozostają po usunięciu konta.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 6 i 7
- `docs/commands/06_build.md`
- `supabase/migrations/0012_dzieciecylublin_chat_delete_attachments.sql`
- `supabase/migrations/0007_dzieciecylublin_tables.sql` (storage zdjęć ogłoszeń)
- `lib/features/chat/data/datasources/conversation_data_source.dart`
- `lib/features/chat/data/repositories/conversation_repository.dart`
- `lib/app/profile/presentation/cubit/account_actions_cubit.dart`
- `lib/features/auth/data/repositories/auth_repository.dart`
- `lib/core/di/app_module.dart`
- `test/app/profile/presentation/cubit/account_actions_cubit_test.dart`

## Wymagany kontekst

- Bucket czatu jest tworzony jako publiczny w migracji `0012`.
- Polityka odczytu czatu jest publiczna: `to public using (bucket_id = ...)`.
- Ścieżka pliku czatu ma format `{userId}/{conversationId}/{timestamp}.{ext}`.
- `dzieciecylublin__listing-photos` pozostaje publiczny i nie zmienia polityk.
- Wspólna funkcja `delete-account` usuwa konto i kaskadowo wiersze, ale nie usuwa plików ze Storage.
- `AccountActionsCubit` wywołuje `AuthRepository.deleteAccount()`, a następnie `signOut()`.
- `AuthRepository.currentPrincipal?.userId` jest dostępny synchronicznie przed usunięciem konta.
- Błąd sprzątania plików nie może blokować usunięcia konta. Użytkownik ma dostać sukces, a błąd ma być zalogowany.

## Założenia

- Krok 03 jest wykonany i zacommitowany. Czat używa podpisanych URL-i.
- Nie ma danych produkcyjnych w bucketach.
- Supabase MCP jest dostępny.

## Zależności

Krok 03. Ten krok zależy od podpisanych URL-i, bo po zmianie bucketu na prywatny publiczne URL-e przestaną działać.

## Zakres plików

- Nowy plik `lib/core/account/account_files_data_source.dart`
- Nowy plik `lib/core/account/account_files_repository.dart`
- `lib/core/di/app_module.dart`
- `lib/core/di/injection.config.dart` (generowany)
- `lib/app/profile/presentation/cubit/account_actions_cubit.dart`
- `lib/app/profile/presentation/cubit/account_actions_cubit.freezed.dart` (generowany, jeśli zmienia się stan)
- `test/app/profile/presentation/cubit/account_actions_cubit_test.dart`
- Nowe testy `test/core/account/account_files_repository_test.dart`
- Nowy plik `supabase/migrations/0015_dzieciecylublin_private_chat_storage.sql`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiana bucketu zdjęć ogłoszeń.
- Zmiana wspólnej Edge Function `delete-account`.
- Automatyczne czyszczenie osieroconych plików po stronie serwera.
- Nowe tabele i RPC.
- Testy integracyjne Storage.

## Szczegóły implementacyjne

### 1. Migracja Storage

Utwórz `supabase/migrations/0015_dzieciecylublin_private_chat_storage.sql`.

Ustaw bucket jako prywatny:

```sql
update storage.buckets
set public = false
where id = 'dzieciecylublin__chat-attachments';
```

Usuń publiczną politykę odczytu:

```sql
drop policy if exists "dzieciecylublin chat attachments read"
  on storage.objects;
```

Utwórz odczyt tylko dla uczestników rozmowy:

```sql
create policy "dzieciecylublin chat attachments read participants"
  on storage.objects for select
  to authenticated
  using (
    bucket_id = 'dzieciecylublin__chat-attachments'
    and exists (
      select 1
      from public.dzieciecylublin__conversations conversation
      where conversation.id::text = (storage.foldername(name))[2]
        and (
          conversation.buyer_id = (select auth.uid())
          or conversation.seller_id = (select auth.uid())
        )
    )
  );
```

Dla `insert` zachowaj własny folder i dodaj wymóg uczestnictwa w rozmowie:

```sql
drop policy if exists "dzieciecylublin chat attachments insert own"
  on storage.objects;
create policy "dzieciecylublin chat attachments insert own"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'dzieciecylublin__chat-attachments'
    and (storage.foldername(name))[1] = (select auth.uid())::text
    and exists (
      select 1
      from public.dzieciecylublin__conversations conversation
      where conversation.id::text = (storage.foldername(name))[2]
        and (
          conversation.buyer_id = (select auth.uid())
          or conversation.seller_id = (select auth.uid())
        )
    )
  );
```

Dla `delete` pozostaw własny folder. Usuń politykę `update`, jeśli istnieje:

```sql
drop policy if exists "dzieciecylublin chat attachments update own"
  on storage.objects;
```

Nie dodawaj polityki `update`.

### 2. Warstwa danych sprzątania

Utwórz `account_files_data_source.dart`:

```dart
abstract class AccountFilesDataSource {
  Future<void> deleteUserFiles(String userId);
}
```

Implementacja `SupabaseAccountFilesDataSource` przyjmuje `SupabaseClient`. Usuwa rekurencyjnie pliki z bucketów:

- `dzieciecylublin__listing-photos`,
- `dzieciecylublin__chat-attachments`.

Zasady:

- listuj folder `userId` w każdym buckecie,
- `storage.list(path: prefix)` nie jest rekurencyjne: dla elementów z `id == null` traktuj jako folder i zejdź niżej,
- dla plików zbieraj pełne ścieżki,
- usuwaj partiami po maksymalnie 100 ścieżek,
- ignoruj brak plików, ale nie ignoruj błędów Storage,
- każdy błąd loguj przez `debugPrint` i rethrowuj.

Dodaj `PreviewAccountFilesDataSource` jako no-op. Wybór implementacji w `AppModule`:

```dart
AppConfig.usesPreviewDataSources
    ? PreviewAccountFilesDataSource()
    : SupabaseAccountFilesDataSource(supabaseClient);
```

Utwórz `account_files_repository.dart`:

```dart
abstract class AccountFilesRepository {
  Future<void> deleteUserFiles(String userId);
}
```

`AccountFilesRepositoryImpl` z `@LazySingleton(as: AccountFilesRepository)` deleguje do data source, loguje błąd i rethrowuje.

### 3. Podłączenie do usuwania konta

W `AccountActionsCubit` dodaj `AccountFilesRepository` do konstruktora i pola.

W `deleteAccount()` przed `_authRepository.deleteAccount()`:

```dart
final userId = _authRepository.currentPrincipal?.userId;
if (userId != null && userId.isNotEmpty) {
  try {
    await _accountFilesRepository.deleteUserFiles(userId);
  } catch (error) {
    // Orphaned files are private and cannot leak; deletion must still proceed.
    debugPrint(
      '[AccountActionsCubit] account files cleanup error: $error',
    );
  }
}
```

Nie zmieniaj kolejności dalszych wywołań: po cleanupie `_authRepository.deleteAccount()`, potem `signOut()`. Cleanup nie może ustawiać `errorKey` ani przerywać akcji.

Uruchom `dart run build_runner build -d`, aby zaktualizować DI.

### 4. Testy

W `account_actions_cubit_test.dart`:

- dodaj mock `AccountFilesRepository`,
- zaktualizuj konstruktor Cubita,
- sprawdź, że `deleteAccount()` wywołuje cleanup z bieżącym `userId`,
- sprawdź, że błąd cleanupu nie blokuje `AuthRepository.deleteAccount()` i kończy się sukcesem,
- zachowaj istniejące testy sign out i delete.

Dodaj `account_files_repository_test.dart`:

- repository deleguje do data source,
- błąd data source jest logowany i rethrowowany.

Nie testuj prawdziwego Storage. Polityki weryfikuj przez MCP i advisors.

## Komendy weryfikacyjne

```powershell
dart run build_runner build -d
flutter analyze
flutter test test/app/profile test/core/account
```

Zastosuj migrację przez Supabase MCP jako `dzieciecylublin_private_chat_storage`. Sprawdź:

```sql
select id, public
from storage.buckets
where id in (
  'dzieciecylublin__listing-photos',
  'dzieciecylublin__chat-attachments'
);
```

Oczekiwane: zdjęcia ogłoszeń `public = true`, czat `public = false`.

```sql
select policyname, cmd, roles, qual, with_check
from pg_policies
where schemaname = 'storage'
  and tablename = 'objects'
  and policyname like 'dzieciecylublin chat attachments%';
```

Oczekiwane: brak polityki `update`, odczyt dla `authenticated`, brak odczytu dla `public`.

Uruchom `supabase_mcp_get_advisors` dla `security` i `performance`.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 04 na `DONE`,
- dopisz notatkę: `prywatny bucket czatu, cleanup plików przy delete account`.

## Commit message

```text
feat(chat): privatize attachments and clean account files
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/05_build-welcome-auth.md`.
