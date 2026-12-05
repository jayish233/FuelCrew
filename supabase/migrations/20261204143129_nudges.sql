-- Nudges (architecture.md §4/§6, CLAUDE.md Step 11). A row is both the
-- rate-limit record and the crew activity line ("Riya nudged Karan").

create table public.nudges (
  id uuid primary key default gen_random_uuid(),
  from_user uuid not null references auth.users (id) on delete cascade,
  to_user uuid not null references auth.users (id) on delete cascade,
  -- Same calendar as the scan limit: the day turns at midnight IST.
  nudge_day date not null default public.scan_day(),
  created_at timestamptz not null default now(),
  check (from_user <> to_user),
  unique (from_user, to_user, nudge_day) -- 1 per friend per day
);

create index nudges_to_user_idx on public.nudges (to_user);

alter table public.nudges enable row level security;

-- Sender, recipient and their crew see it (activity feed). No write
-- policies: rows come only from send_nudge().
create policy "nudges: read own and crew" on public.nudges
  for select to authenticated
  using (
    (select auth.uid()) in (from_user, to_user)
    or (public.is_crewmate(from_user) and public.is_crewmate(to_user))
  );

-- PT4xx codes become that HTTP status in PostgREST, so the send-nudge
-- function can pass the reason straight through.
create function public.send_nudge(p_to uuid)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := auth.uid();
  new_id uuid;
begin
  if uid is null then
    raise exception 'Not signed in' using errcode = 'PT401';
  end if;
  if p_to = uid then
    raise exception 'You can''t nudge yourself' using errcode = 'PT400';
  end if;
  if not public.is_crewmate(p_to) then
    raise exception 'You can only nudge your crewmates' using errcode = 'PT403';
  end if;
  begin
    insert into public.nudges (from_user, to_user) values (uid, p_to)
    returning id into new_id;
  exception when unique_violation then
    raise exception 'You already nudged them today. Try again tomorrow.'
      using errcode = 'PT429';
  end;
  return new_id;
end;
$$;

revoke execute on function public.send_nudge(uuid) from public, anon;
grant execute on function public.send_nudge(uuid) to authenticated;
