-- ============================================================
-- SETUP COMPLETO DO SUPABASE — PORTFÓLIO SHINLLUS (v2)
-- Cole todo este conteúdo no SQL Editor do Supabase e clique em RUN
-- ============================================================

-- 1. Tabela de Configurações do Site (inclui Tabela de Preços)
create table if not exists public.site_settings (
  id int primary key default 1,
  watermark_text text default '© shinllus',
  watermark_signature text default '✦ shinllus',
  watermark_opacity numeric default 0.18,
  instagram_handle text default '@shinllus_',
  whatsapp_url text default 'https://wa.me/5521973572444',
  commission_status text default 'Comissões Abertas',
  price_icon numeric default 30,
  price_torso numeric default 45,
  price_fullbody numeric default 60,
  extra_char_pct numeric default 60,
  bg_pct numeric default 15
);

-- Garante compatibilidade caso a tabela já tenha sido criada antes
alter table public.site_settings add column if not exists price_icon numeric default 30;
alter table public.site_settings add column if not exists price_torso numeric default 45;
alter table public.site_settings add column if not exists price_fullbody numeric default 60;
alter table public.site_settings add column if not exists extra_char_pct numeric default 60;
alter table public.site_settings add column if not exists bg_pct numeric default 15;

insert into public.site_settings (id)
values (1)
on conflict (id) do nothing;

-- 2. Tabela de Obras
create table if not exists public.artworks (
  id uuid primary key default gen_random_uuid(),
  watermarked_path text not null,
  original_path text not null,
  watermarked_url text not null,
  featured boolean default false,
  sort_order int default 0,
  created_at timestamptz default now()
);

-- 3. Segurança (RLS): Público só lê; apenas Admin autenticado edita
alter table public.site_settings enable row level security;
alter table public.artworks enable row level security;

drop policy if exists "Leitura publica settings" on public.site_settings;
create policy "Leitura publica settings"
  on public.site_settings for select
  using (true);

drop policy if exists "Admin edita settings" on public.site_settings;
create policy "Admin edita settings"
  on public.site_settings for all
  using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');

drop policy if exists "Leitura publica artworks" on public.artworks;
create policy "Leitura publica artworks"
  on public.artworks for select
  using (true);

drop policy if exists "Admin gerencia artworks" on public.artworks;
create policy "Admin gerencia artworks"
  on public.artworks for all
  using (auth.role() = 'authenticated')
  with check (auth.role() = 'authenticated');

-- 4. Buckets de Storage (Público com marca d'água + Privado para originais)
insert into storage.buckets (id, name, public)
values ('artworks-public', 'artworks-public', true)
on conflict (id) do nothing;

insert into storage.buckets (id, name, public)
values ('artworks-originals', 'artworks-originals', false)
on conflict (id) do nothing;

-- 5. Políticas de Storage
drop policy if exists "Publico ve artworks-public" on storage.objects;
create policy "Publico ve artworks-public"
  on storage.objects for select
  using (bucket_id = 'artworks-public');

drop policy if exists "Admin gerencia artworks-public" on storage.objects;
create policy "Admin gerencia artworks-public"
  on storage.objects for all
  using (bucket_id = 'artworks-public' and auth.role() = 'authenticated')
  with check (bucket_id = 'artworks-public' and auth.role() = 'authenticated');

drop policy if exists "Apenas Admin acessa artworks-originals" on storage.objects;
create policy "Apenas Admin acessa artworks-originals"
  on storage.objects for all
  using (bucket_id = 'artworks-originals' and auth.role() = 'authenticated')
  with check (bucket_id = 'artworks-originals' and auth.role() = 'authenticated');
