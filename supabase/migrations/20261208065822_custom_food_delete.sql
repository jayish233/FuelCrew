-- Users can delete the custom foods they made (edit came with the foods
-- table). Logs keep their kcal/macro snapshot: food_logs.food_id is set null
-- and favorites cascade (both FKs in 20261204090911).
create policy "foods: delete own custom" on public.foods
  for delete to authenticated
  using (created_by = (select auth.uid()) and source = 'custom');
