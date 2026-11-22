-- Notifications used to be derived on the client from realtime streams, so an
-- offline seller never learned about a reservation, a new watcher, or a "buy
-- now" message. Persist those entries from the database instead: the acting
-- user only triggers the row, the SECURITY DEFINER helper writes it.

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

  -- Missing preferences mean defaults (in-app). Legacy values map like the
  -- old client: 'both' kept in-app delivery, 'email'/'off' silence it.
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

drop trigger if exists dzieciecylublin__listing_reservations_notify
  on public.dzieciecylublin__listing_reservations;
create trigger dzieciecylublin__listing_reservations_notify
  after insert on public.dzieciecylublin__listing_reservations
  for each row execute function public.dzieciecylublin__notify_listing_reservation();

create or replace function public.dzieciecylublin__notify_listing_watch()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  seller_id uuid;
  listing_title text;
  channel text;
  watcher_count bigint;
begin
  select l.seller_id, l.title
    into seller_id, listing_title
    from public.dzieciecylublin__listings l
    where l.id = new.listing_id;

  if seller_id is null or seller_id = new.user_id then
    return new;
  end if;

  select p.watched_channel
    into channel
    from public.dzieciecylublin__notification_preferences p
    where p.user_id = seller_id;

  if channel in ('off', 'email') then
    return new;
  end if;

  -- Count from the table instead of the listing counter: the sync trigger may
  -- not have run yet when this notification trigger fires.
  select count(*)
    into watcher_count
    from public.dzieciecylublin__listing_watches w
    where w.listing_id = new.listing_id;

  insert into public.dzieciecylublin__notifications (
    id,
    user_id,
    type,
    listing_title,
    listing_id
  ) values (
    'watched-' || new.listing_id::text || '-' || watcher_count::text,
    seller_id,
    'listing_watched',
    coalesce(listing_title, ''),
    new.listing_id::text
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

drop trigger if exists dzieciecylublin__listing_watches_notify
  on public.dzieciecylublin__listing_watches;
create trigger dzieciecylublin__listing_watches_notify
  after insert on public.dzieciecylublin__listing_watches
  for each row execute function public.dzieciecylublin__notify_listing_watch();

create or replace function public.dzieciecylublin__notify_message()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  buyer_id uuid;
  seller_id uuid;
  recipient_id uuid;
  listing_title text;
  sender_name text;
  channel text;
  message_micros bigint;
begin
  select c.buyer_id, c.seller_id, c.listing_title
    into buyer_id, seller_id, listing_title
    from public.dzieciecylublin__conversations c
    where c.id = new.conversation_id;

  if new.sender_id = buyer_id then
    recipient_id := seller_id;
  elsif new.sender_id = seller_id then
    recipient_id := buyer_id;
  else
    return new;
  end if;

  if recipient_id is null or recipient_id = new.sender_id then
    return new;
  end if;

  select p.messages_channel
    into channel
    from public.dzieciecylublin__notification_preferences p
    where p.user_id = recipient_id;

  if channel in ('off', 'email') then
    return new;
  end if;

  select coalesce(nullif(trim(u.first_name), ''), '')
    into sender_name
    from public.shared_users u
    where u.id = new.sender_id;

  sender_name := coalesce(sender_name, '');
  message_micros := floor(extract(epoch from new.created_at) * 1000000)::bigint;

  insert into public.dzieciecylublin__notifications (
    id,
    user_id,
    type,
    peer_name,
    listing_title,
    listing_id,
    conversation_id
  ) values (
    'message-' || new.conversation_id::text || '-' || message_micros::text,
    recipient_id,
    'message',
    sender_name,
    coalesce(listing_title, ''),
    null,
    new.conversation_id::text
  )
  on conflict (id) do nothing;

  return new;
end;
$$;

drop trigger if exists dzieciecylublin__messages_notify
  on public.dzieciecylublin__messages;
create trigger dzieciecylublin__messages_notify
  after insert on public.dzieciecylublin__messages
  for each row execute function public.dzieciecylublin__notify_message();

-- Trigger-only helpers: not reachable through PostgREST.
revoke execute on function public.dzieciecylublin__notify_listing_reservation()
  from public, anon, authenticated;
revoke execute on function public.dzieciecylublin__notify_listing_watch()
  from public, anon, authenticated;
revoke execute on function public.dzieciecylublin__notify_message()
  from public, anon, authenticated;
