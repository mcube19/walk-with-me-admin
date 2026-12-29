-- Read banner slides from the dashboard. Run in the Supabase SQL editor after app_art. Writes are admins only (public.is_admin()).
create table if not exists public.app_slides (
  id bigint generated always as identity primary key,
  title text not null,
  line text not null default '',
  page text not null,
  tag text not null default '',
  image_url text,
  active boolean not null default true,
  position int not null default 0,
  created_at timestamptz not null default now()
);
alter table public.app_slides enable row level security;
drop policy if exists "anyone can read slides" on public.app_slides;
create policy "anyone can read slides" on public.app_slides for select using (true);
drop policy if exists "admins manage slides" on public.app_slides;
create policy "admins manage slides" on public.app_slides for all using (public.is_admin()) with check (public.is_admin());
