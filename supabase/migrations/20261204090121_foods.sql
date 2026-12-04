-- Food catalog (architecture.md §4). Seeded staples, Open Food Facts cache
-- (Step 7) and custom foods share one table; logs snapshot macros, so edits
-- here never rewrite history.
create table public.foods (
  id uuid primary key default gen_random_uuid(),
  name text not null check (length(trim(name)) > 0),
  brand text,
  barcode text unique,
  kcal_100g numeric not null check (kcal_100g >= 0),
  protein_100g numeric not null default 0 check (protein_100g >= 0),
  carbs_100g numeric not null default 0 check (carbs_100g >= 0),
  fat_100g numeric not null default 0 check (fat_100g >= 0),
  servings jsonb not null default '[]'::jsonb
    check (jsonb_typeof(servings) = 'array'), -- [{"label":"1 roti","grams":40}]
  source text not null default 'custom' check (source in ('seed', 'off', 'custom')),
  created_by uuid default auth.uid() references auth.users (id) on delete set null,
  -- shortcut: no FK until `crews` exists in Step 9; add it there.
  crew_id uuid,
  created_at timestamptz not null default now(),
  search tsvector generated always as (
    to_tsvector('simple', coalesce(name, '') || ' ' || coalesce(brand, ''))
  ) stored
);

create index foods_search_idx on public.foods using gin (search);

alter table public.foods enable row level security;

-- Seed and Open Food Facts rows are global; custom foods are the creator's
-- (PRD: "visible to the crew").
-- shortcut: crewmates' custom foods (crew_id = my crew) become readable in Step 9.
create policy "foods: read global and own" on public.foods
  for select to authenticated
  using (
    (crew_id is null and source <> 'custom')
    or created_by = (select auth.uid())
  );

-- Anyone signed in can add foods (custom, or OFF cache in Step 7) as themselves.
-- Seed rows are written by migrations/seed only.
create policy "foods: insert as self" on public.foods
  for insert to authenticated
  with check (created_by = (select auth.uid()) and source in ('custom', 'off'));

create policy "foods: update own custom" on public.foods
  for update to authenticated
  using (created_by = (select auth.uid()) and source = 'custom')
  with check (created_by = (select auth.uid()) and source = 'custom');
