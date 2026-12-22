-- Tabulka pro pokroky a vlastní sady. Každý uživatel vidí a mění jen svoje řádky.
create table if not exists public.user_data (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  key text not null,
  json text not null,
  t bigint not null default 0,
  updated_at timestamptz not null default now(),
  primary key (user_id, key)
);

alter table public.user_data enable row level security;

grant select, insert, update, delete on public.user_data to authenticated;

create policy "vlastni data cteni" on public.user_data
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "vlastni data vlozeni" on public.user_data
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "vlastni data uprava" on public.user_data
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "vlastni data mazani" on public.user_data
  for delete to authenticated using ((select auth.uid()) = user_id);
