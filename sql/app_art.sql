-- Header art: run once in the Supabase SQL editor. Writes are limited to dashboard admins (public.is_admin()).
create table if not exists public.app_art (
  key text primary key,
  url text not null,
  updated_at timestamptz not null default now()
);
alter table public.app_art enable row level security;
drop policy if exists "anyone can read header art" on public.app_art;
create policy "anyone can read header art" on public.app_art for select using (true);
drop policy if exists "admins write header art" on public.app_art;
create policy "admins write header art" on public.app_art for all using (public.is_admin()) with check (public.is_admin());

insert into storage.buckets (id, name, public) values ('app-art', 'app-art', true) on conflict (id) do nothing;
drop policy if exists "anyone can read app art" on storage.objects;
create policy "anyone can read app art" on storage.objects for select using (bucket_id = 'app-art');
drop policy if exists "admins upload app art" on storage.objects;
create policy "admins upload app art" on storage.objects for insert to authenticated with check (bucket_id = 'app-art' and public.is_admin());
drop policy if exists "admins remove app art" on storage.objects;
create policy "admins remove app art" on storage.objects for delete to authenticated using (bucket_id = 'app-art' and public.is_admin());
