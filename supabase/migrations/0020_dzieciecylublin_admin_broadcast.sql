-- Creator-only broadcast messages. Admins are managed directly in the
-- database, so there is intentionally no INSERT policy on this table.
create table if not exists public.dzieciecylublin__admins (
  user_id uuid primary key references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.dzieciecylublin__admins enable row level security;

drop policy if exists "dzieciecylublin admins read own" on public.dzieciecylublin__admins;
create policy "dzieciecylublin admins read own"
  on public.dzieciecylublin__admins for select
  using (auth.uid() = user_id);

grant select on public.dzieciecylublin__admins to authenticated;

insert into public.dzieciecylublin__admins (user_id)
select id from auth.users where email = 'basia101006@wp.pl'
on conflict (user_id) do nothing;

alter table public.dzieciecylublin__notifications
  drop constraint if exists dzieciecylublin__notifications_type_check;

alter table public.dzieciecylublin__notifications
  add constraint dzieciecylublin__notifications_type_check
  check (type in ('message', 'listing_match', 'listing_watched', 'reservation', 'broadcast'));

-- Targets every other user, narrowed by profile district and/or saved-search
-- category. The message text travels in search_query so the UI can localize
-- the title and render the body verbatim.
create or replace function public.dzieciecylublin__broadcast_message(
  p_message text,
  p_district text default null,
  p_category text default null
)
returns integer
language plpgsql
security definer
set search_path = public
as $$
declare
  v_admin uuid := auth.uid();
  v_count integer;
begin
  if v_admin is null
     or not exists (
       select 1 from public.dzieciecylublin__admins where user_id = v_admin
     ) then
    raise exception 'not authorized' using errcode = '42501';
  end if;

  if p_message is null or length(trim(p_message)) = 0 then
    raise exception 'message required' using errcode = '22023';
  end if;

  with targets as (
    select u.id
    from auth.users u
    where u.id <> v_admin
      and (
        p_district is null
        or exists (
          select 1 from public.dzieciecylublin__user_profiles p
          where p.user_id = u.id and p.district = p_district
        )
      )
      and (
        p_category is null
        or exists (
          select 1 from public.dzieciecylublin__saved_searches s
          where s.user_id = u.id
            and s.filters -> 'categories' ? p_category
        )
      )
  ),
  inserted as (
    insert into public.dzieciecylublin__notifications (
      id,
      user_id,
      type,
      peer_name,
      search_query
    )
    select
      'broadcast-' || gen_random_uuid()::text,
      t.id,
      'broadcast',
      'Dziecięcy Lublin',
      trim(p_message)
    from targets t
    returning 1
  )
  select count(*) into v_count from inserted;

  return v_count;
end;
$$;

revoke all on function public.dzieciecylublin__broadcast_message(text, text, text) from public;
grant execute on function public.dzieciecylublin__broadcast_message(text, text, text) to authenticated;
