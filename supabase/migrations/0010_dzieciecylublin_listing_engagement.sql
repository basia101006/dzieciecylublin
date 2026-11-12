-- Reservations and watchlist are user data, so they must survive restarts and
-- be visible to both sides. A single active reservation per listing is enough
-- for pickup-only marketplace: the first person to reserve holds the item for
-- eight hours and the seller sees who is coming.
create table if not exists public.dzieciecylublin__listing_reservations (
  listing_id uuid primary key
    references public.dzieciecylublin__listings (id) on delete cascade,
  reserver_id uuid not null references auth.users (id) on delete cascade,
  reserved_until timestamptz not null,
  created_at timestamptz not null default now()
);

create table if not exists public.dzieciecylublin__listing_watches (
  user_id uuid not null references auth.users (id) on delete cascade,
  listing_id uuid not null
    references public.dzieciecylublin__listings (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, listing_id)
);

alter table public.dzieciecylublin__listing_reservations replica identity full;
alter table public.dzieciecylublin__listing_watches replica identity full;

-- The listing row is the source of truth for cards and "my listings", so the
-- reservation trigger mirrors its state there. Finished listings are never
-- resurrected by an expiring reservation.
create or replace function public.dzieciecylublin__sync_listing_reservation()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  reserver_name text;
begin
  if tg_op = 'INSERT' then
    select coalesce(nullif(trim(first_name), ''), '')
      into reserver_name
      from public.shared_users
      where id = new.reserver_id;

    update public.dzieciecylublin__listings
      set status = 'reserved',
          reserved_for_name = reserver_name
      where id = new.listing_id
        and status <> 'finished';
    return new;
  end if;

  if tg_op = 'DELETE' then
    update public.dzieciecylublin__listings
      set status = 'active',
          reserved_for_name = null
      where id = old.listing_id
        and status = 'reserved';
    return old;
  end if;

  return null;
end;
$$;

drop trigger if exists dzieciecylublin__listing_reservations_sync
  on public.dzieciecylublin__listing_reservations;
create trigger dzieciecylublin__listing_reservations_sync
  after insert or delete on public.dzieciecylublin__listing_reservations
  for each row execute function public.dzieciecylublin__sync_listing_reservation();

-- Reservations expire lazily: the client calls this before reading the feed,
-- so an expired hold cannot keep an item blocked forever without a scheduler.
create or replace function public.dzieciecylublin__expire_reservations()
returns void
language sql
security definer
set search_path = public
as $$
  delete from public.dzieciecylublin__listing_reservations
  where reserved_until <= now();
$$;

create or replace function public.dzieciecylublin__sync_listing_watch()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  if tg_op = 'INSERT' then
    update public.dzieciecylublin__listings
      set watched_count = watched_count + 1
      where id = new.listing_id;
    return new;
  end if;

  if tg_op = 'DELETE' then
    update public.dzieciecylublin__listings
      set watched_count = greatest(watched_count - 1, 0)
      where id = old.listing_id;
    return old;
  end if;

  return null;
end;
$$;

drop trigger if exists dzieciecylublin__listing_watches_sync
  on public.dzieciecylublin__listing_watches;
create trigger dzieciecylublin__listing_watches_sync
  after insert or delete on public.dzieciecylublin__listing_watches
  for each row execute function public.dzieciecylublin__sync_listing_watch();

alter table public.dzieciecylublin__listing_reservations enable row level security;
alter table public.dzieciecylublin__listing_watches enable row level security;

drop policy if exists "dzieciecylublin reservations read own" on public.dzieciecylublin__listing_reservations;
create policy "dzieciecylublin reservations read own"
  on public.dzieciecylublin__listing_reservations for select
  to authenticated
  using (
    reserver_id = (select auth.uid())
    or exists (
      select 1 from public.dzieciecylublin__listings
      where id = listing_id and seller_id = (select auth.uid())
    )
  );

drop policy if exists "dzieciecylublin reservations insert own" on public.dzieciecylublin__listing_reservations;
create policy "dzieciecylublin reservations insert own"
  on public.dzieciecylublin__listing_reservations for insert
  to authenticated
  with check (reserver_id = (select auth.uid()));

drop policy if exists "dzieciecylublin reservations delete own" on public.dzieciecylublin__listing_reservations;
create policy "dzieciecylublin reservations delete own"
  on public.dzieciecylublin__listing_reservations for delete
  to authenticated
  using (
    reserver_id = (select auth.uid())
    or exists (
      select 1 from public.dzieciecylublin__listings
      where id = listing_id and seller_id = (select auth.uid())
    )
  );

drop policy if exists "dzieciecylublin watches read own" on public.dzieciecylublin__listing_watches;
create policy "dzieciecylublin watches read own"
  on public.dzieciecylublin__listing_watches for select
  to authenticated
  using (user_id = (select auth.uid()));

drop policy if exists "dzieciecylublin watches insert own" on public.dzieciecylublin__listing_watches;
create policy "dzieciecylublin watches insert own"
  on public.dzieciecylublin__listing_watches for insert
  to authenticated
  with check (user_id = (select auth.uid()));

drop policy if exists "dzieciecylublin watches delete own" on public.dzieciecylublin__listing_watches;
create policy "dzieciecylublin watches delete own"
  on public.dzieciecylublin__listing_watches for delete
  to authenticated
  using (user_id = (select auth.uid()));

grant select, insert, delete
on table public.dzieciecylublin__listing_reservations
to authenticated;

grant select, insert, delete
on table public.dzieciecylublin__listing_watches
to authenticated;

grant execute on function public.dzieciecylublin__expire_reservations()
to authenticated;

do $$
declare
  table_name text;
begin
  foreach table_name in array array[
    'dzieciecylublin__listing_reservations',
    'dzieciecylublin__listing_watches'
  ]
  loop
    if not exists (
      select 1
      from pg_publication_tables
      where pubname = 'supabase_realtime'
        and schemaname = 'public'
        and tablename = table_name
    ) then
      execute format(
        'alter publication supabase_realtime add table public.%I',
        table_name
      );
    end if;
  end loop;
end;
$$;
