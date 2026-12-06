-- Run in Supabase SQL Editor. Each account can only read/write its own fitness data.
create table if not exists public.forge_profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.forge_profiles enable row level security;
create policy "Read own profile" on public.forge_profiles for select to authenticated using ((select auth.uid()) = user_id);
create policy "Insert own profile" on public.forge_profiles for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Update own profile" on public.forge_profiles for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
