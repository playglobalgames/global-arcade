-- GLOBAL ARCADE: Supabase starter schema
-- Run this in Supabase Dashboard > SQL Editor.
create table if not exists public.leaderboard (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'Player' check (char_length(display_name) between 1 and 18),
  xp integer not null default 0 check (xp >= 0),
  coins integer not null default 0 check (coins >= 0),
  updated_at timestamptz not null default now()
);
alter table public.leaderboard enable row level security;
drop policy if exists "Leaderboard is public to read" on public.leaderboard;
create policy "Leaderboard is public to read" on public.leaderboard for select using (true);
drop policy if exists "Players can insert their own row" on public.leaderboard;
create policy "Players can insert their own row" on public.leaderboard for insert with check (auth.uid() = user_id);
drop policy if exists "Players can update their own row" on public.leaderboard;
create policy "Players can update their own row" on public.leaderboard for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
