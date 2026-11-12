-- A conversation is deleted per participant: one side can remove it from the
-- list without destroying the other side's history.
alter table public.dzieciecylublin__conversations
  add column if not exists buyer_deleted_at timestamptz,
  add column if not exists seller_deleted_at timestamptz;

alter table public.dzieciecylublin__messages
  add column if not exists attachment_url text not null default '';

insert into storage.buckets (id, name, public)
values (
  'dzieciecylublin__chat-attachments',
  'dzieciecylublin__chat-attachments',
  true
)
on conflict (id) do nothing;

drop policy if exists "dzieciecylublin chat attachments read"
  on storage.objects;
create policy "dzieciecylublin chat attachments read"
  on storage.objects for select
  to public
  using (bucket_id = 'dzieciecylublin__chat-attachments');

drop policy if exists "dzieciecylublin chat attachments insert own"
  on storage.objects;
create policy "dzieciecylublin chat attachments insert own"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'dzieciecylublin__chat-attachments'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );

drop policy if exists "dzieciecylublin chat attachments delete own"
  on storage.objects;
create policy "dzieciecylublin chat attachments delete own"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'dzieciecylublin__chat-attachments'
    and (storage.foldername(name))[1] = (select auth.uid())::text
  );
