-- Buyers request a hold instead of blocking the listing immediately. The
-- seller accepts or rejects the request; only an accepted request reserves the
-- listing for eight hours. Pending requests keep the listing active so more
-- than one buyer can ask, while an accepted request is unique per listing.
--
-- Writes go through SECURITY DEFINER RPCs because the client must not be able
-- to set the copied listing data, the seller or the status directly.

alter table public.dzieciecylublin__listing_reservations
  add column if not exists id uuid default gen_random_uuid(),
  add column if not exists seller_id uuid references auth.users (id) on delete cascade,
  add column if not exists reserver_name text not null default '',
  add column if not exists listing_title text not null default '',
  add column if not exists price_pln integer not null default 0,
  add column if not exists district text not null default '',
  add column if not exists category text not null default '',
  add column if not exists photo_url text not null default '',
  add column if not exists status text not null default 'accepted',
  add column if not exists decided_at timestamptz;

update public.dzieciecylublin__listing_reservations
  set id = gen_random_uuid()
  where id is null;

-- Existing rows were created as immediate holds, so they stay accepted. New
-- rows default to pending and the RPC sets the status explicitly.
alter table public.dzieciecylublin__listing_reservations
  alter column id set default gen_random_uuid(),
  alter column id set not null,
  alter column status set default 'pending',
  alter column reserved_until drop not null;

-- Listing data is copied at request time so the seller screen keeps working
-- after the listing is edited or removed from the public feed.
update public.dzieciecylublin__listing_reservations r
  set seller_id = l.seller_id,
      reserver_name = coalesce(
        (select nullif(trim(u.first_name), '') from public.shared_users u
          where u.id = r.reserver_id),
        ''
      ),
      listing_title = coalesce(l.title, ''),
      price_pln = coalesce(l.price_pln, 0),
      district = coalesce(l.district, ''),
      category = coalesce(l.category, ''),
      photo_url = coalesce(l.photo_urls[1], '')
  from public.dzieciecylublin__listings l
  where l.id = r.listing_id;

alter table public.dzieciecylublin__listing_reservations
  alter column seller_id set not null;

alter table public.dzieciecylublin__listing_reservations
  drop constraint if exists dzieciecylublin__listing_reservations_pkey,
  drop constraint if exists dzieciecylublin__listing_reservations_status_check;

alter table public.dzieciecylublin__listing_reservations
  add constraint dzieciecylublin__listing_reservations_pkey primary key (id),
  add constraint dzieciecylublin__listing_reservations_status_check
    check (status in ('pending', 'accepted', 'rejected'));

create index if not exists dzieciecylublin__listing_reservations_listing_idx
  on public.dzieciecylublin__listing_reservations (listing_id);
create index if not exists dzieciecylublin__listing_reservations_seller_idx
  on public.dzieciecylublin__listing_reservations (seller_id, created_at desc);

-- What a buyer may hold at once: one request per listing and one accepted
-- reservation per listing. Rejected rows do not block a later request.
create unique index if not exists dzieciecylublin__listing_reservations_pending_unique
  on public.dzieciecylublin__listing_reservations (listing_id, reserver_id)
  where status = 'pending';
create unique index if not exists dzieciecylublin__listing_reservations_accepted_unique
  on public.dzieciecylublin__listing_reservations (listing_id)
  where status = 'accepted';

alter table public.dzieciecylublin__notifications
  drop constraint if exists dzieciecylublin__notifications_type_check;

alter table public.dzieciecylublin__notifications
  add constraint dzieciecylublin__notifications_type_check
  check (type in (
    'message',
    'listing_match',
    'listing_watched',
    'reservation',
    'reservation_accepted',
    'reservation_rejected',
    'broadcast'
  ));

