# architecture.md — FuelCrew

## 1. Overview

```
┌──────────────────────── Flutter app (Android / iOS) ────────────────────────┐
│  UI (screens, widgets)                                                       │
│     │  watches                                                               │
│  Riverpod providers (state, controllers)                                     │
│     │  calls                                                                 │
│  Repositories ── local cache (Drift / SQLite) ── offline write queue         │
│     │                                                                        │
│  Data sources: SupabaseClient · OpenFoodFactsApi · ScanApi (→ Edge Fn)       │
└─────────────────────────────────────┬───────────────────────────────────────┘
                                      │ HTTPS
┌──────────────────────────── Supabase ─────────────────────────────────────────┐
│ Auth (Google, magic link) · Postgres + RLS · Storage (avatars) ·              │
│ Edge Functions (send-nudge, scan-food) · pg_cron (streaks, reminders)      │
└──────────────────────────────────────────────────────────────────────────────┘
          │ FCM (push)        │ Gemini API (from Edge Fn only)   │ Open Food Facts API
```

## 2. Tech stack

| Layer | Choice | Why |
|---|---|---|
| Framework | Flutter 3.x, Dart 3 | One codebase for Android + iOS |
| State | `flutter_riverpod` + `riverpod_generator` | Testable, simple async state |
| Routing | `go_router` | Declarative, deep links for invite codes |
| Backend SDK | `supabase_flutter` | Auth, DB, storage, realtime |
| Local DB | `drift` (SQLite) | Offline log + food cache |
| Models | `freezed` + `json_serializable` | Immutable models |
| HTTP | `http` | Open Food Facts (already a transitive dependency of Supabase) |
| Barcode | `mobile_scanner` | Fast, free |
| Camera / image | `image_picker` + `flutter_image_compress` | Capture plate photo, shrink to ~1024 px JPEG before upload |
| Charts | `fl_chart` | Ring & line/bar charts |
| Push | `flutter_local_notifications` (meal reminders, on device); `firebase_messaging` (FCM) for nudges, not added until a Firebase project exists | Reminders & nudges |
| Fonts/Icons | `google_fonts` (Geist), `lucide_icons_flutter` | Matches design.md |

## 3. Folder structure (feature-first)

```
lib/
  main.dart
  app/            router.dart, theme/ (tokens.dart, app_theme.dart), env.dart
  core/           supabase.dart, result.dart, extensions/, widgets/ (shadcn-style UI kit)
  features/
    auth/         data/ domain/ presentation/
    onboarding/
    today/
    food/         (search, barcode, custom food, food detail)
    crew/
    progress/
    profile/
  services/       nutrition_calculator.dart, notifications.dart, sync_queue.dart
supabase/
  migrations/     *.sql
  functions/      send-nudge/, scan-food/
  seed/           indian_foods.sql
test/
```

Each feature: `data/` (repository + DTOs), `domain/` (models, pure logic), `presentation/` (screens, widgets, providers).

## 4. Data model (Postgres)

