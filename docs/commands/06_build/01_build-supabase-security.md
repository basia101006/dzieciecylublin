# 01 - Bezpieczeństwo Supabase

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Utwardzić istniejące RLS, granty i indeksy Supabase bez zmiany UI. Po tym kroku polityki wiadomości i rozmów mają być rozdzielone według operacji, funkcje techniczne mają być niedostępne dla klientów, a klucze obce mają mieć indeksy.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, szczególnie sekcje 6 i 10
- `docs/commands/06_build.md`
- `supabase/migrations/0007_dzieciecylublin_tables.sql`
- `supabase/migrations/0010_dzieciecylublin_listing_engagement.sql`
- `supabase/migrations/0011_dzieciecylublin_moderation.sql`
- `supabase/migrations/0012_dzieciecylublin_chat_delete_attachments.sql`
- `lib/features/chat/data/datasources/conversation_data_source.dart`
- `lib/features/chat/data/repositories/conversation_repository.dart`
- `lib/features/listings/data/datasources/listing_data_source.dart`
- `lib/app/moderation/data/datasources/moderation_data_source.dart`

## Wymagany kontekst

- Migracje `0001`-`0012` są zaaplikowane na zdalnym projekcie.
- Tabele mają RLS, ale polityki `dzieciecylublin conversations participants` i `dzieciecylublin messages participants` są politykami `for all`. Pozwalają uczestnikowi rozmowy na zbyt szeroki zapis.
- Aplikacja nie edytuje treści wiadomości. Wiadomości są tylko wstawiane i usuwane.
- Aplikacja aktualizuje rozmowę o liczniki nieprzeczytanych, ostatnią wiadomość, archiwizację i znaczniki usunięcia po stronie uczestnika.
- Rozmowę tworzy kupujący. `buyer_id` to aktualny użytkownik, `seller_id` to sprzedawca ogłoszenia.
- Tabele są puste, więc można bezpiecznie dodawać ograniczenia bez migracji danych.
- Nie zmieniaj schematu tabel poza grantami i indeksami. Nie dodawaj nowych tabel.

## Założenia

- Kroki 01-13 są wykonywane po kolei.
- To jest pierwszy krok builda, więc nie ma wcześniejszych zmian builda.
- Supabase MCP jest dostępny i wskazuje właściwy projekt.

## Zależności

Brak. Ten krok musi zostać wykonany przed krokiem 02 i 03.

## Zakres plików

- Nowy plik `supabase/migrations/0013_dzieciecylublin_hardening.sql`.
- `docs/commands/06_build.md` tylko w zakresie statusu i notatki postępu.

## Poza zakresem

- Usuwanie `distance_km` (krok 02).
- Prywatny bucket czatu (krok 04).
- Zmiany w UI.
- Zmiany w Edge Functions.
- Nowe tabele, kolumny i RPC.
- Testy integracyjne i widgetowe.

## Szczegóły implementacyjne

Utwórz migrację `0013_dzieciecylublin_hardening.sql`. Użyj `drop policy if exists` przed `create policy`, aby migracja była idempotentna.

### 1. Rozmowy

Usuń politykę `dzieciecylublin conversations participants` i utwórz osobne polityki:

- `select`: `buyer_id = (select auth.uid()) or seller_id = (select auth.uid())`,
- `insert`:
  - `buyer_id = (select auth.uid())`,
  - `seller_id <> (select auth.uid())`,
  - `exists` ogłoszenia, którego `id = listing_id` i `seller_id = seller_id`,
- `update`: uczestnik w `using` i `with check`.

Nie twórz polityki `delete`. Usuwanie rozmowy w aplikacji jest soft delete przez `buyer_deleted_at`/`seller_deleted_at`.

Odbierz szeroki grant i nadaj tylko potrzebne kolumny:

```sql
revoke update, delete on table public.dzieciecylublin__conversations from authenticated;
grant select, insert on table public.dzieciecylublin__conversations to authenticated;
grant update (
  buyer_unread_count,
  seller_unread_count,
  last_message,
  last_message_at,
  is_archived,
  buyer_deleted_at,
  seller_deleted_at
) on table public.dzieciecylublin__conversations to authenticated;
```

Nie dodawaj `update` na `buyer_id`, `seller_id` ani `listing_id`. Dzięki temu uczestnik nie może przepisać rozmowy na inne konto.

