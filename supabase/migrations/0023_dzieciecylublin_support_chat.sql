-- "Kontakt" in the profile opens a chat with the app owner. The conversation
-- has no listing, is reused across visits, and is created through a SECURITY
-- DEFINER RPC so the client does not need to know the admin's user id.

create or replace function public.dzieciecylublin__support_conversation()
returns table (
  conversation_id uuid,
  buyer_id uuid,
  seller_id uuid,
  peer_id uuid,
  peer_name text
)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_admin uuid;
  v_name text;
  v_id uuid;
begin
  if v_user is null then
    raise exception 'support_not_authenticated';
  end if;

  select a.user_id
    into v_admin
    from public.dzieciecylublin__admins a
    order by a.created_at
    limit 1;

  if v_admin is null then
    raise exception 'support_unavailable';
  end if;

  if v_admin = v_user then
    raise exception 'support_own_account';
  end if;

  select c.id
    into v_id
    from public.dzieciecylublin__conversations c
    where c.listing_id is null
      and (
        (c.buyer_id = v_user and c.seller_id = v_admin)
        or (c.buyer_id = v_admin and c.seller_id = v_user)
      )
    order by c.created_at
    limit 1;

  if v_id is null then
    select nullif(trim(u.first_name), '')
      into v_name
      from public.shared_users u
      where u.id = v_admin;

    insert into public.dzieciecylublin__conversations (
      buyer_id,
      seller_id,
      listing_id,
      peer_name,
      listing_title
    ) values (
      v_user,
      v_admin,
      null,
      coalesce(v_name, 'Pomoc'),
      'Pomoc'
    )
    returning id into v_id;
  end if;

  return query
    select
      c.id,
      c.buyer_id,
      c.seller_id,
      case when c.buyer_id = v_user then c.seller_id else c.buyer_id end,
      coalesce(
        nullif(trim(u.first_name), ''),
        'Pomoc'
      )
    from public.dzieciecylublin__conversations c
    left join public.shared_users u
      on u.id = case
        when c.buyer_id = v_user then c.seller_id
        else c.buyer_id
      end
    where c.id = v_id;
end;
$$;

grant execute on function public.dzieciecylublin__support_conversation()
  to authenticated;
