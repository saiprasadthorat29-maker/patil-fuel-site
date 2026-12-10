-- PATIL ONSITE FUEL: run once in Supabase > SQL Editor > New query > Run.
-- Safe to re-run: existing policies are dropped and recreated.

create table if not exists public.days (
  user_id uuid not null default auth.uid()
    references auth.users(id) on delete cascade,
  day date not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);

alter table public.days enable row level security;

drop policy if exists "own rows select" on public.days;
drop policy if exists "own rows insert" on public.days;
drop policy if exists "own rows update" on public.days;
drop policy if exists "own rows delete" on public.days;

create policy "own rows select" on public.days
  for select to authenticated
  using (user_id = (select auth.uid()));

create policy "own rows insert" on public.days
  for insert to authenticated
  with check (user_id = (select auth.uid()));

create policy "own rows update" on public.days
  for update to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

create policy "own rows delete" on public.days
  for delete to authenticated
  using (user_id = (select auth.uid()));

-- Optional: index for faster date-ordered reads within an account.
create index if not exists days_user_day_idx on public.days (user_id, day);


-- Required PostgreSQL privileges for signed-in app users (RLS still limits each user to their own rows).
grant usage on schema public to authenticated;
grant select, insert, update, delete on table public.days to authenticated;

-- Refresh the PostgREST schema cache after setup.
notify pgrst, 'reload schema';
