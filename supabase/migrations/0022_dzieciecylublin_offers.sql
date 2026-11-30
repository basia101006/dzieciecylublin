-- Offers sent from a wanted ad ("Kupię" -> "Mam to"). The buyer who authored
-- the wanted ad receives the offer in their "Oferty" folder and can accept or
-- reject it. Offers are private between the two participants, so they cannot be
-- written directly through RLS; the RPCs derive the buyer from the listing and
-- validate who may respond.

create table if not exists public.dzieciecylublin__offers (
  id uuid primary key default gen_random_uuid(),
  wanted_listing_id uuid not null
    references public.dzieciecylublin__listings (id) on delete cascade,
  buyer_id uuid not null references auth.users (id) on delete cascade,
  seller_id uuid not null references auth.users (id) on delete cascade,
  title text not null default '',
  description text not null default '',
  price_pln integer not null default 0,
  district text not null default '',
  category text not null default '',
  subcategory text not null default '',
  condition text not null default '',
  brand text not null default '',
  defects text not null default '',
  swap_for text not null default '',
  phone text not null default '',
  photo_urls text[] not null default '{}',
  photo_count integer not null default 0,
  status text not null default 'pending'
    check (status in ('pending', 'accepted', 'rejected')),
  created_at timestamptz not null default now(),
  decided_at timestamptz
);

create index if not exists dzieciecylublin__offers_buyer_idx
  on public.dzieciecylublin__offers (buyer_id, created_at desc);
create index if not exists dzieciecylublin__offers_seller_idx
  on public.dzieciecylublin__offers (seller_id, created_at desc);
create index if not exists dzieciecylublin__offers_listing_idx
  on public.dzieciecylublin__offers (wanted_listing_id);

alter table public.dzieciecylublin__offers enable row level security;
alter table public.dzieciecylublin__offers replica identity full;

-- Only the two participants may read an offer. Writes go through the RPCs.
drop policy if exists "dzieciecylublin__offers read participants"
  on public.dzieciecylublin__offers;
create policy "dzieciecylublin__offers read participants"
  on public.dzieciecylublin__offers
  for select
  to authenticated
  using (
    buyer_id = (select auth.uid())
    or seller_id = (select auth.uid())
  );

grant select on table public.dzieciecylublin__offers to authenticated;

create or replace function public.dzieciecylublin__create_offer(
  p_wanted_listing_id uuid,
  p_title text,
  p_description text,
  p_price_pln integer,
  p_district text,
  p_category text,
  p_subcategory text,
  p_condition text,
  p_brand text,
  p_defects text,
  p_swap_for text,
  p_phone text,
  p_photo_urls text[]
)
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  v_seller uuid := auth.uid();
  v_buyer uuid;
  v_listing_status text;
  v_is_wanted boolean;
  v_offer_id uuid;
begin
  if v_seller is null then
    raise exception 'offer_not_authenticated';
  end if;

  select seller_id, status, is_wanted
    into v_buyer, v_listing_status, v_is_wanted
    from public.dzieciecylublin__listings
    where id = p_wanted_listing_id;

  if not found then
    raise exception 'listing_not_found';
  end if;

  if not v_is_wanted then
    raise exception 'offer_not_wanted_listing';
  end if;

  if v_listing_status <> 'active' then
    raise exception 'listing_unavailable';
  end if;

  if v_buyer = v_seller then
    raise exception 'offer_own_listing';
  end if;

  insert into public.dzieciecylublin__offers (
    wanted_listing_id,
    buyer_id,
    seller_id,
    title,
    description,
    price_pln,
    district,
    category,
    subcategory,
    condition,
    brand,
    defects,
    swap_for,
    phone,
    photo_urls,
    photo_count
  ) values (
    p_wanted_listing_id,
    v_buyer,
    v_seller,
    coalesce(p_title, ''),
    coalesce(p_description, ''),
    coalesce(p_price_pln, 0),
    coalesce(p_district, ''),
    coalesce(p_category, ''),
    coalesce(p_subcategory, ''),
    coalesce(p_condition, ''),
    coalesce(p_brand, ''),
    coalesce(p_defects, ''),
    coalesce(p_swap_for, ''),
    coalesce(p_phone, ''),
    coalesce(p_photo_urls, '{}'),
    coalesce(array_length(p_photo_urls, 1), 0)
  )
  returning id into v_offer_id;

  return v_offer_id;
end;
$$;

create or replace function public.dzieciecylublin__respond_offer(
  p_offer_id uuid,
  p_status text
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_buyer uuid := auth.uid();
begin
  if v_buyer is null then
    raise exception 'offer_not_authenticated';
  end if;

  if p_status not in ('accepted', 'rejected') then
    raise exception 'offer_invalid_status';
  end if;

  update public.dzieciecylublin__offers
    set status = p_status,
        decided_at = now()
    where id = p_offer_id
      and buyer_id = v_buyer
      and status = 'pending';

  if not found then
    raise exception 'offer_not_found';
  end if;
end;
$$;

grant execute on function public.dzieciecylublin__create_offer(
  uuid, text, text, integer, text, text, text, text, text, text, text, text, text[]
) to authenticated;
grant execute on function public.dzieciecylublin__respond_offer(uuid, text)
  to authenticated;

do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'dzieciecylublin__offers'
  ) then
    alter publication supabase_realtime
      add table public.dzieciecylublin__offers;
  end if;
end;
$$;
