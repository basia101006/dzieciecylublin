-- App-specific tables for Dziecięcy Lublin. Every object uses the
-- `dzieciecylublin__` prefix so it can share the Supabase project with the
-- other apps. Rows are owned by `auth.users.id` (guest accounts included).

create table if not exists public.dzieciecylublin__listings (
  id uuid primary key default gen_random_uuid(),
  seller_id uuid not null references auth.users (id) on delete cascade,
  title text not null default '',
  price_pln integer not null default 0,
  district text not null default '',
  status text not null default 'active'
    check (status in ('active', 'reserved', 'finished')),
  reserved_for_name text,
  created_at timestamptz not null default now(),
  gender text not null default '',
  color text not null default '',
  size text not null default '',
  category text not null default '',
  is_new boolean not null default true,
  is_wanted boolean not null default false,
  distance_km double precision not null default 0,
  description text not null default '',
  phone text not null default '',
  brand text not null default '',
  condition text not null default '',
  photo_count integer not null default 0,
  photo_urls text[] not null default '{}',
  views integer not null default 0,
  watched_count integer not null default 0
);

create index if not exists dzieciecylublin__listings_status_created_idx
  on public.dzieciecylublin__listings (status, created_at desc);
create index if not exists dzieciecylublin__listings_seller_idx
  on public.dzieciecylublin__listings (seller_id, created_at desc);

create table if not exists public.dzieciecylublin__user_profiles (
  user_id uuid primary key references auth.users (id) on delete cascade,
  last_name text not null default '',
  district text not null default '',
  phone text not null default '',
  children_info text not null default '',
  avatar_emoji text not null default '',
  gender text not null default '',
  updated_at timestamptz not null default now()
);

create table if not exists public.dzieciecylublin__saved_searches (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  query text not null default '',
  filters jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists dzieciecylublin__saved_searches_user_idx
  on public.dzieciecylublin__saved_searches (user_id, created_at desc);

create table if not exists public.dzieciecylublin__notifications (
  id text primary key,
  user_id uuid not null references auth.users (id) on delete cascade,
  type text not null default 'listing_match'
    check (type in ('message', 'listing_match', 'listing_watched', 'reservation')),
  peer_name text not null default '',
  listing_title text not null default '',
  search_query text not null default '',
  search_category text not null default '',
  listing_id text,
  conversation_id text,
  created_at timestamptz not null default now(),
  is_read boolean not null default false
);

create index if not exists dzieciecylublin__notifications_user_idx
  on public.dzieciecylublin__notifications (user_id, created_at desc);

create table if not exists public.dzieciecylublin__notification_preferences (
  user_id uuid primary key references auth.users (id) on delete cascade,
  messages_channel text not null default 'inApp',
  listings_channel text not null default 'inApp',
  watched_channel text not null default 'inApp',
  reservations_channel text not null default 'inApp'
);

create table if not exists public.dzieciecylublin__conversations (
  id uuid primary key default gen_random_uuid(),
  buyer_id uuid not null references auth.users (id) on delete cascade,
  seller_id uuid not null references auth.users (id) on delete cascade,
  listing_id uuid references public.dzieciecylublin__listings (id)
    on delete set null,
  peer_name text not null default '',
  listing_title text not null default '',
  last_message text not null default '',
  last_message_at timestamptz not null default now(),
  unread_count integer not null default 0,
  is_archived boolean not null default false,
  created_at timestamptz not null default now()
);

create index if not exists dzieciecylublin__conversations_buyer_idx
  on public.dzieciecylublin__conversations (buyer_id, last_message_at desc);
create index if not exists dzieciecylublin__conversations_seller_idx
  on public.dzieciecylublin__conversations (seller_id, last_message_at desc);

create table if not exists public.dzieciecylublin__messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null
    references public.dzieciecylublin__conversations (id) on delete cascade,
  sender_id uuid not null references auth.users (id) on delete cascade,
  body text not null,
  created_at timestamptz not null default now()
);

create index if not exists dzieciecylublin__messages_conversation_idx
  on public.dzieciecylublin__messages (conversation_id, created_at);

create table if not exists public.dzieciecylublin__listing_views (
  user_id uuid not null references auth.users (id) on delete cascade,
  listing_id uuid not null
    references public.dzieciecylublin__listings (id) on delete cascade,
  viewed_at timestamptz not null default now(),
  primary key (user_id, listing_id)
);

alter table public.dzieciecylublin__listings enable row level security;
alter table public.dzieciecylublin__user_profiles enable row level security;
alter table public.dzieciecylublin__saved_searches enable row level security;
alter table public.dzieciecylublin__notifications enable row level security;
alter table public.dzieciecylublin__notification_preferences enable row level security;
alter table public.dzieciecylublin__conversations enable row level security;
alter table public.dzieciecylublin__messages enable row level security;
alter table public.dzieciecylublin__listing_views enable row level security;

-- Listings are a public marketplace: every authenticated user can browse all
-- active listings, but only the seller can write their own rows.
drop policy if exists "dzieciecylublin listings read" on public.dzieciecylublin__listings;
create policy "dzieciecylublin listings read"
  on public.dzieciecylublin__listings for select
  to authenticated
  using (true);

drop policy if exists "dzieciecylublin listings insert own" on public.dzieciecylublin__listings;
create policy "dzieciecylublin listings insert own"
  on public.dzieciecylublin__listings for insert
  to authenticated
  with check (seller_id = (select auth.uid()));