-- The listing row stays the source of truth for cards and "my listings".
-- Pending requests do not touch it; an accepted request reserves it, and a
-- cancellation or expiry frees it again.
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
    if new.status <> 'accepted' then
      return new;
    end if;

    reserver_name := coalesce(
      nullif(trim(new.reserver_name), ''),
      (select coalesce(nullif(trim(first_name), ''), '')
        from public.shared_users where id = new.reserver_id),
      ''
    );

    update public.dzieciecylublin__listings
      set status = 'reserved',
          reserved_for_name = reserver_name
      where id = new.listing_id
        and status <> 'finished';
    return new;
  end if;

  if tg_op = 'UPDATE' then
    if new.status = 'accepted' and old.status is distinct from 'accepted' then
      reserver_name := coalesce(
        nullif(trim(new.reserver_name), ''),
        (select coalesce(nullif(trim(first_name), ''), '')
          from public.shared_users where id = new.reserver_id),
        ''
      );

      update public.dzieciecylublin__listings
        set status = 'reserved',
            reserved_for_name = reserver_name
        where id = new.listing_id
          and status <> 'finished';
    end if;
    return new;
  end if;

  if tg_op = 'DELETE' then
    if old.status = 'accepted' then
      update public.dzieciecylublin__listings
        set status = 'active',
            reserved_for_name = null
        where id = old.listing_id
          and status = 'reserved';
    end if;
    return old;
  end if;

  return null;
end;
$$;

drop trigger if exists dzieciecylublin__listing_reservations_sync
  on public.dzieciecylublin__listing_reservations;
create trigger dzieciecylublin__listing_reservations_sync
  after insert or update or delete on public.dzieciecylublin__listing_reservations
  for each row execute function public.dzieciecylublin__sync_listing_reservation();

create or replace function public.dzieciecylublin__notify_listing_reservation()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  seller_id uuid;
  listing_title text;
  listing_id uuid;
  reserver_id uuid;
  peer_name text;
  channel text;
  notification_type text;
