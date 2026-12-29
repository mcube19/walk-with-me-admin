-- Header art: run once in Supabase SQL editor, after Megan OKs it. Not run yet.
create table if not exists public.app_art (
  key text primary key,
  url text not null,
  updated_at timestamptz not null default now()
);
alter table public.app_art enable row level security;
create policy "anyone can read header art" on public.app_art for select using (true);
create policy "signed-in admins write header art" on public.app_art for all to authenticated using (true) with check (true);

insert into storage.buckets (id, name, public) values ('app-art', 'app-art', true) on conflict (id) do nothing;
create policy "anyone can read app art" on storage.objects for select using (bucket_id = 'app-art');
create policy "signed-in admins upload app art" on storage.objects for insert to authenticated with check (bucket_id = 'app-art');
create policy "signed-in admins remove app art" on storage.objects for delete to authenticated using (bucket_id = 'app-art');
