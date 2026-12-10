-- ============================================================
-- Banca Desk — SAFE schema for current Supabase (2026)
-- Run in: SQL Editor → New query → Run
-- Do NOT touch the realtime.* schema (locked by Supabase)
-- ============================================================

-- 1) Signals
create table if not exists public.signals (
  id            uuid primary key default gen_random_uuid(),
  created_at    timestamptz not null default now(),
  updated_at    timestamptz not null default now(),
  dealer        text not null default '',
  client_id     text not null default '',
  client_name   text default '',
  kind          text not null default 'note',
  title         text not null default '',
  body          text default '',
  payload       jsonb default '{}'::jsonb,
  by_user       text not null default '',
  is_read       boolean not null default false
);

create index if not exists signals_created_at_idx on public.signals (created_at desc);
create index if not exists signals_dealer_idx on public.signals (dealer);
create index if not exists signals_kind_idx on public.signals (kind);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists signals_updated_at on public.signals;
create trigger signals_updated_at
  before update on public.signals
  for each row execute function public.set_updated_at();

-- 2) Call log
create table if not exists public.call_log (
  id            uuid primary key default gen_random_uuid(),
  created_at    timestamptz not null default now(),
  call_date     date not null default current_date,
  dealer        text not null default '',
  client_id     text not null default '',
  client_name   text default '',
  outcome       text default '',
  note          text default '',
  followup      date,
  by_user       text not null default '',
  source        text default 'manual'
);

create index if not exists call_log_date_idx on public.call_log (call_date desc);
create index if not exists call_log_dealer_idx on public.call_log (dealer);

-- 3) RLS (open for desk app using publishable key)
alter table public.signals enable row level security;
alter table public.call_log enable row level security;

drop policy if exists "signals_all" on public.signals;
create policy "signals_all" on public.signals
  for all using (true) with check (true);

drop policy if exists "call_log_all" on public.call_log;
create policy "call_log_all" on public.call_log
  for all using (true) with check (true);

-- 4) Enable Realtime (safe — only adds YOUR tables to publication)
do $$
begin
  begin
    alter publication supabase_realtime add table public.signals;
  exception when duplicate_object then null;
  end;
  begin
    alter publication supabase_realtime add table public.call_log;
  exception when duplicate_object then null;
  end;
end $$;

-- Verify
select 'signals' as tbl, count(*) from public.signals
union all
select 'call_log', count(*) from public.call_log;