```sql
profiles (
  id uuid pk references auth.users on delete cascade,
  display_name text, avatar_url text,
  sex text, birth_year int, height_cm numeric, activity_level text,
  goal text check (goal in ('lose','maintain','gain')), goal_rate numeric,
  kcal_target int, protein_g int, carbs_g int, fat_g int,
  share_mode text default 'full' check (share_mode in ('summary','full')),
  unit_system text default 'metric', fcm_token text,
  created_at timestamptz default now()
)

crews (id uuid pk, name text, invite_code text unique, owner_id uuid null on delete, created_at)
crew_members (crew_id uuid, user_id uuid, role text default 'member' ('owner'|'member'), joined_at,
              pk(crew_id,user_id), unique(user_id))   -- one crew per user

foods (
  id uuid pk, name text, brand text, barcode text unique,
  kcal_100g numeric, protein_100g numeric, carbs_100g numeric, fat_100g numeric,
  servings jsonb,          -- [{"label":"1 roti","grams":40}]
  source text,             -- 'seed' | 'off' | 'custom'
  created_by uuid, crew_id uuid null,
  search tsvector generated always as (to_tsvector('simple', coalesce(name,'')||' '||coalesce(brand,''))) stored
)

food_logs (
  id uuid pk, user_id uuid, food_id uuid null,
  log_date date, meal text check (meal in ('breakfast','lunch','snacks','dinner')),
  label text, serving_label text, grams numeric,
  kcal numeric, protein_g numeric, carbs_g numeric, fat_g numeric,   -- snapshot at log time
  source text default 'manual' check (source in ('manual','search','barcode','ai_scan','quick_add')),
  photo_path text null,              -- optional, Storage bucket 'meal-photos'
  created_at timestamptz default now(), client_id uuid unique        -- idempotent offline sync
)

scan_usage (user_id uuid, day date, count int, pk(user_id, day))   -- AI rate limit

favorites (user_id uuid, food_id uuid, pk(user_id, food_id))
weight_logs (id uuid pk, user_id uuid default auth.uid() references auth.users on delete cascade, log_date date, weight_kg numeric check (0 < weight_kg < 500), unique(user_id, log_date))
water_logs (user_id uuid, log_date date, glasses int, pk(user_id, log_date))
daily_summaries (user_id uuid, log_date date, kcal numeric, protein_g numeric, meals_logged int,
                 hit_kcal bool, hit_protein bool, pk(user_id, log_date))   -- maintained by trigger on food_logs
-- hit_kcal: within ±10 % of kcal_target (never rewards eating less); hit_protein: reached protein_g.
-- Consistency score (app, crew/domain/consistency.dart): (days logged + kcal hits + protein hits) / 21, last 7 days.
nudges (id uuid pk, from_user uuid, to_user uuid, nudge_day date default IST today, created_at,
        unique(from_user, to_user, nudge_day))   -- 1 per friend per day; also the activity feed
crew_join_failures (user_id uuid, failed_at timestamptz)   -- wrong invite codes; 10 per rolling hour
```

**Indexes:** `food_logs(user_id, log_date)`, `food_logs(food_id)`, GIN on `foods.search`, `crew_members(user_id)`.

