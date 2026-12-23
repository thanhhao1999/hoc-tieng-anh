create table if not exists public.progress (
  user_id uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.progress enable row level security;
create policy "chi chu so huu" on public.progress for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.progress to authenticated;
create table if not exists public.daily_packs (
  day date primary key,
  data jsonb not null,
  created_at timestamptz not null default now()
);
alter table public.daily_packs enable row level security;
create policy "ai doc cong khai" on public.daily_packs for select to anon, authenticated using (true);
grant select on public.daily_packs to anon, authenticated;
