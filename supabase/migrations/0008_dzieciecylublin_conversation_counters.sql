-- Chat counters are per participant: a single unread_count cannot represent
-- both sides, so each participant gets their own counter and display name.
alter table public.dzieciecylublin__conversations
  add column if not exists buyer_name text not null default '',
  add column if not exists seller_name text not null default '',
  add column if not exists buyer_unread_count integer not null default 0,
  add column if not exists seller_unread_count integer not null default 0;

-- A buyer can only have one thread per listing. This also protects against
-- duplicate rows when "contact seller" is tapped twice or two devices race.
create unique index if not exists dzieciecylublin__conversations_buyer_listing_uidx
  on public.dzieciecylublin__conversations (buyer_id, listing_id)
  where listing_id is not null;
