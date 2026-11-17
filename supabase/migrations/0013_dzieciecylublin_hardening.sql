-- Hardening of the chat surface and supporting indexes.
--
-- The original policies were `for all`, which let a participant rewrite or
-- delete a whole conversation and edit/remove any message in the thread. The
-- app only ever creates a conversation as the buyer, updates per-participant
-- counters/flags, inserts messages and deletes its own messages, so each
-- operation now gets its own policy and column-scoped grants.

-- Conversations -----------------------------------------------------------------

drop policy if exists "dzieciecylublin conversations participants"
  on public.dzieciecylublin__conversations;
drop policy if exists "dzieciecylublin conversations select participants"
  on public.dzieciecylublin__conversations;
drop policy if exists "dzieciecylublin conversations insert buyer"
  on public.dzieciecylublin__conversations;
drop policy if exists "dzieciecylublin conversations update participants"
  on public.dzieciecylublin__conversations;

create policy "dzieciecylublin conversations select participants"
  on public.dzieciecylublin__conversations for select
  to authenticated
  using (
    buyer_id = (select auth.uid()) or seller_id = (select auth.uid())
  );

-- A buyer opens the thread for a listing owned by the seller; a user can never
-- create a conversation addressed to themselves.
create policy "dzieciecylublin conversations insert buyer"
  on public.dzieciecylublin__conversations for insert
  to authenticated
  with check (
    buyer_id = (select auth.uid())
    and seller_id <> (select auth.uid())
    and exists (
      select 1
      from public.dzieciecylublin__listings listing
      where listing.id = dzieciecylublin__conversations.listing_id
        and listing.seller_id = dzieciecylublin__conversations.seller_id
    )
  );

create policy "dzieciecylublin conversations update participants"
  on public.dzieciecylublin__conversations for update
  to authenticated
  using (
    buyer_id = (select auth.uid()) or seller_id = (select auth.uid())
  )
  with check (
    buyer_id = (select auth.uid()) or seller_id = (select auth.uid())
  );

-- There is no delete policy: removing a thread from the list is the per-side
-- soft delete through buyer_deleted_at / seller_deleted_at.

revoke update, delete
  on table public.dzieciecylublin__conversations from authenticated;
grant select, insert
  on table public.dzieciecylublin__conversations to authenticated;
-- Column-level UPDATE prevents a participant from rewriting buyer_id/seller_id
-- or listing_id and stealing/moving the conversation.
grant update (
  buyer_unread_count,
  seller_unread_count,
  last_message,
  last_message_at,
  is_archived,
  buyer_deleted_at,
  seller_deleted_at
) on table public.dzieciecylublin__conversations to authenticated;

-- Messages ----------------------------------------------------------------------

drop policy if exists "dzieciecylublin messages participants"
  on public.dzieciecylublin__messages;
drop policy if exists "dzieciecylublin messages select participants"
  on public.dzieciecylublin__messages;
drop policy if exists "dzieciecylublin messages insert own"
  on public.dzieciecylublin__messages;
drop policy if exists "dzieciecylublin messages delete own"
  on public.dzieciecylublin__messages;

create policy "dzieciecylublin messages select participants"
  on public.dzieciecylublin__messages for select
  to authenticated
  using (
    exists (
      select 1
      from public.dzieciecylublin__conversations conversation
      where conversation.id = dzieciecylublin__messages.conversation_id
        and (
          conversation.buyer_id = (select auth.uid())
          or conversation.seller_id = (select auth.uid())
        )
    )
  );

create policy "dzieciecylublin messages insert own"
  on public.dzieciecylublin__messages for insert
  to authenticated
  with check (
    sender_id = (select auth.uid())
    and exists (
      select 1
      from public.dzieciecylublin__conversations conversation
      where conversation.id = dzieciecylublin__messages.conversation_id
        and (
          conversation.buyer_id = (select auth.uid())
          or conversation.seller_id = (select auth.uid())
        )
    )
  );

create policy "dzieciecylublin messages delete own"
  on public.dzieciecylublin__messages for delete
  to authenticated
  using (
    sender_id = (select auth.uid())
    and exists (
      select 1
      from public.dzieciecylublin__conversations conversation
      where conversation.id = dzieciecylublin__messages.conversation_id
        and (
          conversation.buyer_id = (select auth.uid())
          or conversation.seller_id = (select auth.uid())
        )
    )
  );

-- The app never edits a message body, so no UPDATE policy or privilege exists.
revoke update on table public.dzieciecylublin__messages from authenticated;
grant select, insert, delete
  on table public.dzieciecylublin__messages to authenticated;

-- Internal SECURITY DEFINER helpers ---------------------------------------------

-- Trigger-only helpers and the internal block check must not be reachable
-- through PostgREST; only the lazy reservation expiry is a client RPC.
revoke execute on function public.dzieciecylublin__sync_listing_reservation()
  from public, anon, authenticated;
revoke execute on function public.dzieciecylublin__sync_listing_watch()
  from public, anon, authenticated;
revoke execute on function public.dzieciecylublin__reject_blocked_message()
  from public, anon, authenticated;
revoke execute on function public.dzieciecylublin__expire_reservations()
  from public, anon;
grant execute on function public.dzieciecylublin__expire_reservations()
  to authenticated;

-- Missing foreign-key indexes ---------------------------------------------------

create index if not exists dzieciecylublin__blocked_users_blocked_id_idx
  on public.dzieciecylublin__blocked_users (blocked_id);
create index if not exists dzieciecylublin__conversations_listing_id_idx
  on public.dzieciecylublin__conversations (listing_id);
create index if not exists dzieciecylublin__listing_reservations_reserver_id_idx
  on public.dzieciecylublin__listing_reservations (reserver_id);
create index if not exists dzieciecylublin__listing_views_listing_id_idx
  on public.dzieciecylublin__listing_views (listing_id);
create index if not exists dzieciecylublin__listing_watches_listing_id_idx
  on public.dzieciecylublin__listing_watches (listing_id);
create index if not exists dzieciecylublin__messages_sender_id_idx
  on public.dzieciecylublin__messages (sender_id);
create index if not exists dzieciecylublin__reports_reporter_id_idx
  on public.dzieciecylublin__reports (reporter_id);
