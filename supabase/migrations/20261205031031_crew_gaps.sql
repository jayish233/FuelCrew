-- Closes the gaps left by Steps 9–10: crewmates no longer read whole
-- profiles, wrong invite codes are rate-limited, members can leave a crew,
-- and changing targets re-scores the last week.


-- 1. Profiles: crewmates see only name + avatar, through crew_profiles().
-- Body stats and fcm_token stay readable by the owner alone.
drop policy "profiles: read crewmates" on public.profiles;

create function public.crew_profiles()
returns table (id uuid, display_name text, avatar_url text)
language sql
stable
security definer
set search_path = ''
as $$
  select p.id, p.display_name, p.avatar_url
  from public.profiles p
  join public.crew_members m on m.user_id = p.id
  where m.crew_id = public.my_crew_id()
$$;

revoke execute on function public.crew_profiles() from public, anon;
grant execute on function public.crew_profiles() to authenticated;


-- 2. join_crew: at most 10 wrong codes per user per rolling hour.
-- A wrong code returns null instead of raising, so the failure row commits.
create table public.crew_join_failures (
  user_id uuid not null references auth.users (id) on delete cascade,
  failed_at timestamptz not null default now()
);

create index crew_join_failures_user_idx
  on public.crew_join_failures (user_id, failed_at);

-- No policies: only join_crew() (security definer) touches it.
alter table public.crew_join_failures enable row level security;

create or replace function public.join_crew(p_code text)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := auth.uid();
  target uuid;
begin
  if uid is null then
    raise exception 'Not signed in';
  end if;
  if exists (select 1 from public.crew_members where user_id = uid) then
    raise exception 'You are already in a crew';
  end if;
  delete from public.crew_join_failures
  where user_id = uid and failed_at < now() - interval '1 hour';
  if (select count(*) from public.crew_join_failures where user_id = uid) >= 10 then
    raise exception 'Too many wrong codes. Try again in an hour.';
  end if;
  select c.id into target
  from public.crews c
  where c.invite_code = upper(btrim(coalesce(p_code, '')));
  if target is null then
    insert into public.crew_join_failures (user_id) values (uid);
    return null; -- the app shows "No crew with that code"
  end if;
  insert into public.crew_members (crew_id, user_id) values (target, uid);
  return target;
end;
$$;


-- 3. Leaving. The trigger also covers account deletion (members cascade
-- from auth.users): the longest-standing member inherits ownership, and a
-- crew with nobody left is deleted.
create function public.leave_crew()
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'Not signed in';
  end if;
  delete from public.crew_members where user_id = auth.uid();
  if not found then
    raise exception 'You are not in a crew';
  end if;
end;
$$;

revoke execute on function public.leave_crew() from public, anon;
grant execute on function public.leave_crew() to authenticated;

create function public.crew_members_after_delete()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  heir uuid;
begin
  select user_id into heir
  from public.crew_members
  where crew_id = old.crew_id
  order by joined_at, user_id
  limit 1;
  if heir is null then
    delete from public.crews where id = old.crew_id;
  elsif old.role = 'owner' then
    update public.crew_members set role = 'owner'
    where crew_id = old.crew_id and user_id = heir;
    update public.crews set owner_id = heir where id = old.crew_id;
  end if;
  return null;
end;
$$;

revoke execute on function public.crew_members_after_delete() from public, anon, authenticated;

create trigger crew_members_after_delete
  after delete on public.crew_members
  for each row execute function public.crew_members_after_delete();

-- Crews whose owner deleted their account before this migration.
with heirs as (
  select distinct on (m.crew_id) m.crew_id, m.user_id
  from public.crew_members m
  where not exists (
    select 1 from public.crew_members o
    where o.crew_id = m.crew_id and o.role = 'owner'
  )
  order by m.crew_id, m.joined_at, m.user_id
),
promoted as (
  update public.crew_members m set role = 'owner'
  from heirs h
  where m.crew_id = h.crew_id and m.user_id = h.user_id
  returning m.crew_id, m.user_id
)
update public.crews c set owner_id = p.user_id
from promoted p where c.id = p.crew_id;


-- 4. A target change re-scores the last week, so the board follows the new
-- goal. 8 days covers the leaderboard window across time zones; older days
-- keep the flags they earned.
create function public.profiles_rescore_recent_days()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform public.refresh_daily_summary(new.id, d.log_date)
  from public.daily_summaries d
  where d.user_id = new.id and d.log_date >= current_date - 8;
  return null;
end;
$$;

revoke execute on function public.profiles_rescore_recent_days() from public, anon, authenticated;

create trigger profiles_rescore_recent_days
  after update of kcal_target, protein_g on public.profiles
  for each row
  when (old.kcal_target is distinct from new.kcal_target
        or old.protein_g is distinct from new.protein_g)
  execute function public.profiles_rescore_recent_days();