### 2. Wiadomości

Usuń politykę `dzieciecylublin messages participants` i utwórz:

- `select` dla uczestnika rozmowy,
- `insert` tylko gdy `sender_id = (select auth.uid())` i nadawca jest uczestnikiem,
- `delete` tylko gdy `sender_id = (select auth.uid())` i nadawca jest uczestnikiem.

Nie twórz polityki `update`. Odbierz `update` na tabeli:

```sql
revoke update on table public.dzieciecylublin__messages from authenticated;
grant select, insert, delete on table public.dzieciecylublin__messages to authenticated;
```

Warunek uczestnika sprawdzaj przez `exists` na `dzieciecylublin__conversations`, tak jak w istniejącej polityce. Nie używaj `for all`.

### 3. Funkcje `security definer`

Odbierz `execute` funkcjom technicznym:

```sql
revoke execute on function public.dzieciecylublin__sync_listing_reservation()
  from public, anon, authenticated;
revoke execute on function public.dzieciecylublin__sync_listing_watch()
  from public, anon, authenticated;
revoke execute on function public.dzieciecylublin__reject_blocked_message()
  from public, anon, authenticated;
revoke execute on function public.dzieciecylublin__expire_reservations()
  from public, anon;
```

Dla `dzieciecylublin__expire_reservations()` pozostaw `execute` dla `authenticated`. Nie zmieniaj ciał funkcji.

### 4. Indeksy kluczy obcych

Dodaj indeksy `if not exists`:

- `dzieciecylublin__blocked_users_blocked_id_idx` na `blocked_users(blocked_id)`,
- `dzieciecylublin__conversations_listing_id_idx` na `conversations(listing_id)`,
- `dzieciecylublin__listing_reservations_reserver_id_idx` na `listing_reservations(reserver_id)`,
- `dzieciecylublin__listing_views_listing_id_idx` na `listing_views(listing_id)`,
- `dzieciecylublin__listing_watches_listing_id_idx` na `listing_watches(listing_id)`,
- `dzieciecylublin__messages_sender_id_idx` na `messages(sender_id)`,
- `dzieciecylublin__reports_reporter_id_idx` na `reports(reporter_id)`.

### 5. Weryfikacja polityk

Sprawdź, że:

- nie istnieje polityka `for all` na rozmowach ani wiadomościach,
- `authenticated` nie ma `update` na całej tabeli wiadomości,
- `authenticated` ma `insert` na wiadomościach, ale polityka wymaga zgodności `sender_id`,
- `authenticated` nie może zaktualizować `buyer_id`/`seller_id` rozmowy,
- `anon` nie ma `execute` na funkcjach technicznych.

## Komendy weryfikacyjne

Zapisz plik migracji, a następnie zastosuj go przez Supabase MCP jako migration o nazwie `dzieciecylublin_hardening`.

Sprawdź:

```sql
select schemaname, tablename, policyname, cmd, roles, qual, with_check
from pg_policies
where schemaname = 'public'
  and tablename in (
    'dzieciecylublin__conversations',
    'dzieciecylublin__messages'
  )
order by tablename, cmd;
```

```sql
select has_function_privilege(
  'authenticated',
  'public.dzieciecylublin__reject_blocked_message()',
  'execute'
) as authenticated_can_reject;
```

Oczekiwane `false` dla funkcji technicznych i `true` dla `expire_reservations` z rolą `authenticated`.

Uruchom:

- `supabase_mcp_list_migrations`,
- `supabase_mcp_get_advisors` dla `security`,
- `supabase_mcp_get_advisors` dla `performance`.

Nie kontynuuj, jeśli MCP zgłasza błąd migracji albo advisor pokazuje realny problem wprowadzony przez ten krok.

`flutter analyze` nie wymaga zmian w Dart, ale uruchom je, jeśli zmodyfikowałeś jakikolwiek plik Dart (w tym kroku nie powinno to być potrzebne).

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 01 na `DONE`,
- w tabeli "Postep" dopisz datę i notatkę: `RLS, granty, indeksy i advisors zweryfikowane`.

## Commit message

```text
fix(supabase): harden chat RLS and add missing FK indexes
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/02_build-remove-distance.md`.
