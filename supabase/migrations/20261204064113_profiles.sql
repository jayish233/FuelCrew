-- Profiles: one row per auth user (architecture.md §4).
create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  display_name text,
  avatar_url text,
  sex text,
  birth_year int,
  height_cm numeric,
  activity_level text,
  goal text check (goal in ('lose', 'maintain', 'gain')),
  goal_rate numeric,
  kcal_target int,
  protein_g int,
  carbs_g int,
  fat_g int,
  share_mode text not null default 'full' check (share_mode in ('summary', 'full')),
  unit_system text not null default 'metric',
  fcm_token text,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

-- shortcut: own row only; crewmate reads arrive with is_crewmate() in Step 9.
create policy "profiles: read own" on public.profiles
  for select to authenticated using ((select auth.uid()) = id);

create policy "profiles: insert own" on public.profiles
  for insert to authenticated with check ((select auth.uid()) = id);

create policy "profiles: update own" on public.profiles
  for update to authenticated
  using ((select auth.uid()) = id) with check ((select auth.uid()) = id);

-- Create the profile row on signup. Name comes from Google metadata, else the email prefix.
create function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name, avatar_url)
  values (
    new.id,
    coalesce(
      new.raw_user_meta_data ->> 'full_name',
      new.raw_user_meta_data ->> 'name',
      split_part(new.email, '@', 1)
    ),
    new.raw_user_meta_data ->> 'avatar_url'
  );
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();