**RPC:** `recent_foods(max_rows)` (security invoker) returns the caller's most recently logged foods for the Recents tab. `crew_profiles()` returns `id, display_name, avatar_url` for the caller's crew (the only way to read a crewmate's profile). `leave_crew()` removes the caller; an after-delete trigger on `crew_members` hands ownership to the longest-standing member or deletes an empty crew (also on account deletion). Changing `kcal_target`/`protein_g` re-scores the last 8 days of `daily_summaries`; older days keep their flags.

**Offline:** Drift mirrors `food_logs` and `water_logs` (`synced` flag); `services/sync_queue.dart` upserts pending rows on `client_id` / `(user_id, log_date)`, then (`sync()`, on sign-in and app resume) pulls the user's own server rows from the last 30 days, so logs from another phone appear. Pulled rows never replace local ones: known `client_id`s are skipped and water only overwrites days with no pending tap. Log deletes are not synced (the app has no delete yet). Favorites are online-only: the star on a food row writes `favorites` directly and reverts with a toast on failure.

**Account deletion:** `delete_my_account()` (security definer, `authenticated` only) deletes the caller's `auth.users` row; every user-owned table must `references auth.users on delete cascade` so rows go with it.

**Macros are snapshotted** into `food_logs` so editing a food never rewrites history.

## 5. Security (RLS)
- `profiles`: read and write own row only. Crewmates see name + avatar through `crew_profiles()`; body stats and `fcm_token` stay private. Helpers `my_crew_id()`, `is_crewmate(uid)`, `can_see_meals(uid)` are security definer so policies do not recurse.
- `food_logs`, `weight_logs`, `water_logs`: write own; read own + crewmates' when their `share_mode = 'full'` (the default).
- Storage `meal-photos`: path `uid/…`; write own folder; read own + crewmates (same rule).
- `daily_summaries`: read own + crewmates (powers leaderboard without exposing meals).
- `foods`: read global rows (`seed`/`off`, `crew_id is null`), own custom foods, and crewmates' custom foods (`is_crewmate(created_by)`; `crew_id` is unused); insert by authenticated as self (`custom`/`off` only); update own custom foods.
- `crews`/`crew_members`: create only via `create_crew(name)`, join only via `join_crew(code)`, leave only via `leave_crew()` (all security definer; any authenticated user; create/join fail if the caller is already in a crew). A wrong code returns `null` and is recorded in `crew_join_failures` (RLS on, no policies); the 11th wrong code within an hour raises.
- `nudges`: read by sender, recipient and both-in-my-crew; insert only through `send_nudge()`.
- Secrets (`GEMINI_API_KEY`, `FCM_SERVICE_ACCOUNT`) set with `supabase secrets set` — only in Edge Function env, never in the app or git.

## 6. Key flows

**Log food (offline-first)**
1. User picks food + grams → repository computes macros → writes to Drift with `client_id` → UI updates instantly.
2. `SyncQueue` upserts to `food_logs` on `client_id` when online.
3. Trigger updates `daily_summaries` → the Crew board picks it up on its next load or pull-to-refresh (Realtime not wired yet).

**Search**
1. Query local Drift cache + Supabase `foods` full-text (`websearch_to_tsquery`) in parallel.
2. If < 5 results, query Open Food Facts search API; tapped results get inserted into `foods` (source `off`).

**Barcode** — `mobile_scanner` → `foods` by barcode → else OFF `/api/v2/product/{code}` → cache.

**AI photo scan**
1. App resizes the photo (1024 px JPEG via `image_picker`) → `functions.invoke('scan-food')` with JSON `{image: base64, mime}` and the user JWT.
2. Function verifies JWT, takes a scan via `take_scan()` (service role only; 30/day, day = Asia/Kolkata; 429 past the limit; `refund_scan()` if Gemini fails), calls Gemini with the image + a strict `responseSchema` (`responseMimeType: application/json`). Model from env `GEMINI_MODEL` (`gemini-3.5-flash`).
3. Returns `{items: [{name, grams, kcal, protein_g, carbs_g, fat_g, confidence, food_id}], scans_left}` (whole-portion values, at most 15 items); an exact case-insensitive name match in `foods` replaces the macros with ours and sets `food_id`.
4. App shows the review sheet; user edits → items logged with `source = 'ai_scan'` to the meal the sheet was opened for. If "Attach photo" is on, the photo is uploaded to `meal-photos/<uid>/<uuid>.jpg` first and its path set on each log's `photo_path`.

**Nudge** — app calls Edge Function `send-nudge` `{to}` → function calls `send_nudge(to)` as the user (crewmate check; the unique row enforces the daily limit, `PT429` → HTTP 429) → if `FCM_SERVICE_ACCOUNT` is set and the recipient has `fcm_token`, sends an FCM HTTP v1 push. A failed push keeps the nudge.

**Streaks & reminders** — streaks are computed in the app from logged days (Today from Drift, the Crew board from crewmates' `daily_summaries`, one year back); meal reminders scheduled locally on device (`services/notifications.dart`, `flutter_local_notifications`, daily at local time, no backend; FCM is not wired until a Firebase project exists).

**Progress** — `SupabaseProgressRepository` reads the user's own `daily_summaries` (from the range start, up to a year for All), `weight_logs` (6 extra days for the 7-day average) and `profiles.kcal_target`; `buildProgress()` (`progress/domain/progress_builder.dart`, pure, tested) makes the stat tiles, bars (Week daily, Month weekly averages, All monthly averages) and the weight line. Today is excluded from averages and adherence. "Log weight" upserts today's `weight_logs` row.

**Crew activity feed** — the last 7 days of crew nudges plus one line per person-day that hit a goal (`daily_summaries.hit_*`), newest first, at most 20 (`crewFeed()` in `crew/domain/consistency.dart`).

## 7. Nutrition logic (`services/nutrition_calculator.dart`, pure & unit-tested)
- BMR (Mifflin–St Jeor): men `10w + 6.25h − 5a + 5`, women `… − 161`.
- TDEE = BMR × {1.2, 1.375, 1.55, 1.725, 1.9}.
- Goal: lose −20 % of TDEE (at most −1000 kcal), gain +300.
- Protein 1.8 g/kg, fat 25 % kcal, carbs remainder. Floor: never below BMR without a warning.

## 8. Environments & config
- `.env` / `--dart-define`: `SUPABASE_URL`, `SUPABASE_ANON_KEY`.
- Supabase CLI for local dev (`supabase start`), migrations in git.
- One Supabase project (free tier) for prod; local Docker for dev.

## 9. Testing
- Unit: nutrition calculator, serving conversions, sync queue.
- Widget: Today screen, Add food sheet, ring/bars.
- DB: RLS policy tests with `supabase test db` (pgTAP).

## 10. Release
- Android: signed APK / internal testing track on Play Console, or share APK directly.
- iOS: TestFlight from day one (requires Apple Developer account); camera + photo permission strings in `Info.plist`.
- CI (optional): GitHub Actions — `flutter analyze`, `flutter test`, build APK.
