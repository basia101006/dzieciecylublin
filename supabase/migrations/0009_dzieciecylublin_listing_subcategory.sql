-- The category stays a flat top-level slug; the taxonomy path is stored as a
-- human-readable `A › B` label so filters remain cheap.
alter table public.dzieciecylublin__listings
  add column if not exists subcategory text not null default '';
