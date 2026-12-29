-- Read banner slides from the dashboard. Run once in the Supabase SQL editor, after Megan OKs it. Not run yet.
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
create policy "anyone can read slides" on public.app_slides for select using (true);
create policy "signed-in admins manage slides" on public.app_slides for all to authenticated using (true) with check (true);
