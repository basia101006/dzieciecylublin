-- The reserver's name is what the sync trigger writes to the listing; reading
-- it back on insert could still show the previous reserver (upsert reuse), so
-- resolve it from shared_users only.

create or replace function public.dzieciecylublin__notify_listing_reservation()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  seller_id uuid;
  listing_title text;
  reserver_name text;
  channel text;
begin
  select l.seller_id, l.title
    into seller_id, listing_title
    from public.dzieciecylublin__listings l
    where l.id = new.listing_id;

  if seller_id is null or seller_id = new.reserver_id then
    return new;
  end if;

  select p.reservations_channel
    into channel
    from public.dzieciecylublin__notification_preferences p
    where p.user_id = seller_id;

  if channel in ('off', 'email') then
    return new;
  end if;

  select coalesce(nullif(trim(u.first_name), ''), '')
    into reserver_name
    from public.shared_users u
    where u.id = new.reserver_id;

  reserver_name := coalesce(reserver_name, '');

  insert into public.dzieciecylublin__notifications (
    id,
    user_id,
    type,
    peer_name,
    listing_title,
    listing_id
  ) values (
    'reservation-' || new.listing_id::text || '-' ||
      coalesce(nullif(reserver_name, ''), 'unknown'),
    seller_id,
    'reservation',
    reserver_name,
    coalesce(listing_title, ''),
    new.listing_id::text
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

revoke execute on function public.dzieciecylublin__notify_listing_reservation()
  from public, anon, authenticated;
