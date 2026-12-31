-- Run this in Supabase Dashboard > SQL Editor.
create table if not exists public.dashboard_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.dashboard_data enable row level security;
create policy "Users can read their own dashboard"
  on public.dashboard_data for select using (auth.uid() = user_id);
create policy "Users can insert their own dashboard"
  on public.dashboard_data for insert with check (auth.uid() = user_id);
create policy "Users can update their own dashboard"
  on public.dashboard_data for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
-- Optional: require email confirmation in Authentication > Providers > Email.
-- Never expose the Supabase service_role key in this app.