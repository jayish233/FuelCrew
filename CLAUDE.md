# CLAUDE.md — FuelCrew

Private calorie & macro tracker for a friend group. Flutter (Android + iOS, both at launch) + Supabase. v1 logging: search, barcode, AI photo scan (Gemini via Edge Function).
Read these before any change: `PRD.md` (what), `architecture.md` (how), `design.md` (look & feel).

## Commands
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed / riverpod / drift codegen
flutter analyze
flutter test
flutter run --dart-define-from-file=.env.json         # hosted Supabase (cloud)
flutter run --dart-define-from-file=.env.local.json   # local Docker stack
supabase start                    # local backend (Docker)
supabase db reset                 # apply migrations + seed
supabase migration new <name>
supabase functions serve
```

## Stack rules
- State: **Riverpod** with `@riverpod` codegen. No `setState` outside tiny local UI state. No Provider/Bloc/GetX.
- Routing: **go_router** only, routes defined in `lib/app/router.dart`.
- Models: **freezed** + `json_serializable`. Never hand-write `copyWith`/`==`.
- Backend access only through repositories in `features/*/data/`. Widgets never call `Supabase.instance` directly.
- Local persistence: **drift**. Every write to `food_logs` must carry a `client_id` (UUID v4) for idempotent sync.
- Nutrition math lives only in `services/nutrition_calculator.dart` and must be unit-tested.

## Folder layout
Feature-first: `lib/features/<feature>/{data,domain,presentation}`. Shared UI kit in `lib/core/widgets/` (shadcn-style: `AppButton`, `AppCard`, `AppInput`, `AppBadge`, `MacroBar`, `CalorieRing`, `AppTabs`).

## Design rules (see design.md)
- Use tokens from `lib/app/theme/tokens.dart` — **never hard-code colors, radii or font sizes** in widgets.
- Dark-first, zinc neutrals, 1 px borders, no drop shadows. Lime `accent` only for progress + primary log action.
- Over-goal = `warning` (amber), never red. Red only for destructive actions.
- Numbers use Geist Mono with tabular figures.
- Icons: Lucide only.
- Min touch target 44 px; animations must respect `MediaQuery.disableAnimations`.

## Database rules
- All schema changes via `supabase/migrations/*.sql` — never edit the remote DB by hand.
- Every new table **must** enable RLS and ship policies in the same migration.
- Crew sharing default is `share_mode = 'full'`: crewmates can read each other's `food_logs` and meal photos. Respect `summary` for users who switch.
- Snapshot kcal/macros into `food_logs` at log time.
- Secrets (`GEMINI_API_KEY`, FCM) only in Edge Function env via `supabase secrets set`. The app ships only the anon key. Never commit keys; never put them in `.env.json`.
- Gemini model comes from env `GEMINI_MODEL`; don't hard-code a model ID.
- AI scan results are never auto-logged — always show the editable review sheet.

## Product guardrails
- Leaderboards rank **consistency**, never lowest calories or most weight lost.
- Warn (gently) if a user's intake is below BMR for 3+ days; never celebrate it.
- No analytics/tracking SDKs.

## Code style
- `flutter_lints` + `very_good_analysis`; zero analyzer warnings before commit.
- Small widgets (< 150 lines); extract when larger.
- Async errors surface as a `Result`/`AsyncValue` error state, shown with a toast — never silently swallowed.
- Write tests alongside features: unit for logic, widget for screens.

## Workflow for Claude
1. Read the relevant section of PRD/architecture/design first.
2. Do **one** numbered step from "Backend steps" below, then stop. Do not start the next step in the same session.
3. Propose a short plan before editing anything that touches more than 3 files.
4. Run `flutter analyze` and `flutter test` before saying a step is done. For schema steps, also run `supabase db reset` when Docker is available.
5. Update these docs if behavior or schema changes. At the end of the step, check that step's box and write one line under it saying what landed.

## Frontend status (Cursor, 4 Dec 2026)

The Flutter UI is in place and runs on **in-memory fixtures**. There is no Supabase client, Drift database, Edge Function, or `.env.json`. Launch with:

```bash
flutter run
```

Without defines the app opens on **Today** (Jayish, 12-day streak, 780 kcal left, the PDF meal list) and sign-in is not a gate. With `--dart-define-from-file=.env.json` (local: `http://127.0.0.1:56321`), signed-out users land on `/sign-in`.

Screens, all on the design tokens in `lib/app/theme/`:

| Route | Screen |
|---|---|
| `/today` | Today: ring, macros, water, meals, date switcher (arrows move to earlier days; adding food, water and repeat-meal land on the shown day, "Back to today" returns; rolls over at midnight on resume). Tap a meal row to edit it (name, serving, kcal, macros) or delete it (asks first). FAB and meal actions open the add-food sheet. With `.env.json`: the real day from Drift, synced to Supabase. An amber note appears after 3 logged days under BMR. |
| `/progress` | Week / Month / All charts. With `.env.json`: the user's `daily_summaries` and `weight_logs` (pull to refresh), plus "Log weight" on the Weight card. Fixture series otherwise. |
| `/crew` | Gym Bros, invite `K7Q2XP`, consistency ranks, nudge toast. With `.env.json`: the real crew from Supabase ranked by weekly consistency (pull to refresh), Nudge for crewmates who haven't logged today (1/day), activity = recent crew nudges; users without one see Create crew / Join with code. |
| `/profile` | Targets, theme, privacy toggle, meal reminders (local notifications on this device), replay onboarding, sign-out, delete account (Supabase when `.env.json` is set; fixtures otherwise). |
| `/onboarding` | Five steps. Targets come from `services/nutrition_calculator.dart` and update the profile. |
| `/sign-in` | Google + magic link layout. Both call `AuthRepository` and toast the failure. |
| `/scan?meal=` | AI photo scan: take or pick a photo, Gemini fills the editable review, "Log all to <meal>" writes `source: ai_scan` logs. Never auto-logs. Opened from the camera icon on the add-food sheet. Fixture plate without `.env.json`. |

Shared widgets live in `lib/core/widgets/`. Icons are `lucide_icons_flutter` (the older `lucide_icons` package subclasses `IconData`, which is final on this Flutter SDK).

## Backend steps (Claude Code)

Do these in order. **One step per session.** When the step's "Done when" checks pass, stop and tell Jayish what is ready to try. Leave every later step untouched.

Rules for every step:

- Keep the existing screens and widgets. Swap the fixture inside the repository provider named in that step.
- Widgets never call `Supabase.instance`. Repositories return `Result` from `lib/core/result.dart`.
- Domain models stay the freezed types in `lib/features/*/domain/`. Add fields there if the table needs them, then run codegen.
- `FoodLog.clientId` is a UUID v4 from `lib/core/ids.dart`. Every `food_logs` write upserts on that id.
- Schema changes go in a new file under `supabase/migrations/`. Enable RLS and add policies in that same file.
- Secrets stay in Edge Function env. The app only receives `SUPABASE_URL` and `SUPABASE_ANON_KEY` through `.env.json`, which is gitignored.

### Step 1 — Supabase project shell

- [x] Add `supabase/config.toml` via the CLI. Add `supabase_flutter` and `lib/app/env.dart`.
- [x] Initialize the client in `main.dart` only when both defines are present. If they are missing, keep booting on fixtures so `flutter run` still works.
- [x] Add `.env.json.example` with empty `SUPABASE_URL` and `SUPABASE_ANON_KEY`. Do not commit a real `.env.json`.

Landed (4 Dec 2026): `supabase init` config, `supabase_flutter ^2.18.3`, `Env.hasSupabase` gate in `main.dart` (passes the anon key as `publishableKey`, the SDK's new name), `.env.json` added to `.gitignore`.

Done when: `flutter analyze` and `flutter test` pass, and `flutter run` still opens Today with the fixture day.

Do not add tables, auth screens, or Drift yet.

### Step 2 — Profiles table

- [x] One migration: `profiles` as in `architecture.md` §4, plus the auth trigger that inserts a row on signup. RLS: read own row and crewmates later can wait; for this step, read/write own row only.
- [x] Leave the app on `FixtureProfileRepository`.

Landed (4 Dec 2026): `20261204064113_profiles.sql` with select/insert/update-own policies and `handle_new_user()` (name from Google metadata, else email prefix). Local stack uses ports 563xx (API `http://127.0.0.1:56321`, Studio `:56323`) because other local Supabase projects hold 543xx/553xx.

