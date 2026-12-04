-- Weight history (architecture.md §4). Onboarding writes today's weight;
-- Profile shows the latest row. Step 12 builds charts on top.
create table public.weight_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  log_date date not null,
  weight_kg numeric not null check (weight_kg > 0 and weight_kg < 500),
  unique (user_id, log_date)
);

alter table public.weight_logs enable row level security;

-- shortcut: own rows only; crewmate reads arrive with is_crewmate() in Step 9.
create policy "weight_logs: read own" on public.weight_logs
  for select to authenticated using ((select auth.uid()) = user_id);

create policy "weight_logs: insert own" on public.weight_logs
  for insert to authenticated with check ((select auth.uid()) = user_id);

create policy "weight_logs: update own" on public.weight_logs
  for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

create policy "weight_logs: delete own" on public.weight_logs
  for delete to authenticated using ((select auth.uid()) = user_id);

-- Delete the caller's auth user. profiles and weight_logs go with it via
-- on delete cascade; later tables must cascade from auth.users too.
create function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'Not signed in';
  end if;
  delete from auth.users where id = auth.uid();
end;
$$;

revoke execute on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
