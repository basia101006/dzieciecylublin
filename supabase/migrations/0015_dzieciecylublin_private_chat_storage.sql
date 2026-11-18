-- Chat attachments are private: files are only reachable through signed URLs
-- requested by conversation participants. Listing photos stay public.
update storage.buckets
set public = false
where id = 'dzieciecylublin__chat-attachments';

drop policy if exists "dzieciecylublin chat attachments read"
  on storage.objects;

-- Participants may read any attachment of their conversation. The second path
-- segment is the conversation id: {userId}/{conversationId}/{file}.
create policy "dzieciecylublin chat attachments read participants"
  on storage.objects for select
  to authenticated
  using (
    bucket_id = 'dzieciecylublin__chat-attachments'
    and exists (
      select 1
      from public.dzieciecylublin__conversations conversation
      where conversation.id::text = (storage.foldername(name))[2]
        and (
          conversation.buyer_id = (select auth.uid())
          or conversation.seller_id = (select auth.uid())
        )
    )
  );

drop policy if exists "dzieciecylublin chat attachments insert own"
  on storage.objects;
-- Uploads stay in the caller's own folder and only inside a conversation the
-- caller participates in, so a path cannot be used to write into someone
-- else's thread.
create policy "dzieciecylublin chat attachments insert own"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'dzieciecylublin__chat-attachments'
    and (storage.foldername(name))[1] = (select auth.uid())::text
    and exists (
      select 1
      from public.dzieciecylublin__conversations conversation
      where conversation.id::text = (storage.foldername(name))[2]
        and (
          conversation.buyer_id = (select auth.uid())
          or conversation.seller_id = (select auth.uid())
        )
    )
  );

-- Attachments are immutable once uploaded, so no update policy is created.
drop policy if exists "dzieciecylublin chat attachments update own"
  on storage.objects;
