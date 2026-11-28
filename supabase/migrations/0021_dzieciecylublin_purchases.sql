-- Buyer-side purchase history. A successful "Buy now" records the purchase and
-- hides the listing from the public feed. A buyer who changes their mind can
-- cancel the purchase, which puts the listing back on the feed.

create table if not exists public.dzieciecylublin__purchases (
  id uuid primary key default gen_random_uuid(),
  buyer_id uuid not null references auth.users (id) on delete cascade,
  listing_id uuid not null references public.dzieciecylublin__listings (id) on delete cascade,
  seller_id uuid not null references auth.users (id) on delete cascade,
  title text not null default '',
  price_pln integer not null default 0,
  photo_url text not null default '',
  district text not null default '',
  category text not null default '',
  received_at timestamptz,
  created_at timestamptz not null default now(),
  constraint dzieciecylublin__purchases_buyer_listing_key unique (buyer_id, listing_id)
);

create index if not exists dzieciecylublin__purchases_buyer_idx
  on public.dzieciecylublin__purchases (buyer_id, created_at desc);

alter table public.dzieciecylublin__purchases enable row level security;
alter table public.dzieciecylublin__purchases replica identity full;

drop policy if exists "dzieciecylublin purchases read own" on public.dzieciecylublin__purchases;
create policy "dzieciecylublin purchases read own"
  on public.dzieciecylublin__purchases for select
  to authenticated
  using (buyer_id = (select auth.uid()));

grant select on table public.dzieciecylublin__purchases to authenticated;

do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'dzieciecylublin__purchases'
  ) then
    alter publication supabase_realtime add table public.dzieciecylublin__purchases;
  end if;
end $$;

-- Records the purchase snapshot and hides the listing in one transaction.
-- SECURITY DEFINER is required because the buyer cannot update the seller's
-- listing row under RLS.
create or replace function public.dzieciecylublin__purchase_listing(p_listing_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_buyer uuid := auth.uid();
  v_listing public.dzieciecylublin__listings%rowtype;
begin
  if v_buyer is null then
    raise exception 'purchase_not_authenticated';
  end if;

  select * into v_listing
    from public.dzieciecylublin__listings
   where id = p_listing_id
   for update;

  if not found then
    raise exception 'listing_not_found';
  end if;
  if v_listing.seller_id = v_buyer then
    raise exception 'purchase_own_listing';
  end if;
  if v_listing.is_wanted then
    raise exception 'purchase_wanted_listing';
  end if;

  -- Idempotent: a retry after a lost response must not duplicate the row.
  if exists (
    select 1
    from public.dzieciecylublin__purchases
    where buyer_id = v_buyer
      and listing_id = p_listing_id
  ) then
    return;
  end if;

  if v_listing.status <> 'active' then
    raise exception 'listing_unavailable';
  end if;

  insert into public.dzieciecylublin__purchases (
    buyer_id,
    listing_id,
    seller_id,
    title,
    price_pln,
    photo_url,
    district,
    category
  ) values (
    v_buyer,
    v_listing.id,
    v_listing.seller_id,
    v_listing.title,
    v_listing.price_pln,
    coalesce(v_listing.photo_urls[1], ''),
    v_listing.district,
    v_listing.category
  );

  update public.dzieciecylublin__listings
     set status = 'finished'
   where id = p_listing_id;
end;
$$;

-- Undo for a buyer who changed their mind. Received purchases stay in history.
create or replace function public.dzieciecylublin__cancel_purchase(p_listing_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_buyer uuid := auth.uid();
begin
  if v_buyer is null then
    raise exception 'purchase_not_authenticated';
  end if;

  delete from public.dzieciecylublin__purchases
   where buyer_id = v_buyer
     and listing_id = p_listing_id
     and received_at is null;

  if not found then
    raise exception 'purchase_not_found';
  end if;

  -- Only revive the listing when this was the last purchase row, so a shared
  -- listing cannot be flipped back to active twice.
  if not exists (
    select 1
    from public.dzieciecylublin__purchases
    where listing_id = p_listing_id
  ) then
    update public.dzieciecylublin__listings
       set status = 'active'
     where id = p_listing_id
       and status = 'finished';
  end if;
end;
$$;

create or replace function public.dzieciecylublin__mark_purchase_received(p_listing_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_buyer uuid := auth.uid();
begin
  if v_buyer is null then
    raise exception 'purchase_not_authenticated';
  end if;

  update public.dzieciecylublin__purchases
     set received_at = now()
   where buyer_id = v_buyer
     and listing_id = p_listing_id
     and received_at is null;

  if not found then
    raise exception 'purchase_not_found';
  end if;
end;
$$;

grant execute on function public.dzieciecylublin__purchase_listing(uuid) to authenticated;
grant execute on function public.dzieciecylublin__cancel_purchase(uuid) to authenticated;
grant execute on function public.dzieciecylublin__mark_purchase_received(uuid) to authenticated;
