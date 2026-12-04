-- AI scan rate limit (architecture.md §4/§6) and optional meal photos (§5).

create table public.scan_usage (
  user_id uuid not null references auth.users (id) on delete cascade,
  day date not null,
  count int not null default 0 check (count >= 0),
  primary key (user_id, day)
);

alter table public.scan_usage enable row level security;

-- Users may see their own usage; only the scan-food function (service role,
-- via the functions below) changes it, so nobody can reset their own limit.
create policy "scan_usage: read own" on public.scan_usage
  for select to authenticated using ((select auth.uid()) = user_id);

-- The crew is in India: the daily allowance resets at midnight IST.
create function public.scan_day()
returns date
language sql
stable
set search_path = ''
as $$ select (now() at time zone 'Asia/Kolkata')::date $$;

-- Atomically takes one scan if the user is under p_limit today.
-- Returns the new count, or null when the limit is already reached.
create function public.take_scan(p_user uuid, p_limit int)
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  used int;
begin
  insert into public.scan_usage as su (user_id, day, count)
  values (p_user, public.scan_day(), 1)
  on conflict (user_id, day) do update
    set count = su.count + 1
    where su.count < p_limit
  returning su.count into used;
  return used; -- null when the where clause blocked the update
end;
$$;

-- Gives a scan back when Gemini fails, so outages do not burn the allowance.
create function public.refund_scan(p_user uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  update public.scan_usage
  set count = greatest(count - 1, 0)
  where user_id = p_user and day = public.scan_day();
$$;

revoke execute on function public.take_scan(uuid, int) from public, anon, authenticated;
revoke execute on function public.refund_scan(uuid) from public, anon, authenticated;
grant execute on function public.take_scan(uuid, int) to service_role;
grant execute on function public.refund_scan(uuid) to service_role;


-- Meal photos: private bucket, one folder per user (`<uid>/<file>`).
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('meal-photos', 'meal-photos', false, 5242880, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do nothing;

-- shortcut: own folder only; crewmate reads (share_mode = 'full') arrive in Step 9.
create policy "meal-photos: read own" on storage.objects
  for select to authenticated
  using (bucket_id = 'meal-photos' and (storage.foldername(name))[1] = (select auth.uid())::text);

create policy "meal-photos: upload own" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'meal-photos' and (storage.foldername(name))[1] = (select auth.uid())::text);

create policy "meal-photos: delete own" on storage.objects
  for delete to authenticated
  using (bucket_id = 'meal-photos' and (storage.foldername(name))[1] = (select auth.uid())::text);
