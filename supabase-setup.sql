-- Jersey City Cup: one table of JSON documents, readable and writable by anyone with the link.
create table if not exists public.docs (
  id         text primary key,          -- "cup/config", "matches/r1-1", ...
  data       jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.docs enable row level security;

drop policy if exists "anyone can read"   on public.docs;
drop policy if exists "anyone can add"    on public.docs;
drop policy if exists "anyone can change" on public.docs;
drop policy if exists "anyone can delete" on public.docs;
create policy "anyone can read"   on public.docs for select to anon, authenticated using (true);
create policy "anyone can add"    on public.docs for insert to anon, authenticated with check (true);
create policy "anyone can change" on public.docs for update to anon, authenticated using (true) with check (true);
create policy "anyone can delete" on public.docs for delete to anon, authenticated using (true);

grant select, insert, update, delete on public.docs to anon, authenticated;

-- live updates to every open phone
alter publication supabase_realtime add table public.docs;
