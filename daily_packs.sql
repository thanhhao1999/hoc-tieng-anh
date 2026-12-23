create table if not exists public.daily_packs (
  day date primary key,
  data jsonb not null,
  created_at timestamptz not null default now()
);
alter table public.daily_packs enable row level security;
create policy "ai doc cong khai" on public.daily_packs for select to anon, authenticated using (true);
grant select on public.daily_packs to anon, authenticated;
