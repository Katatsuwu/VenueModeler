-- VenueModeler public shared scene + uploaded asset storage.
-- This is intentionally open to anon and authenticated roles for team collaboration without accounts.
-- Keep the workspace code consistent in every browser.

create table if not exists public.venue_scenes (
  workspace_id text primary key,
  updated_at timestamptz not null default now(),
  scene jsonb not null
);
alter table public.venue_scenes enable row level security;
drop policy if exists "venue team can sync scene" on public.venue_scenes;
drop policy if exists "public venue scene sync" on public.venue_scenes;
create policy "public venue scene sync" on public.venue_scenes
  for all to anon, authenticated using (true) with check (true);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('venue-assets', 'venue-assets', true, 50000000,
        array['model/gltf-binary','model/gltf+json','application/octet-stream'])
on conflict (id) do update set public = true;

drop policy if exists "venue team can upload models" on storage.objects;
drop policy if exists "venue team can read models" on storage.objects;
drop policy if exists "public venue asset upload" on storage.objects;
drop policy if exists "public venue asset update" on storage.objects;
drop policy if exists "public venue asset read" on storage.objects;
create policy "public venue asset upload" on storage.objects
  for insert to anon, authenticated with check (bucket_id = 'venue-assets');
create policy "public venue asset update" on storage.objects
  for update to anon, authenticated using (bucket_id = 'venue-assets')
  with check (bucket_id = 'venue-assets');
create policy "public venue asset read" on storage.objects
  for select to anon, authenticated using (bucket_id = 'venue-assets');

do $$ begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'venue_scenes'
  ) then
    alter publication supabase_realtime add table public.venue_scenes;
  end if;
end $$;
