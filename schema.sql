-- ============================================================
-- Banca Desk — schema + storage for shared files (2026)
-- Run full script in SQL Editor
-- ============================================================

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

-- File registry (metadata; actual bytes in Storage bucket desk-files)
create table if not exists public.desk_files (
  id            uuid primary key default gen_random_uuid(),
  created_at    timestamptz not null default now(),
  name          text not null,
  category      text not null default 'daily',  -- daily | holdings | nca | mapping | other
  size_bytes    bigint default 0,
  storage_path  text not null,
  uploaded_by   text default '',
  note          text default ''
);
create index if not exists desk_files_created_idx on public.desk_files (created_at desc);

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end; $$;

drop trigger if exists signals_updated_at on public.signals;
create trigger signals_updated_at before update on public.signals
  for each row execute function public.set_updated_at();

alter table public.signals enable row level security;
alter table public.call_log enable row level security;
alter table public.desk_files enable row level security;

drop policy if exists "signals_all" on public.signals;
create policy "signals_all" on public.signals for all using (true) with check (true);
drop policy if exists "call_log_all" on public.call_log;
create policy "call_log_all" on public.call_log for all using (true) with check (true);
drop policy if exists "desk_files_all" on public.desk_files;
create policy "desk_files_all" on public.desk_files for all using (true) with check (true);

-- Realtime
do $$
begin
  begin alter publication supabase_realtime add table public.signals; exception when others then null; end;
  begin alter publication supabase_realtime add table public.call_log; exception when others then null; end;
  begin alter publication supabase_realtime add table public.desk_files; exception when others then null; end;
end $$;

-- Storage bucket (public read for easy download; write open for desk)
insert into storage.buckets (id, name, public)
values ('desk-files', 'desk-files', true)
on conflict (id) do update set public = true;

drop policy if exists "desk_files_storage_select" on storage.objects;
drop policy if exists "desk_files_storage_insert" on storage.objects;
drop policy if exists "desk_files_storage_update" on storage.objects;
drop policy if exists "desk_files_storage_delete" on storage.objects;

create policy "desk_files_storage_select" on storage.objects
  for select using (bucket_id = 'desk-files');
create policy "desk_files_storage_insert" on storage.objects
  for insert with check (bucket_id = 'desk-files');
create policy "desk_files_storage_update" on storage.objects
  for update using (bucket_id = 'desk-files');
create policy "desk_files_storage_delete" on storage.objects
  for delete using (bucket_id = 'desk-files');

select 'ok' as status;