Done when: `supabase db reset` applies the migration, and a SQL check shows RLS is on.

Do not build crews, foods, or logs yet.

### Step 3 — Auth

- [x] Implement `AuthRepository` in `lib/features/auth/data/auth_repository.dart` with Google and email magic link. Keep the provider name `authRepositoryProvider`.
- [x] In `lib/app/router.dart`, send signed-out users to `/sign-in` and signed-in users with no body stats to `/onboarding`.
- [x] `Failure` messages still surface through the existing toast on `SignInScreen`.

Landed (4 Dec 2026): `SupabaseAuthRepository` (magic link + Google OAuth, redirect `fuelcrew://login-callback`), `SessionController` + `appRouterProvider` with `sessionRedirect()` (tested in `test/session_test.dart`). Sign-out moved to `AuthRepository` (covers Step 4's sign-out line). Onboarding completion is in-memory until Step 4. Google is enabled locally; its client ID/secret live in `supabase/.env` (gitignored, Web-application OAuth client with redirect `http://127.0.0.1:56321/auth/v1/callback`). Magic link verified against the local API; in-app tap-through on a simulator still to do.

Done when: a magic-link or Google sign-in on the local project reaches onboarding, and sign-out returns to `/sign-in`.

Do not persist profile edits to Postgres yet.

### Step 4 — Profile read and write

- [x] Replace `FixtureProfileRepository` behind `profileRepositoryProvider`.
- [x] Onboarding "Start logging" upserts the profile targets. The privacy toggle writes `share_mode`.
- [x] Delete account calls a SQL function that removes the user's rows and the auth user. Sign-out uses the Supabase session.

Landed (4 Dec 2026): `SupabaseProfileRepository` + async `ProfileController` (reloads only on sign-in/sign-out; `ProfileBuilder` shows spinner/retry). Migration `20261204081959` adds a minimal `weight_logs` (onboarding writes today's weight; Profile shows the latest) and `delete_my_account()` (rows cascade from `auth.users`; anon cannot call it). Delete asks for confirmation. Privacy toggle reverts with a toast on failure. Verified via `db reset` + API calls as real users, including RLS isolation.

Done when: finishing onboarding survives an app restart, and Profile shows the saved targets.

### Step 5 — Foods table and search

- [x] Migration: `foods` (including the generated `search` column) and RLS from `architecture.md` §5. Seed `supabase/seed/indian_foods.sql` with a first batch of Indian staples, including the fixture foods the Today screen already names.
- [x] `foodRepositoryProvider` searches Supabase full-text. Recents and favorites can stay local until Step 6.
- [x] The add-food sheet stays as it is. It already calls `FoodRepository.search`.

Landed (4 Dec 2026): `20261204090121_foods.sql` (GIN on `search`; seed/off rows global, custom rows creator-only until Step 9) and 46 seeded staples (approximate values, kcal ≈ 4P+4C+9F). `SupabaseFoodRepository.search` uses prefix FTS via `prefixTsQuery()` (letters/digits only), A–Z, limit 50; Recents/Favorites tabs and the scan sample still come from fixtures. Search is async: the sheet starts empty, only the newest response applies, failures toast. Verified via API as real users.

Done when: clearing the search box lists seeded foods, and typing "paneer" filters them.

Do not call Open Food Facts or the barcode scanner yet.

### Step 6 — Logging, water, and offline sync

- [x] Migration: `food_logs`, `water_logs`, `favorites`. Snapshot kcal and macros on the log row. Unique `client_id`.
- [x] Add Drift for those tables and a sync queue in `lib/services/sync_queue.dart`. Writes go to Drift first with a `client_id`, then upsert to Supabase.
- [x] Replace `FixtureTodayRepository` behind `todayRepositoryProvider`. Water glasses write `water_logs`.
- [x] Today still computes the ring from the logs it is given. Do not move nutrition math out of `nutrition_calculator.dart`.

Landed (4 Dec 2026): migration `20261204090911` (+ `serving_label`, `recent_foods()` RPC; all three tables cascade from `auth.users`). Drift (`lib/services/local_db.dart`) mirrors `food_logs` and `water_logs` with a `synced` flag; `SyncQueue` upserts pending rows for the signed-in user after each write, on app resume, on sign-in, and on a 30 s→5 min retry timer. `LocalTodayRepository` streams the day from Drift (real date, streak from logged days). Recents/Favorites tabs read Supabase. Favorites are online-only (not in Drift). The favorite toggle and pulling logs from other devices landed with the gap fixes (5 Dec 2026). Verified with Drift-backed tests (offline→online, no duplicates, water race, per-user) and API calls as real users.

Done when: adding paneer bhurji updates Today immediately, the row is still there after restart, and airplane mode queues the upsert until the network returns.

### Step 7 — Open Food Facts and barcode

- [x] Search falls through to Open Food Facts when Supabase returns fewer than 5 hits. A tapped result is inserted into `foods` with `source = 'off'`.
- [x] The scan icon on the add-food sheet opens `mobile_scanner`, looks up `foods` by barcode, then Open Food Facts, then caches the product.
- [x] The AI review route stays on fixtures until Step 8. Point the barcode action at the scanner, and leave the lightning bolt as quick-add.

Landed (4 Dec 2026): `food/data/open_food_facts.dart` (search via `search.openfoodfacts.org`, product via `/api/v2/product/{code}`, generic User-Agent, `http` package rather than `dio`; kcal falls back to kJ and to "prepared" values). Fallback runs only for queries of 3+ chars with < 5 own hits, 400 ms after typing stops, cached per session; OFF failures toast only when nothing matched. `/barcode` route (`BarcodeScannerScreen`, EAN/UPC, plus typed entry for no-camera/simulator). Barcode-found logs use `source = 'barcode'`. Verified end-to-end against local Supabase + live OFF (first scan from OFF, second hits the local row with no OFF call). **The AI review screen has no entry point until Step 8** (the sheet's scan icon is now the barcode scanner); Step 8 must add one.

Done when: a known barcode resolves to a food and the next scan of that code hits the local `foods` row.

### Step 8 — AI photo scan

- [x] Edge Function `supabase/functions/scan-food`: verify the JWT, enforce 30 scans/user/day in `scan_usage`, call Gemini with `GEMINI_MODEL`, return the JSON list from `architecture.md` §6.
- [x] The app compresses the photo, posts it to that function, and fills the existing review sheet. Logging still happens only from "Log all to Dinner", with `source = 'ai_scan'`.
- [x] Give the AI scan an entry point again (the add-food sheet's scan icon became the barcode scanner in Step 7), e.g. a camera icon next to it.
- [x] Store the photo only if the user attaches it. Path `uid/…` in the `meal-photos` bucket, with the RLS from `architecture.md` §5.

Landed (4 Dec 2026): migration `20261204094052` (`scan_usage` read-own RLS; `take_scan`/`refund_scan` callable only by the service role; limit resets at midnight IST; private `meal-photos` bucket, own-folder read/upload/delete, crewmate read waits for Step 9). `scan-food` takes JSON `{image: base64, mime}` (not multipart), returns 429 past 30/day, refunds the scan if Gemini fails, and swaps in our `foods` per-100 g values on an exact name match (`food_id` set); pure helpers tested with `deno test`. App: `image_picker` (camera or library, resized to 1024 px JPEG on the phone), `ScanController`/`ScanState`, "Log all to <meal>" uses the meal the sheet was opened for, attach-photo toggle (off by default; a failed upload logs without the photo and says so). `FoodLog.photoPath` + Drift schema v2 (`photo_path` column, migration tested). Verified live with a real thali photo through the Dart repository (7 rows, 4 matched), upload isolation between users, 401/429, and zero logs before the button. Run `supabase functions serve --env-file supabase/functions/.env` locally; hosted needs `supabase secrets set GEMINI_API_KEY=… GEMINI_MODEL=…` and `supabase functions deploy scan-food`. Fix (5 Dec 2026): Gemini 3.5 Flash's default thinking made scans take 12–35 s and often hit the 45 s timeout ("Couldn't read that photo"); the request now sends `thinkingLevel: "low"` (~4–8 s). A Gemini 2.x model in `GEMINI_MODEL` would reject that field. Then the key hit Google's free tier (20 requests/day per model for `gemini-3.5-flash`, shared by the whole crew), so `GEMINI_MODEL` is now `gemini-3.5-flash-lite` (~4 s, good thali results), and a Gemini 429 returns 503 "AI scan is over its Gemini quota". Real fix for 30 scans/user/day: enable billing on the Gemini key.

Done when: a plate photo produces editable rows, a denied over-limit scan shows an error toast, and nothing is logged before the button press.

### Step 9 — Crew, invite code, and sharing

- [x] Migration: `crews`, `crew_members`, and `join_crew(code)` as a security-definer RPC. RLS so a member reads crewmates.
- [x] Any signed-in user can create a crew: `create_crew(name)` security-definer RPC makes the caller the owner and returns a fresh 6-character code. No admin allowlist and no member cap. One crew per user still holds, so creating or joining fails while the caller is already in one.
- [x] Crew screen gets a no-crew state with "Create crew" (name) and "Join with code" on the existing UI kit. Failures toast.
- [x] Extend food-log and meal-photo policies: crewmates can read when `share_mode = 'full'`. `summary` exposes no meal rows.
- [x] Add the `foods.crew_id` FK to `crews` and extend the `foods` read policy so crewmates see each other's custom foods.
- [x] Replace `FixtureCrewRepository` behind `crewRepositoryProvider` for the crew name, code, and member list. Copying the code can stay on-device.
- [x] Nudge and the activity feed stay as toasts and fixtures until Step 10 and Step 11.

Landed (4 Dec 2026): migration `20261204141157_crews.sql`. `crews`/`crew_members` (`unique(user_id)` = one crew per user; members cascade from `auth.users`, `crews.owner_id` is set null so the crew outlives its creator). No insert/update policies: rows change only through `create_crew(name)` (trimmed, 1–40 chars, caller becomes `owner`) and `join_crew(code)` (case- and space-insensitive), both refusing with "You are already in a crew". Codes are 6 chars from `A–Z2–9` minus I/O, drawn from `gen_random_bytes`. RLS helpers `my_crew_id()`, `is_crewmate(uid)`, `can_see_meals(uid)` (crewmate + `share_mode = 'full'`). Crewmates read profiles, plus `food_logs`, `water_logs`, `weight_logs` and `meal-photos` only when the owner shares in full. Custom foods are visible via `is_crewmate(created_by)` (covers foods made before joining); `foods.crew_id` has its FK but stays unused. App: async `CrewRepository` (`load` → null when no crew, `createCrew`, `joinCrew`), `SupabaseCrewRepository`, `CrewController` (reloads on sign-in/out), `CrewSetup` no-crew card, `initialsOf()`. Members rank by join order with no score until Step 10, and the activity feed is still the fixture list. Verified with 28 API checks as four real users (create, join, refusals, outsider isolation, `summary` hides meals and photos, owner account deletion keeps the crew) and the Dart repository against the local stack. Known gaps (closed 5 Dec 2026, see "Gap fixes" below): crewmates could read every `profiles` column; `join_crew` had no attempt limit; no leave or switch crew.

Done when: any fresh account can create its own crew, a second account joins with the 6-character code and sees the crew, and a `summary` user does not leak meal lines.

### Step 10 — Daily summaries and the leaderboard

- [x] Migration: `daily_summaries`, maintained by a trigger on `food_logs`. Rank by days logged and goals hit, never by lowest calories or weight lost.
- [x] Crew screen reads that ranking through `crewRepositoryProvider`.
- [x] If intake is under BMR for 3 or more days, show the existing warning style (amber, not red). Do not celebrate it.

Landed (4 Dec 2026): migration `20261204142407_daily_summaries.sql`: one row per user-day with logs (kcal, protein, distinct meals, `hit_kcal` = within ±10 % of `kcal_target` so eating less never counts, `hit_protein` = reached target), kept by an after-row trigger on `food_logs` (insert/update/delete, moved days recompute both), backfilled, read-only to own + crewmates whatever `share_mode`. `crew/domain/consistency.dart`: score = (days logged + kcal hits + protein hits) / 21 over the last 7 days including today; ties → more days logged → join order. `SupabaseCrewRepository.load` ranks with it; pull-to-refresh reloads the board (no Realtime yet). BMR warning: `bmrFor()` / `underBmrStreak()` in `nutrition_calculator.dart`, `UserProfile.bmr` (from sex, birth year, height, latest weight), `TodayData.recentDaysKcal` from Drift (3 finished days before today), amber `LowIntakeNote` on Today only when all 3 were logged and under BMR. Verified: 15 API checks on the trigger/RLS (incl. account deletion with logs) and a live 3-person board through the Dart repository (5 days on target outranks 6 days well under). Gaps (closed 5 Dec 2026 except the synced-logs one, which is by design): target edits did not rewrite past `hit_*` flags; the board only counts synced logs; streaks were not on the board.

Done when: the Crew order matches consistency scores from real logs, and a low-intake streak shows the gentle warning.

### Step 11 — Nudges

- [x] Migration: `nudges`. Edge Function `send-nudge` checks the 1-per-friend-per-day limit and sends FCM.
- [x] The existing Nudge button calls that function. The activity row can be written from the same insert.

Landed (4 Dec 2026): migration `20261204143129_nudges.sql`: `nudges` with `unique(from_user, to_user, nudge_day)` (IST day via `scan_day()`), so the database enforces 1 per friend per day; readable by sender, recipient and their crew; no write policies. `send_nudge(to)` (security definer, `authenticated`) checks crewmate/self and raises `PT400/401/403/429`, which `send-nudge` passes through as HTTP status + `{error}`. The function calls it with the caller's JWT, then pushes via FCM HTTP v1 only when `FCM_SERVICE_ACCOUNT` (service-account JSON, `supabase secrets set`) is set and the recipient has `profiles.fcm_token`; returns `{delivered}`. A failed push keeps the nudge. Pure helpers in `nudge.ts` (meal-by-IST-hour copy, RS256 JWT) with `deno test` (sign + verify with a generated key). App: `CrewRepository.nudge`, `CrewController.nudge` toasts "Nudged X" or the limit reason, Nudge shows for crewmates with no `daily_summaries` row today, the activity feed lists the last 7 days of crew nudges (`relativeTime()`). Verified: 14 checks through the served function (401/400/403/429, both directions, crew-only reads, no direct insert) and the Dart repository live. Not verified: a real FCM delivery (no Firebase project yet; Step 13). Goal highlights joined the feed with the gap fixes (5 Dec 2026).

Done when: the second nudge to the same person on the same day returns a `Failure` and the toast explains the limit.

### Gap fixes (5 Dec 2026, between Steps 11 and 12)

- [x] Migration `20261205031031_crew_gaps.sql`: crewmates no longer read `profiles` (names/avatars via `crew_profiles()`, so body stats and `fcm_token` stay private; no separate token table needed); `join_crew` returns null on a wrong code and refuses after 10 wrong codes in an hour (`crew_join_failures`); `leave_crew()` plus an after-delete trigger that passes ownership to the longest-standing member or deletes an empty crew (also on account deletion, with a backfill for ownerless crews); a target change re-scores the last 8 days of `daily_summaries`.
- [x] App: "Leave crew" (confirm dialog) on the Crew screen; streaks (one year back) in each member's line; activity feed merges nudges with goal hits (`crewFeed()`); star on every food row toggles `favorites` (online only, reverts with a toast; OFF results are stored first); `SyncQueue.sync()` pulls the user's own last 30 days on sign-in and resume, never overwriting local rows.

Landed: verified with `supabase db reset`, 20+ SQL checks as three users (privacy, limit and its reset, leave/transfer/delete, re-score), REST calls as two real users, and 79 passing Flutter tests. Still open: log deletes do not sync (no delete UI yet); the board counts only synced logs (crewmates can only see what reached the server); real-device magic link and FCM delivery (Step 13). Hosted deploy landed 5 Dec 2026 (see "Hosted project" below).

### Custom foods and repeat meal (8 Dec 2026, after the gap fixes)

- [x] "Create a food" at the end of the add-food results (alone when nothing matches): name, serving label + grams, kcal/protein/carbs/fat for that serving; `per100gFromServing()` in `nutrition_calculator.dart` stores per-100 g values in `foods` (`source = 'custom'`, crewmates see it, no migration). The new food is selected on top so it can be added at once. For dishes no database has (e.g. Egyptian home food); FuelCrew is not India-only.
- [x] Repeat meal: `TodayData.recentLogs` (Drift, the 7 days before today); `previousMeal(meal)` = that meal on the latest earlier day; the sheet shows "Repeat yesterday · 3 items" and one tap logs `repeatLogs()` copies (new `client_id`s, original source, no photo).

- [x] Edit and delete your own custom foods: pencil on the tile (only when `FoodItem.mine`, i.e. `created_by` = you), the same form in edit mode plus Delete with a confirm. Migration `20261208065822_custom_food_delete.sql` adds the delete-own-custom policy (update already existed). Deleting keeps past logs (`food_id` set null, snapshot kept) and drops favorites. Subtitles: "Your food" / "Crew food" / "Common foods" (seed rows no longer say "Indian staples"). The sample-data Today has yesterday's dinner so Repeat shows without a backend.

Landed: 101 passing tests; `supabase db reset` applies the migration. Verified live on the local stack through `SupabaseFoodRepository` as two crewmates: create → crewmate sees "Crew food"; the crewmate's edit/delete are refused ("You can only edit/delete foods you made"); owner edit and delete work; the log keeps 525 kcal with `food_id` null; the favorite is gone; a seed food can't be deleted. Hosted: pushed 8 Dec 2026 (all 10 migrations applied).

### Step 12 — Progress

- [x] `weight_logs` already exists (Step 4, own-row RLS). Add the crewmate read policy if Step 9 has not, and any indexes the charts need.
- [x] Replace `FixtureProgressRepository` behind `progressRepositoryProvider` with weight, weekly calories, protein, and adherence (±10% of the calorie goal) from `daily_summaries`.
- [x] Week, Month, and All keep using the existing `ProgressRange` control.

Landed (5 Dec 2026): no migration (crewmate weight reads came in Step 9; the `(user_id, log_date)` keys on `daily_summaries` and `weight_logs` serve every chart query). `SupabaseProgressRepository` (`load(range)` → `Result<ProgressSnapshot>`, `logWeight(kg)` upserts today's `weight_logs` row) reads only the user's own rows plus `kcal_target`; pure `buildProgress()` in `progress/domain/progress_builder.dart`: Week = 7 daily bars (today grey), Month = 5 weekly-average bars, All = monthly-average bars since the first log (last 12, fetched up to a year back); averages and adherence (`hit_kcal` days / logged days) leave today out; bars over 110 % of goal are amber; weight line = weigh-ins in range with a trailing 7-day average (fetches 6 extra days), delta label like "−1.4 kg · 4 wks". `progressSnapshotProvider(range)` (waits for sign-in), screen with spinner / Retry / pull to refresh, "No weigh-ins in this range yet", `LogWeightButton` dialog (accepts "74,6"; refreshes Progress and the Profile weight). Verified: 8 new tests (builder + screen) in 87 passing, and live against the local stack with a real account (two logged days + a weigh-in, then a fresh client sees avg 2275 kcal, 50 % adherence, 74.6 kg, amber over-goal bar). Gaps: Progress needs the network (it reads Supabase, not Drift), so unsynced logs show after they upload; kg only (`unit_system` is ignored); there is no protein bar chart (protein is the average tile).

Done when: logging a weight and a day of food changes the Progress charts after restart.

### Step 13 — Reminders

- [x] Schedule local meal reminders from Profile. Store the FCM token on `profiles.fcm_token` (own-row only since the gap fixes, so it can stay there).
- [x] Remote nudge delivery uses the token from Step 11. Skip this step if the Apple or Firebase project is not available, and say so.

Landed (5 Dec 2026): local meal reminders only. `services/notifications.dart` (`ReminderScheduler`, `LocalReminderScheduler` on `flutter_local_notifications` + `timezone` + `flutter_timezone`): Breakfast 9:00, Lunch 13:30 and Dinner 20:30, all off by default, each repeats daily at the device's local time (inexact, so no exact-alarm permission); permission is asked on the first switch-on, and a refusal toasts and leaves it off. The OS's pending list is the only store (the payload holds "HH:MM"), so a switched-off reminder forgets its custom time. Profile "Meal reminders" opens `MealRemindersSheet` (switch + time picker per meal). Android: core-library desugaring, `compileSdk = 37` (the plugin requires it), boot receiver; iOS: the notification-center delegate so reminders show in the foreground. Verified: 5 new tests (92 passing), `flutter build apk --debug` and `flutter build ios --simulator` succeed; not yet seen firing on a device. **Remote push skipped**: there is no Firebase project (`google-services.json`, `GoogleService-Info.plist`), no `FCM_SERVICE_ACCOUNT` secret, and no Apple Developer APNs key, so `firebase_messaging` and the `fcm_token` write are not added. Nudges still land in the activity feed, and `send-nudge` will push as soon as those exist and the app stores the token.

Done when: a signed-in device receives a test nudge, or the step is explicitly skipped with the missing credential named.

### Hosted project (5 Dec 2026)

Supabase project `pxcuiwhleajaorwwtwbv` (Mumbai, free plan), linked with `supabase link`. All 9 migrations + `seed/indian_foods.sql` pushed (`supabase db push --remote --include-seed`); `GEMINI_API_KEY` / `GEMINI_MODEL` set as secrets; `scan-food` and `send-nudge` deployed (`supabase functions deploy --use-api`). Auth: Site URL and redirect `fuelcrew://login-callback`, Google provider on (the Google OAuth client also allows `https://pxcuiwhleajaorwwtwbv.supabase.co/auth/v1/callback`). `.env.json` points at the cloud; `.env.local.json` (gitignored) keeps the local stack. Verified with throwaway users (deleted after): onboarding, search, idempotent log upsert, `daily_summaries` trigger, weight upsert, create/join crew, crewmate privacy, nudge + daily limit, real Gemini scan. Future schema changes: new migration, test with `supabase db reset`, then `supabase db push --remote`. Free projects pause after 7 idle days. Built-in auth email is limited to a few per hour; prefer Google or add SMTP. Android release: `flutter build apk --release --dart-define-from-file=.env.json` (sideloaded; the main manifest now declares `INTERNET`, which Flutter only adds to debug/profile; still signed with this laptop's debug key and `com.example.fuelcrew`, so updates must be built here and Play Store needs a real key and id). iOS sharing needs an Apple Developer account (TestFlight).

After Step 13 the fixture repositories should be gone. Product guardrails stay: consistency leaderboard, over-goal uses `warning`, AI results stay editable, no analytics SDK.

### Day switcher and log edit/delete (19 Dec 2026)

- [x] Today date switcher: `TodayController` keeps the day on screen (`previousDay`, `nextDay` stops at today, `goToToday`, `refreshDay` on app resume), re-subscribing to the repository stream; the add-food sheet, scan controller and water already read `state.date`, so they follow the shown day. `DateSwitcher` header: 44 px arrows, `formatDayHeading` ("TODAY · …" / "YESTERDAY · …"), "Back to today" when in the past. `FixtureTodayRepository` seeds the sample meals for whichever day is opened, per-day, so `flutter run` behaves.
- [x] Edit/delete a log: tap a meal row → action sheet (Edit = `EditLogDialog` for label, serving, kcal, P/C/F; Delete = confirm dialog, destructive) → `TodayController.updateLog` / `deleteLog` → `TodayRepository`. Local edits set `synced = false` and upsert on `client_id`; local deletes remove the row and write a tombstone to the new Drift `pending_log_deletes` table (schema v3), so `SyncQueue` uploads deletes first (before upserts) and `pull` skips rows with a pending delete. Marking a log synced now checks the row is unchanged, so an edit made during an upload stays pending. Deletes cascade to `daily_summaries` via the existing trigger; no SQL migration (own-row update/delete policies already existed).

Landed: 111 tests passing (9 new: sync queue edit/delete/offline-delete/edit-during-upload, Drift v2→v3, widget tests for the switcher and edit/delete flows), `flutter analyze` clean. Not verified on a device; pull still never overwrites an existing local row, so another phone's edit or delete reaches a device only if the row is not yet on it.
