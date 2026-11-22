-- Prefer the names stored on the listing/conversation rows: shared_users.
-- first_name is optional and often empty, which produced blank peer labels.

create or replace function public.dzieciecylublin__notify_listing_reservation()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  seller_id uuid;
  listing_title text;
  listing_reserved_for text;
  reserver_name text;
  channel text;
begin
  select l.seller_id, l.title, coalesce(l.reserved_for_name, '')
    into seller_id, listing_title, listing_reserved_for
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

  reserver_name := coalesce(
    nullif(trim(listing_reserved_for), ''),
    nullif(reserver_name, ''),
    ''
  );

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
  buyer_name text;
  seller_name text;
  sender_name text;
  channel text;
  message_micros bigint;
begin
  select c.buyer_id, c.seller_id, c.listing_title, c.buyer_name, c.seller_name
    into buyer_id, seller_id, listing_title, buyer_name, seller_name
    from public.dzieciecylublin__conversations c
    where c.id = new.conversation_id;

  if new.sender_id = buyer_id then
    recipient_id := seller_id;
    sender_name := buyer_name;
  elsif new.sender_id = seller_id then
    recipient_id := buyer_id;
    sender_name := seller_name;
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

  sender_name := coalesce(trim(sender_name), '');
  if sender_name = '' then
    select coalesce(nullif(trim(u.first_name), ''), '')
      into sender_name
      from public.shared_users u
      where u.id = new.sender_id;
    sender_name := coalesce(sender_name, '');
  end if;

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

revoke execute on function public.dzieciecylublin__notify_listing_reservation()
  from public, anon, authenticated;
revoke execute on function public.dzieciecylublin__notify_message()
  from public, anon, authenticated;
