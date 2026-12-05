-- Crews and sharing (architecture.md §4/§5, CLAUDE.md Step 9).
-- Any signed-in user can create a crew or join one by code; one crew per user.
-- Rows only change through create_crew() / join_crew(), never direct writes.

create table public.crews (
  id uuid primary key default gen_random_uuid(),
  name text not null check (length(btrim(name)) between 1 and 40),
  invite_code text not null unique check (invite_code ~ '^[A-Z2-9]{6}$'),
  -- The crew outlives its creator's account.
  owner_id uuid references auth.users (id) on delete set null,
  created_at timestamptz not null default now()
);

create table public.crew_members (
  crew_id uuid not null references public.crews (id) on delete cascade,
  user_id uuid not null references auth.users (id) on delete cascade,
  role text not null default 'member' check (role in ('owner', 'member')),
  joined_at timestamptz not null default now(),
  primary key (crew_id, user_id),
  unique (user_id) -- one crew per user in v1
);

alter table public.crews enable row level security;
alter table public.crew_members enable row level security;


-- Helpers for RLS. Security definer so policies on crew_members do not
-- recurse into themselves.
create function public.my_crew_id()
returns uuid
language sql
stable
security definer
set search_path = ''
as $$
  select crew_id from public.crew_members where user_id = (select auth.uid())
$$;

create function public.is_crewmate(other uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.crew_members them
    where them.user_id = other and them.crew_id = public.my_crew_id()
  )
$$;

-- Meals (logs, photos) are visible to crewmates only while the owner shares
-- in full; 'summary' users expose no meal rows.
create function public.can_see_meals(owner uuid)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select public.is_crewmate(owner)
    and exists (
      select 1 from public.profiles p where p.id = owner and p.share_mode = 'full'
    )
$$;

revoke execute on function public.my_crew_id() from public, anon;
revoke execute on function public.is_crewmate(uuid) from public, anon;
revoke execute on function public.can_see_meals(uuid) from public, anon;
grant execute on function public.my_crew_id() to authenticated;
grant execute on function public.is_crewmate(uuid) to authenticated;
grant execute on function public.can_see_meals(uuid) to authenticated;


create policy "crews: read own crew" on public.crews
  for select to authenticated using (id = (select public.my_crew_id()));

create policy "crew_members: read own crew" on public.crew_members
  for select to authenticated using (crew_id = (select public.my_crew_id()));


-- 6 characters without look-alikes (no I, O, 0, 1). 256 % 32 = 0, so unbiased.
-- shortcut: join_crew has no attempt limit; ~1e9 codes keeps guessing slow
-- for a few crews. Add a per-user rate limit if crews grow into the thousands.
create function public.new_invite_code()
returns text
language sql
volatile
set search_path = ''
as $$
  select string_agg(
    substr('ABCDEFGHJKLMNPQRSTUVWXYZ23456789', get_byte(r.b, i) % 32 + 1, 1),
    '' order by i
  )
  from (select extensions.gen_random_bytes(6) as b) r, generate_series(0, 5) i
$$;

revoke execute on function public.new_invite_code() from public, anon, authenticated;

create function public.create_crew(p_name text)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  uid uuid := auth.uid();
  clean text := btrim(coalesce(p_name, ''));
  new_id uuid;
begin
  if uid is null then
    raise exception 'Not signed in';
  end if;
  if length(clean) not between 1 and 40 then
    raise exception 'Crew name must be 1 to 40 characters';
  end if;
  if exists (select 1 from public.crew_members where user_id = uid) then
    raise exception 'You are already in a crew';
  end if;
  loop
    begin
      insert into public.crews (name, invite_code, owner_id)
      values (clean, public.new_invite_code(), uid)
      returning id into new_id;
      exit;
    exception when unique_violation then
      -- Code already taken: draw another.
    end;
  end loop;
  insert into public.crew_members (crew_id, user_id, role)
  values (new_id, uid, 'owner');
  return new_id;
end;
$$;

create function public.join_crew(p_code text)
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
  select c.id into target
  from public.crews c
  where c.invite_code = upper(btrim(coalesce(p_code, '')));
  if target is null then
    raise exception 'No crew with that code';
  end if;
  insert into public.crew_members (crew_id, user_id) values (target, uid);
  return target;
end;
$$;

revoke execute on function public.create_crew(text) from public, anon;
revoke execute on function public.join_crew(text) from public, anon;
grant execute on function public.create_crew(text) to authenticated;
grant execute on function public.join_crew(text) to authenticated;


-- Crewmates see each other's names on the Crew screen.
-- shortcut: crewmates can read every profiles column (body stats, fcm_token
-- once Step 13 fills it). Move the token to its own table in Step 13.
create policy "profiles: read crewmates" on public.profiles
  for select to authenticated using (public.is_crewmate(id));

create policy "food_logs: read crewmates sharing full" on public.food_logs
  for select to authenticated using (public.can_see_meals(user_id));

create policy "water_logs: read crewmates sharing full" on public.water_logs
  for select to authenticated using (public.can_see_meals(user_id));

create policy "weight_logs: read crewmates sharing full" on public.weight_logs
  for select to authenticated using (public.can_see_meals(user_id));

-- Folders are `<uid>/…`; the case guards the cast against odd names.
create policy "meal-photos: read crewmates sharing full" on storage.objects
  for select to authenticated
  using (
    bucket_id = 'meal-photos'
    and case
      when (storage.foldername(name))[1] ~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
        then public.can_see_meals(((storage.foldername(name))[1])::uuid)
      else false
    end
  );


-- Custom foods follow their creator: crewmates see them, including ones made
-- before joining. crew_id stays for a future per-crew catalog.
alter table public.foods
  add constraint foods_crew_id_fkey
  foreign key (crew_id) references public.crews (id) on delete set null;

create policy "foods: read crewmates' custom" on public.foods
  for select to authenticated
  using (source = 'custom' and public.is_crewmate(created_by));