drop policy if exists "dzieciecylublin listings update own" on public.dzieciecylublin__listings;
create policy "dzieciecylublin listings update own"
  on public.dzieciecylublin__listings for update
  to authenticated
  using (seller_id = (select auth.uid()))
  with check (seller_id = (select auth.uid()));

drop policy if exists "dzieciecylublin listings delete own" on public.dzieciecylublin__listings;
create policy "dzieciecylublin listings delete own"
  on public.dzieciecylublin__listings for delete
  to authenticated
  using (seller_id = (select auth.uid()));

drop policy if exists "dzieciecylublin user profiles own" on public.dzieciecylublin__user_profiles;
create policy "dzieciecylublin user profiles own"
  on public.dzieciecylublin__user_profiles for all
  to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "dzieciecylublin saved searches own" on public.dzieciecylublin__saved_searches;
create policy "dzieciecylublin saved searches own"
  on public.dzieciecylublin__saved_searches for all
  to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "dzieciecylublin notifications own" on public.dzieciecylublin__notifications;
create policy "dzieciecylublin notifications own"
  on public.dzieciecylublin__notifications for all
  to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "dzieciecylublin notification preferences own" on public.dzieciecylublin__notification_preferences;
create policy "dzieciecylublin notification preferences own"
  on public.dzieciecylublin__notification_preferences for all
  to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "dzieciecylublin listing views own" on public.dzieciecylublin__listing_views;
create policy "dzieciecylublin listing views own"
  on public.dzieciecylublin__listing_views for all
  to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "dzieciecylublin conversations participants" on public.dzieciecylublin__conversations;
create policy "dzieciecylublin conversations participants"
  on public.dzieciecylublin__conversations for all
  to authenticated
  using (
    buyer_id = (select auth.uid()) or seller_id = (select auth.uid())
  )
  with check (
    buyer_id = (select auth.uid()) or seller_id = (select auth.uid())
  );

drop policy if exists "dzieciecylublin messages participants" on public.dzieciecylublin__messages;
create policy "dzieciecylublin messages participants"
  on public.dzieciecylublin__messages for all
  to authenticated
  using (
    exists (
      select 1
      from public.dzieciecylublin__conversations conversation
      where conversation.id = dzieciecylublin__messages.conversation_id
        and (
          conversation.buyer_id = (select auth.uid())
          or conversation.seller_id = (select auth.uid())
        )
    )
  )
  with check (
    sender_id = (select auth.uid())
    and exists (
      select 1
      from public.dzieciecylublin__conversations conversation
      where conversation.id = dzieciecylublin__messages.conversation_id
        and (
          conversation.buyer_id = (select auth.uid())
          or conversation.seller_id = (select auth.uid())
        )
    )
  );

grant select, insert, update, delete
on table public.dzieciecylublin__listings
to authenticated;

grant select, insert, update, delete
on table public.dzieciecylublin__user_profiles
to authenticated;

grant select, insert, update, delete
on table public.dzieciecylublin__saved_searches
to authenticated;

grant select, insert, update, delete
on table public.dzieciecylublin__notifications
to authenticated;

grant select, insert, update, delete
on table public.dzieciecylublin__notification_preferences
to authenticated;

grant select, insert, update, delete
on table public.dzieciecylublin__conversations
to authenticated;

grant select, insert, update, delete
on table public.dzieciecylublin__messages
to authenticated;

grant select, insert, update, delete
on table public.dzieciecylublin__listing_views
to authenticated;

alter table public.dzieciecylublin__listings replica identity full;
alter table public.dzieciecylublin__user_profiles replica identity full;
alter table public.dzieciecylublin__saved_searches replica identity full;
alter table public.dzieciecylublin__notifications replica identity full;
alter table public.dzieciecylublin__notification_preferences replica identity full;
alter table public.dzieciecylublin__conversations replica identity full;
alter table public.dzieciecylublin__messages replica identity full;
alter table public.dzieciecylublin__listing_views replica identity full;

do $$
declare
  table_name text;
begin
  foreach table_name in array array[
    'dzieciecylublin__listings',
    'dzieciecylublin__user_profiles',
    'dzieciecylublin__saved_searches',
    'dzieciecylublin__notifications',
    'dzieciecylublin__notification_preferences',
    'dzieciecylublin__conversations',
    'dzieciecylublin__messages',
    'dzieciecylublin__listing_views'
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
end $$;

-- Public bucket: photos are served from public URLs, but only the owner can
-- write inside their own `{userId}/...` folder.
insert into storage.buckets (id, name, public)
values ('dzieciecylublin__listing-photos', 'dzieciecylublin__listing-photos', true)
on conflict (id) do nothing;

drop policy if exists "dzieciecylublin listing photos read" on storage.objects;
create policy "dzieciecylublin listing photos read"
  on storage.objects for select
  to public
  using (bucket_id = 'dzieciecylublin__listing-photos');

drop policy if exists "dzieciecylublin listing photos insert own" on storage.objects;
create policy "dzieciecylublin listing photos insert own"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'dzieciecylublin__listing-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

drop policy if exists "dzieciecylublin listing photos update own" on storage.objects;
create policy "dzieciecylublin listing photos update own"
  on storage.objects for update
  to authenticated
  using (
    bucket_id = 'dzieciecylublin__listing-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  )
  with check (
    bucket_id = 'dzieciecylublin__listing-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

drop policy if exists "dzieciecylublin listing photos delete own" on storage.objects;
create policy "dzieciecylublin listing photos delete own"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'dzieciecylublin__listing-photos'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );
