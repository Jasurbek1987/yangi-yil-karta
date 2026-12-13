-- Supabase SQL Editor ichiga to‘liq joylab Run bosing.
create table if not exists public.newyear_game (
  id bigint primary key,
  state jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.newyear_game enable row level security;

-- Demo/oddiy guruh ishlatishi uchun: barcha tashrifchilar holatni ko‘ra va yangilay oladi.
-- MUHIM: bu ochiq siyosatdir. Frontend parollari professional xavfsizlik emas.
drop policy if exists "public read game" on public.newyear_game;
create policy "public read game" on public.newyear_game
for select to anon, authenticated using (true);

drop policy if exists "public insert game" on public.newyear_game;
create policy "public insert game" on public.newyear_game
for insert to anon, authenticated with check (true);

drop policy if exists "public update game" on public.newyear_game;
create policy "public update game" on public.newyear_game
for update to anon, authenticated using (true) with check (true);

grant select, insert, update on public.newyear_game to anon, authenticated;

-- Realtime uchun:
alter publication supabase_realtime add table public.newyear_game;
