-- Per-day totals for the consistency leaderboard (architecture.md §4/§5,
-- CLAUDE.md Step 10). Kept in step with food_logs by a trigger; no meal lines,
-- so crewmates may read it whatever their share_mode.

create table public.daily_summaries (
  user_id uuid not null references auth.users (id) on delete cascade,
  log_date date not null,
  kcal numeric not null default 0,
  protein_g numeric not null default 0,
  meals_logged int not null default 0, -- distinct meals with at least one log
  hit_kcal boolean not null default false, -- within ±10 % of kcal_target
  hit_protein boolean not null default false, -- reached protein_g target
  primary key (user_id, log_date)
);

alter table public.daily_summaries enable row level security;

-- Read only: rows change through the trigger below, never from the app.
create policy "daily_summaries: read own and crewmates" on public.daily_summaries
  for select to authenticated
  using ((select auth.uid()) = user_id or public.is_crewmate(user_id));


-- Recomputes one user-day from food_logs. A day with no logs has no row.
-- "Hit" never rewards eating less: kcal counts only near the target.
-- shortcut: flags use the targets at the last log change of that day; a
-- target edit does not rewrite past days. Recompute here if that matters.
create function public.refresh_daily_summary(p_user uuid, p_day date)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  logs int;
  total_kcal numeric;
  total_protein numeric;
  meals int;
  target_kcal int;
  target_protein int;
begin
  -- Skip while the user is being deleted (food_logs cascade from auth.users).
  if not exists (select 1 from auth.users where id = p_user) then
    return;
  end if;

  select count(*), coalesce(sum(kcal), 0), coalesce(sum(protein_g), 0),
         count(distinct meal)
  into logs, total_kcal, total_protein, meals
  from public.food_logs
  where user_id = p_user and log_date = p_day;

  if logs = 0 then
    delete from public.daily_summaries where user_id = p_user and log_date = p_day;
    return;
  end if;

  select p.kcal_target, p.protein_g into target_kcal, target_protein
  from public.profiles p where p.id = p_user;

  insert into public.daily_summaries as d
    (user_id, log_date, kcal, protein_g, meals_logged, hit_kcal, hit_protein)
  values (
    p_user, p_day, total_kcal, total_protein, meals,
    coalesce(target_kcal > 0 and abs(total_kcal - target_kcal) <= 0.1 * target_kcal, false),
    coalesce(target_protein > 0 and total_protein >= target_protein, false)
  )
  on conflict (user_id, log_date) do update set
    kcal = excluded.kcal,
    protein_g = excluded.protein_g,
    meals_logged = excluded.meals_logged,
    hit_kcal = excluded.hit_kcal,
    hit_protein = excluded.hit_protein;
end;
$$;

revoke execute on function public.refresh_daily_summary(uuid, date) from public, anon, authenticated;

create function public.food_logs_refresh_summary()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if tg_op in ('INSERT', 'UPDATE') then
    perform public.refresh_daily_summary(new.user_id, new.log_date);
  end if;
  if tg_op = 'DELETE'
     or (tg_op = 'UPDATE' and (old.user_id, old.log_date) is distinct from (new.user_id, new.log_date)) then
    perform public.refresh_daily_summary(old.user_id, old.log_date);
  end if;
  return null;
end;
$$;

revoke execute on function public.food_logs_refresh_summary() from public, anon, authenticated;

create trigger food_logs_refresh_summary
  after insert or update or delete on public.food_logs
  for each row execute function public.food_logs_refresh_summary();

-- Backfill days logged before this migration.
select public.refresh_daily_summary(user_id, log_date)
from (select distinct user_id, log_date from public.food_logs) d;
