-- Stuhfguzere: one-time Supabase setup.
-- Paste all of this into Supabase → SQL Editor → New query, then click Run.
-- Every idea and image is locked to the account that created it (row level security).

create table if not exists public.ideas (
  id         text primary key,
  user_id    uuid not null default auth.uid() references auth.users on delete cascade,
  text       text not null default '',
  tags       text[] not null default '{}',
  kind       text not null default 'text',
  image_path text,
  created    bigint not null,
  updated    bigint not null,
  deleted    boolean not null default false
);

alter table public.ideas enable row level security;

drop policy if exists "own ideas" on public.ideas;
create policy "own ideas" on public.ideas
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());

-- Private bucket for images; each person's files live in a folder named after their user id.
insert into storage.buckets (id, name, public)
values ('idea-images', 'idea-images', false)
on conflict (id) do nothing;

drop policy if exists "own images read"   on storage.objects;
drop policy if exists "own images add"    on storage.objects;
drop policy if exists "own images change" on storage.objects;
drop policy if exists "own images remove" on storage.objects;

create policy "own images read" on storage.objects for select to authenticated
  using (bucket_id = 'idea-images' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own images add" on storage.objects for insert to authenticated
  with check (bucket_id = 'idea-images' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own images change" on storage.objects for update to authenticated
  using (bucket_id = 'idea-images' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "own images remove" on storage.objects for delete to authenticated
  using (bucket_id = 'idea-images' and (storage.foldername(name))[1] = auth.uid()::text);
