-- VenueModeler shared scene + private uploaded asset storage.
-- Before running, replace owner@example.com with every invited teammate's email.
-- Keep the workspace code consistent with the one entered in the app.

create table if not exists public.venue_team_members (
  workspace_id text not null,
  email text not null,
  primary key (workspace_id, email)
);
alter table public.venue_team_members enable row level security;
drop policy if exists "team members can see their workspace list" on public.venue_team_members;
create policy "team members can see their workspace list" on public.venue_team_members
  for select to authenticated using (lower(email) = lower(auth.jwt() ->> 'email'));

create table if not exists public.venue_scenes (
  workspace_id text primary key,
  updated_at timestamptz not null default now(),
  scene jsonb not null
);
alter table public.venue_scenes enable row level security;
drop policy if exists "venue team can sync scene" on public.venue_scenes;
create policy "venue team can sync scene" on public.venue_scenes
  for all to authenticated
  using (exists (
    select 1 from public.venue_team_members m
    where m.workspace_id = venue_scenes.workspace_id
      and lower(m.email) = lower(auth.jwt() ->> 'email')
  ))
  with check (exists (
    select 1 from public.venue_team_members m
    where m.workspace_id = venue_scenes.workspace_id
      and lower(m.email) = lower(auth.jwt() ->> 'email')
  ));

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('venue-assets', 'venue-assets', false, 50000000,
        array['model/gltf-binary','model/gltf+json','application/octet-stream'])
on conflict (id) do update set public = false;

drop policy if exists "venue team can upload models" on storage.objects;
create policy "venue team can upload models" on storage.objects
  for insert to authenticated with check (
    bucket_id = 'venue-assets'
    and exists (
      select 1 from public.venue_team_members m
      where m.workspace_id = (storage.foldername(name))[1]
        and lower(m.email) = lower(auth.jwt() ->> 'email')
    )
  );
drop policy if exists "venue team can read models" on storage.objects;
create policy "venue team can read models" on storage.objects
  for select to authenticated using (
    bucket_id = 'venue-assets'
    and exists (
      select 1 from public.venue_team_members m
      where m.workspace_id = (storage.foldername(name))[1]
        and lower(m.email) = lower(auth.jwt() ->> 'email')
    )
  );

-- Supabase Realtime needs this table in the publication for live scene updates.
alter publication supabase_realtime add table public.venue_scenes;

insert into public.venue_team_members (workspace_id, email)
values ('teatrillo-creative-team', 'owner@example.com')
on conflict do nothing;

