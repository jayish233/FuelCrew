-- First batch of Indian staples. Values are per 100 g, cooked/as eaten,
-- rounded reference approximations (IFCT/USDA-style), not lab data.
-- Loaded by `supabase db reset` via [db.seed] in config.toml.
insert into public.foods
  (name, kcal_100g, protein_100g, carbs_100g, fat_100g, servings, source)
values
  -- Breakfast
  ('Masala oats',        124,  6,   20,   2,   '[{"label":"1 bowl","grams":250}]', 'seed'),
  ('Poha',               130,  2.5, 23,   3.2, '[{"label":"1 plate","grams":180}]', 'seed'),
  ('Upma',               140,  3.5, 20,   5,   '[{"label":"1 bowl","grams":200}]', 'seed'),
  ('Idli',               135,  4.5, 28,   0.5, '[{"label":"1 idli","grams":40},{"label":"3 idlis","grams":120}]', 'seed'),
  ('Plain dosa',         168,  4,   27,   5,   '[{"label":"1 dosa","grams":80}]', 'seed'),
  ('Masala dosa',        190,  4,   28,   7,   '[{"label":"1 dosa","grams":160}]', 'seed'),
  ('Aloo paratha',       260,  6,   36,   10,  '[{"label":"1 paratha","grams":120}]', 'seed'),
  ('Plain paratha',      326,  7,   45,   13,  '[{"label":"1 paratha","grams":80}]', 'seed'),
  ('Brown bread',        250,  9,   43,   3.5, '[{"label":"1 slice","grams":30},{"label":"2 slices","grams":60}]', 'seed'),

  -- Eggs, paneer, dairy
  ('Boiled eggs',        155,  13,  1.1,  11,  '[{"label":"1 egg","grams":50},{"label":"2 eggs","grams":100}]', 'seed'),
  ('Egg bhurji',         185,  12,  3,    14,  '[{"label":"2 eggs","grams":120},{"label":"1 plate","grams":180}]', 'seed'),
  ('Paneer',             265,  18,  3.6,  20,  '[{"label":"50 g","grams":50},{"label":"100 g","grams":100}]', 'seed'),
  ('Paneer bhurji',      260,  14,  5,    20,  '[{"label":"150 g","grams":150},{"label":"1 katori","grams":180},{"label":"1 plate","grams":250}]', 'seed'),
  ('Paneer tikka',       230,  18,  6,    15,  '[{"label":"6 pcs","grams":150},{"label":"1 plate","grams":200}]', 'seed'),
  ('Palak paneer',       165,  8,   7,    12,  '[{"label":"1 katori","grams":180},{"label":"1 bowl","grams":250}]', 'seed'),
  ('Paneer butter masala', 210, 8,  8,    16,  '[{"label":"1 katori","grams":180},{"label":"1 bowl","grams":250}]', 'seed'),
  ('Curd (dahi)',        61,   3.5, 4.7,  3.3, '[{"label":"1 katori","grams":150}]', 'seed'),
  ('Raita',              60,   3,   5,    3,   '[{"label":"1 katori","grams":100}]', 'seed'),
  ('Milk (toned)',       58,   3.1, 4.7,  3,   '[{"label":"1 glass","grams":250}]', 'seed'),
  ('Masala chai',        55,   1.6, 8,    1.8, '[{"label":"1 cup","grams":150}]', 'seed'),
  ('Ghee',               900,  0,   0,    100, '[{"label":"1 tsp","grams":5},{"label":"1 tbsp","grams":14}]', 'seed'),

  -- Breads & rice
  ('Roti',               297,  10,  50,   6,   '[{"label":"1 roti","grams":40},{"label":"2 rotis","grams":80},{"label":"3 pcs","grams":120}]', 'seed'),
  ('Steamed rice',       130,  2.7, 28,   0.3, '[{"label":"1 katori","grams":150},{"label":"1 plate","grams":250}]', 'seed'),
  ('Jeera rice',         165,  3,   30,   3.5, '[{"label":"1 katori","grams":150},{"label":"1 plate","grams":250}]', 'seed'),
  ('Veg pulao',          150,  3.5, 25,   4,   '[{"label":"1 katori","grams":150},{"label":"1 plate","grams":250}]', 'seed'),
  ('Khichdi',            120,  4.5, 20,   2.5, '[{"label":"1 bowl","grams":250}]', 'seed'),
  ('Chicken biryani',    180,  9.6, 22,   5.6, '[{"label":"1 plate","grams":300}]', 'seed'),
  ('Veg biryani',        160,  3.5, 25,   5,   '[{"label":"1 plate","grams":300}]', 'seed'),

  -- Dals & curries
  ('Dal tadka',          116,  6,   15,   3.5, '[{"label":"1 katori","grams":150},{"label":"1 bowl","grams":250}]', 'seed'),
  ('Moong dal',          105,  7,   15,   2,   '[{"label":"1 katori","grams":150},{"label":"1 bowl","grams":250}]', 'seed'),
  ('Dal makhani',        165,  6,   15,   9,   '[{"label":"1 katori","grams":150},{"label":"1 bowl","grams":250}]', 'seed'),
  ('Rajma',              140,  7,   18,   4.5, '[{"label":"1 katori","grams":150},{"label":"1 bowl","grams":250}]', 'seed'),
  ('Chole',              165,  7,   20,   6.5, '[{"label":"1 katori","grams":150},{"label":"1 bowl","grams":250}]', 'seed'),
  ('Sambar',             75,   3.5, 10,   2.5, '[{"label":"1 bowl","grams":200}]', 'seed'),
  ('Aloo gobi',          95,   2.5, 11,   5,   '[{"label":"1 katori","grams":150}]', 'seed'),
  ('Bhindi masala',      110,  2.5, 9,    7.5, '[{"label":"1 katori","grams":150}]', 'seed'),
  ('Mixed veg sabzi',    95,   2.5, 10,   5,   '[{"label":"1 katori","grams":150}]', 'seed'),

  -- Chicken & fish
  ('Chicken curry',      145,  14,  4,    8,   '[{"label":"1 katori","grams":180},{"label":"1 bowl","grams":250}]', 'seed'),
  ('Butter chicken',     160,  13,  5,    10,  '[{"label":"1 katori","grams":180},{"label":"1 bowl","grams":250}]', 'seed'),
  ('Tandoori chicken',   165,  25,  3,    6,   '[{"label":"1 leg piece","grams":150},{"label":"half","grams":300}]', 'seed'),
  ('Grilled chicken breast', 165, 31, 0,  3.6, '[{"label":"100 g","grams":100},{"label":"1 breast","grams":170}]', 'seed'),
  ('Fish curry',         125,  14,  4,    6,   '[{"label":"1 katori","grams":180}]', 'seed'),

  -- Snacks & fruit
  ('Samosa',             262,  5,   32,   13,  '[{"label":"1 samosa","grams":80}]', 'seed'),
  ('Roasted peanuts',    585,  24,  21,   50,  '[{"label":"1 handful","grams":30}]', 'seed'),
  ('Banana',             89,   1.1, 23,   0.3, '[{"label":"1 medium","grams":118}]', 'seed'),
  ('Apple',              52,   0.3, 14,   0.2, '[{"label":"1 medium","grams":180}]', 'seed');
