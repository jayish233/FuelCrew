# CLAUDE.md — FuelCrew

Private calorie & macro tracker for a friend group. Flutter (Android + iOS, both at launch) + Supabase. v1 logging: search, barcode, AI photo scan (Gemini via Edge Function).
Read these before any change: `PRD.md` (what), `architecture.md` (how), `design.md` (look & feel).

## Commands
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed / riverpod / drift codegen
flutter analyze
flutter test
flutter run --dart-define-from-file=.env.json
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
| `/today` | Today: ring, macros, water, meals. FAB and meal actions open the add-food sheet. With `.env.json`: the real day from Drift, synced to Supabase. |
| `/progress` | Week / Month / All charts from fixture series. |
| `/crew` | Gym Bros, invite `K7Q2XP`, consistency ranks, nudge toast. |
| `/profile` | Targets, theme, privacy toggle, replay onboarding, sign-out, delete account (Supabase when `.env.json` is set; fixtures otherwise). |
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

Landed (4 Dec 2026): migration `20261204090911` (+ `serving_label`, `recent_foods()` RPC; all three tables cascade from `auth.users`). Drift (`lib/services/local_db.dart`) mirrors `food_logs` and `water_logs` with a `synced` flag; `SyncQueue` upserts pending rows for the signed-in user after each write, on app resume, on sign-in, and on a 30 s→5 min retry timer. `LocalTodayRepository` streams the day from Drift (real date, streak from logged days). Recents/Favorites tabs read Supabase. Favorites have no UI toggle yet (Jayish to decide). Not pulled from the server: logs from other devices. Favorites are online-only (not in Drift). Verified with Drift-backed tests (offline→online, no duplicates, water race, per-user) and API calls as real users.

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

Landed (4 Dec 2026): migration `20261204094052` (`scan_usage` read-own RLS; `take_scan`/`refund_scan` callable only by the service role; limit resets at midnight IST; private `meal-photos` bucket, own-folder read/upload/delete, crewmate read waits for Step 9). `scan-food` takes JSON `{image: base64, mime}` (not multipart), returns 429 past 30/day, refunds the scan if Gemini fails, and swaps in our `foods` per-100 g values on an exact name match (`food_id` set); pure helpers tested with `deno test`. App: `image_picker` (camera or library, resized to 1024 px JPEG on the phone), `ScanController`/`ScanState`, "Log all to <meal>" uses the meal the sheet was opened for, attach-photo toggle (off by default; a failed upload logs without the photo and says so). `FoodLog.photoPath` + Drift schema v2 (`photo_path` column, migration tested). Verified live with a real thali photo through the Dart repository (7 rows, 4 matched), upload isolation between users, 401/429, and zero logs before the button. Run `supabase functions serve --env-file supabase/functions/.env` locally; hosted needs `supabase secrets set GEMINI_API_KEY=… GEMINI_MODEL=…` and `supabase functions deploy scan-food`.

Done when: a plate photo produces editable rows, a denied over-limit scan shows an error toast, and nothing is logged before the button press.

### Step 9 — Crew, invite code, and sharing

- [ ] Migration: `crews`, `crew_members`, and `join_crew(code)` as a security-definer RPC. RLS so a member reads crewmates.
- [ ] Extend food-log and meal-photo policies: crewmates can read when `share_mode = 'full'`. `summary` exposes no meal rows.
- [ ] Add the `foods.crew_id` FK to `crews` and extend the `foods` read policy so crewmates see each other's custom foods.
- [ ] Replace `FixtureCrewRepository` behind `crewRepositoryProvider` for the crew name, code, and member list. Copying the code can stay on-device.
- [ ] Nudge and the activity feed stay as toasts and fixtures until Step 10 and Step 11.

Done when: a second account joins with the 6-character code and sees the crew, and a `summary` user does not leak meal lines.

### Step 10 — Daily summaries and the leaderboard

- [ ] Migration: `daily_summaries`, maintained by a trigger on `food_logs`. Rank by days logged and goals hit, never by lowest calories or weight lost.
- [ ] Crew screen reads that ranking through `crewRepositoryProvider`.
- [ ] If intake is under BMR for 3 or more days, show the existing warning style (amber, not red). Do not celebrate it.

Done when: the Crew order matches consistency scores from real logs, and a low-intake streak shows the gentle warning.

### Step 11 — Nudges

- [ ] Migration: `nudges`. Edge Function `send-nudge` checks the 1-per-friend-per-day limit and sends FCM.
- [ ] The existing Nudge button calls that function. The activity row can be written from the same insert.

Done when: the second nudge to the same person on the same day returns a `Failure` and the toast explains the limit.

### Step 12 — Progress

- [ ] `weight_logs` already exists (Step 4, own-row RLS). Add the crewmate read policy if Step 9 has not, and any indexes the charts need.
- [ ] Replace `FixtureProgressRepository` behind `progressRepositoryProvider` with weight, weekly calories, protein, and adherence (±10% of the calorie goal) from `daily_summaries`.
- [ ] Week, Month, and All keep using the existing `ProgressRange` control.

Done when: logging a weight and a day of food changes the Progress charts after restart.

### Step 13 — Reminders

- [ ] Schedule local meal reminders from Profile. Store the FCM token on `profiles.fcm_token`.
- [ ] Remote nudge delivery uses the token from Step 11. Skip this step if the Apple or Firebase project is not available, and say so.

Done when: a signed-in device receives a test nudge, or the step is explicitly skipped with the missing credential named.

After Step 13 the fixture repositories should be gone. Product guardrails stay: consistency leaderboard, over-goal uses `warning`, AI results stay editable, no analytics SDK.