begin
  if tg_op = 'INSERT' then
    if new.status <> 'pending' then
      return new;
    end if;

    seller_id := new.seller_id;
    listing_title := new.listing_title;
    listing_id := new.listing_id;
    reserver_id := new.reserver_id;
    peer_name := new.reserver_name;
    notification_type := 'reservation';
  else
    if old.status = new.status or new.status = 'pending' then
      return new;
    end if;

    seller_id := new.seller_id;
    listing_title := new.listing_title;
    listing_id := new.listing_id;
    reserver_id := new.reserver_id;
    notification_type := 'reservation_' || new.status;

    select coalesce(nullif(trim(u.first_name), ''), '')
      into peer_name
      from public.shared_users u
      where u.id = new.seller_id;
  end if;

  if seller_id is null or seller_id = reserver_id then
    return new;
  end if;

  if notification_type = 'reservation' then
    select p.reservations_channel
      into channel
      from public.dzieciecylublin__notification_preferences p
      where p.user_id = seller_id;

    if channel in ('off', 'email') then
      return new;
    end if;
  else
    select p.reservations_channel
      into channel
      from public.dzieciecylublin__notification_preferences p
      where p.user_id = reserver_id;

    if channel in ('off', 'email') then
      return new;
    end if;
  end if;

  insert into public.dzieciecylublin__notifications (
    id,
    user_id,
    type,
    peer_name,
    listing_title,
    listing_id
  ) values (
    'reservation-' || new.id::text || '-' || new.status,
    case when notification_type = 'reservation' then seller_id else reserver_id end,
    notification_type,
    coalesce(peer_name, ''),
    coalesce(listing_title, ''),
    listing_id::text
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

revoke execute on function public.dzieciecylublin__notify_listing_reservation()
  from public, anon, authenticated;

drop trigger if exists dzieciecylublin__listing_reservations_notify
  on public.dzieciecylublin__listing_reservations;
create trigger dzieciecylublin__listing_reservations_notify
  after insert or update on public.dzieciecylublin__listing_reservations
  for each row execute function public.dzieciecylublin__notify_listing_reservation();

-- Pending requests are discarded after a week so the seller list does not
-- accumulate forgotten requests. Accepted holds still expire after 8 hours.
create or replace function public.dzieciecylublin__expire_reservations()
returns void
language sql
security definer
set search_path = public
as $$
  delete from public.dzieciecylublin__listing_reservations
  where (status = 'accepted' and reserved_until <= now())
     or (status = 'pending' and created_at < now() - interval '7 days');
$$;

create or replace function public.dzieciecylublin__request_reservation(
  p_listing_id uuid
)
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  v_reserver uuid := auth.uid();
  v_listing public.dzieciecylublin__listings%rowtype;
  v_reserver_name text;
  v_id uuid;
begin
  if v_reserver is null then
    raise exception 'reservation_not_authenticated';
  end if;

  select *
    into v_listing
    from public.dzieciecylublin__listings
    where id = p_listing_id;

  if not found then
    raise exception 'listing_not_found';
  end if;

  if v_listing.is_wanted then
    raise exception 'reservation_not_allowed';
  end if;

  if v_listing.seller_id = v_reserver then
    raise exception 'reservation_own_listing';
  end if;

  if v_listing.status <> 'active' then
    raise exception 'listing_unavailable';
  end if;

  select coalesce(nullif(trim(u.first_name), ''), '')
    into v_reserver_name
    from public.shared_users u
    where u.id = v_reserver;

  begin
    insert into public.dzieciecylublin__listing_reservations (
      listing_id,
      seller_id,
      reserver_id,
      reserver_name,
      listing_title,
      price_pln,
      district,
      category,
      photo_url,
      status
    ) values (
      v_listing.id,
      v_listing.seller_id,
      v_reserver,
      coalesce(v_reserver_name, ''),
      coalesce(v_listing.title, ''),
      coalesce(v_listing.price_pln, 0),
      coalesce(v_listing.district, ''),
      coalesce(v_listing.category, ''),
      coalesce(v_listing.photo_urls[1], ''),
      'pending'
    )
    returning id into v_id;
  exception when unique_violation then
    raise exception 'reservation_exists';
  end;

  return v_id;
end;
$$;

create or replace function public.dzieciecylublin__respond_reservation(
  p_reservation_id uuid,
  p_status text
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_seller uuid := auth.uid();
  v_reservation public.dzieciecylublin__listing_reservations%rowtype;
  v_listing_status text;
begin
  if v_seller is null then
    raise exception 'reservation_not_authenticated';
  end if;

  if p_status not in ('accepted', 'rejected') then
    raise exception 'reservation_invalid_status';
  end if;

  select *
    into v_reservation
    from public.dzieciecylublin__listing_reservations
    where id = p_reservation_id
    for update;

  if not found then
    raise exception 'reservation_not_found';
  end if;

  if v_reservation.seller_id <> v_seller then
    raise exception 'reservation_not_allowed';
  end if;

  if v_reservation.status <> 'pending' then
    raise exception 'reservation_not_pending';
  end if;

  if p_status = 'accepted' then
    select l.status
      into v_listing_status
      from public.dzieciecylublin__listings l
      where l.id = v_reservation.listing_id
      for update;

    if v_listing_status is distinct from 'active' then
      raise exception 'listing_unavailable';
    end if;
  end if;

  update public.dzieciecylublin__listing_reservations
    set status = p_status,
        decided_at = now(),
        reserved_until = case
          when p_status = 'accepted' then now() + interval '8 hours'
          else null
        end
    where id = p_reservation_id;

  if p_status = 'accepted' then
    update public.dzieciecylublin__listing_reservations
      set status = 'rejected',
          decided_at = now(),
          reserved_until = null
      where listing_id = v_reservation.listing_id
        and status = 'pending'
        and id <> p_reservation_id;
  end if;
end;
$$;

grant execute on function public.dzieciecylublin__request_reservation(uuid)
  to authenticated;
grant execute on function public.dzieciecylublin__respond_reservation(uuid, text)
  to authenticated;

-- Reservation writes now go through the RPCs; the client only reads its own
-- rows and may cancel its own request.
drop policy if exists "dzieciecylublin reservations insert own"
  on public.dzieciecylublin__listing_reservations;
revoke insert on table public.dzieciecylublin__listing_reservations
  from authenticated;
grant select, delete on table public.dzieciecylublin__listing_reservations
  to authenticated;

drop policy if exists "dzieciecylublin reservations read own" on public.dzieciecylublin__listing_reservations;
create policy "dzieciecylublin reservations read own"
  on public.dzieciecylublin__listing_reservations for select
  to authenticated
  using (
    reserver_id = (select auth.uid())
    or seller_id = (select auth.uid())
    or exists (
      select 1 from public.dzieciecylublin__listings
      where id = listing_id and seller_id = (select auth.uid())
    )
  );
