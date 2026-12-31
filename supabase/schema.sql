-- 90ML BY A3: initial secure Supabase schema
-- Run this entire file in Supabase Dashboard > SQL Editor > New query.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null check (char_length(display_name) between 1 and 60),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.daily_entries (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  entry_date date not null default current_date,
  completed_tasks integer[] not null default '{}',
  reflection text not null default '',
  updated_at timestamptz not null default now(),
  unique (user_id, entry_date),
  check (array_position(completed_tasks, null) is null),
  check (char_length(reflection) <= 5000)
);

create table if not exists public.lounge_posts (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 2000),
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.daily_entries enable row level security;
alter table public.lounge_posts enable row level security;

drop policy if exists "Users can read own profile" on public.profiles;
create policy "Users can read own profile" on public.profiles
  for select to authenticated using (auth.uid() = id);
drop policy if exists "Users can create own profile" on public.profiles;
create policy "Users can create own profile" on public.profiles
  for insert to authenticated with check (auth.uid() = id);
drop policy if exists "Users can update own profile" on public.profiles;
create policy "Users can update own profile" on public.profiles
  for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

drop policy if exists "Users can manage own daily entries" on public.daily_entries;
create policy "Users can manage own daily entries" on public.daily_entries
  for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Signed-in users can read lounge posts" on public.lounge_posts;
create policy "Signed-in users can read lounge posts" on public.lounge_posts
  for select to authenticated using (true);
drop policy if exists "Users can publish own lounge posts" on public.lounge_posts;
create policy "Users can publish own lounge posts" on public.lounge_posts
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can delete own lounge posts" on public.lounge_posts;
create policy "Users can delete own lounge posts" on public.lounge_posts
  for delete to authenticated using (auth.uid() = user_id);

grant select, insert, update on public.profiles to authenticated;
grant select, insert, update, delete on public.daily_entries to authenticated;
grant select, insert, delete on public.lounge_posts to authenticated;
grant usage, select on all sequences in schema public to authenticated;
