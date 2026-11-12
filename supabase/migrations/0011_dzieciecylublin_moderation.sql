-- Moderation keeps the marketplace usable without a full admin panel: any
-- signed-in user can report a listing/user/message and can block a peer so
-- their messages no longer reach the blocker.
create table if not exists public.dzieciecylublin__reports (
  id uuid primary key default gen_random_uuid(),
  reporter_id uuid not null references auth.users (id) on delete cascade,
  target_type text not null check (target_type in ('listing', 'user', 'message')),
  target_id text not null,
  reason text not null,
  details text not null default '',
  status text not null default 'open' check (status in ('open', 'reviewed', 'dismissed')),
  created_at timestamptz not null default now()
);

create index if not exists dzieciecylublin__reports_status_created_idx
  on public.dzieciecylublin__reports (status, created_at desc);

create table if not exists public.dzieciecylublin__blocked_users (
  blocker_id uuid not null references auth.users (id) on delete cascade,
  blocked_id uuid not null references auth.users (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (blocker_id, blocked_id),
  check (blocker_id <> blocked_id)
);

alter table public.dzieciecylublin__reports enable row level security;
alter table public.dzieciecylublin__blocked_users enable row level security;
alter table public.dzieciecylublin__blocked_users replica identity full;

drop policy if exists "dzieciecylublin reports insert own" on public.dzieciecylublin__reports;
create policy "dzieciecylublin reports insert own"
  on public.dzieciecylublin__reports for insert
  to authenticated
  with check (reporter_id = (select auth.uid()));

drop policy if exists "dzieciecylublin reports read own" on public.dzieciecylublin__reports;
create policy "dzieciecylublin reports read own"
  on public.dzieciecylublin__reports for select
  to authenticated
  using (reporter_id = (select auth.uid()));

drop policy if exists "dzieciecylublin blocks read own" on public.dzieciecylublin__blocked_users;
create policy "dzieciecylublin blocks read own"
  on public.dzieciecylublin__blocked_users for select
  to authenticated
  using (blocker_id = (select auth.uid()));

drop policy if exists "dzieciecylublin blocks insert own" on public.dzieciecylublin__blocked_users;
create policy "dzieciecylublin blocks insert own"
  on public.dzieciecylublin__blocked_users for insert
  to authenticated
  with check (blocker_id = (select auth.uid()));

drop policy if exists "dzieciecylublin blocks delete own" on public.dzieciecylublin__blocked_users;
create policy "dzieciecylublin blocks delete own"
  on public.dzieciecylublin__blocked_users for delete
  to authenticated
  using (blocker_id = (select auth.uid()));

grant select, insert on table public.dzieciecylublin__reports to authenticated;
grant select, insert, delete
on table public.dzieciecylublin__blocked_users
to authenticated;

-- Blocking must be enforced server-side, otherwise a blocked peer could keep
-- writing into the conversation by calling the API directly.
create or replace function public.dzieciecylublin__reject_blocked_message()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  recipient_id uuid;
begin
  select case
    when buyer_id = new.sender_id then seller_id
    else buyer_id
  end
  into recipient_id
  from public.dzieciecylublin__conversations
  where id = new.conversation_id;

  if exists (
    select 1
    from public.dzieciecylublin__blocked_users
    where blocker_id = recipient_id
      and blocked_id = new.sender_id
  ) then
    raise exception 'message_blocked_by_recipient';
  end if;

  return new;
end;
$$;

drop trigger if exists dzieciecylublin__messages_reject_blocked
  on public.dzieciecylublin__messages;
create trigger dzieciecylublin__messages_reject_blocked
  before insert on public.dzieciecylublin__messages
  for each row execute function public.dzieciecylublin__reject_blocked_message();

do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'dzieciecylublin__blocked_users'
  ) then
    alter publication supabase_realtime
      add table public.dzieciecylublin__blocked_users;
  end if;
end $$;
