-- Logging tables (architecture.md §4). The app writes Drift first, then
-- upserts here on client_id, so retries never duplicate a row.

create table public.food_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  food_id uuid references public.foods (id) on delete set null,
  log_date date not null,
  meal text not null check (meal in ('breakfast', 'lunch', 'snacks', 'dinner')),
  label text not null,
  serving_label text,
  grams numeric not null default 0 check (grams >= 0),
  -- Snapshot at log time: editing a food never rewrites history.
  kcal numeric not null check (kcal >= 0),
  protein_g numeric not null default 0 check (protein_g >= 0),
  carbs_g numeric not null default 0 check (carbs_g >= 0),
  fat_g numeric not null default 0 check (fat_g >= 0),
  source text not null default 'manual'
    check (source in ('manual', 'search', 'barcode', 'ai_scan', 'quick_add')),
  photo_path text, -- Storage bucket 'meal-photos' (Step 8)
  created_at timestamptz not null default now(),
  client_id uuid not null unique
);

create index food_logs_user_date_idx on public.food_logs (user_id, log_date);
create index food_logs_food_idx on public.food_logs (food_id);

alter table public.food_logs enable row level security;

-- shortcut: own rows only; crewmate reads (share_mode = 'full') arrive in Step 9.
create policy "food_logs: read own" on public.food_logs
  for select to authenticated using ((select auth.uid()) = user_id);

create policy "food_logs: insert own" on public.food_logs
  for insert to authenticated with check ((select auth.uid()) = user_id);

-- Needed for upsert on client_id (a retried insert becomes an update).
create policy "food_logs: update own" on public.food_logs
  for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

create policy "food_logs: delete own" on public.food_logs
  for delete to authenticated using ((select auth.uid()) = user_id);


create table public.water_logs (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  log_date date not null,
  glasses int not null default 0 check (glasses between 0 and 50),
  primary key (user_id, log_date)
);

alter table public.water_logs enable row level security;

create policy "water_logs: read own" on public.water_logs
  for select to authenticated using ((select auth.uid()) = user_id);

create policy "water_logs: insert own" on public.water_logs
  for insert to authenticated with check ((select auth.uid()) = user_id);

create policy "water_logs: update own" on public.water_logs
  for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);


create table public.favorites (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  food_id uuid not null references public.foods (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, food_id)
);

alter table public.favorites enable row level security;

create policy "favorites: read own" on public.favorites
  for select to authenticated using ((select auth.uid()) = user_id);

create policy "favorites: insert own" on public.favorites
  for insert to authenticated with check ((select auth.uid()) = user_id);

create policy "favorites: delete own" on public.favorites
  for delete to authenticated using ((select auth.uid()) = user_id);


-- Foods the caller logged most recently, newest first. Security invoker, so
-- food_logs and foods RLS both still apply.
create function public.recent_foods(max_rows int default 30)
returns setof public.foods
language sql
stable
security invoker
set search_path = ''
as $$
  select f.*
  from public.foods f
  join (
    select food_id, max(created_at) as last_logged
    from public.food_logs
    where user_id = (select auth.uid()) and food_id is not null
    group by food_id
  ) r on r.food_id = f.id
  order by r.last_logged desc
  limit least(greatest(max_rows, 1), 100);
$$;

revoke execute on function public.recent_foods(int) from public, anon;
grant execute on function public.recent_foods(int) to authenticated;
