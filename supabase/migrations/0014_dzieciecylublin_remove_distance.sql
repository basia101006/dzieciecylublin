-- Distance is not part of the MVP; listings are filtered by district.
alter table public.dzieciecylublin__listings
  drop column if exists distance_km;
