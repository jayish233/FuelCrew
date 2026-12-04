# FuelCrew

A private calorie and macro tracker for a small friend group. It is a Flutter app (Android and iOS) with a Supabase backend. There are no ads, no public sign-up, and no analytics SDKs.

Log a meal, see calories and macros against your goal, and let the crew see consistency — days logged and goals hit — rather than who ate the least.

## What it does

- **Today.** A calorie ring, protein / carbs / fat bars, a water counter, and Breakfast, Lunch, Snacks, and Dinner.
- **Add food.** Search, recent and favorite foods, a serving picker, and a quick add for a name plus calories. Barcode lookup and Open Food Facts are planned; the search list is still sample data.
- **AI plate scan.** A review sheet for detected items. Nothing is logged until you confirm it. The live Gemini call is not wired yet.
- **Crew.** One private crew, an invite code, a weekly consistency leaderboard, and a nudge. Crew data on screen is still a sample crew (“Gym Bros”).
- **Progress.** Weight, calories versus goal, and adherence. Charts still use sample series.
- **Profile.** Body stats, targets, dark / light / system theme, and a privacy toggle (`full` meal logs or `summary` only).
- **Sign in.** Google or an email magic link. New people use the same sign-in; the login screen does not ask for a crew code.

Targets use Mifflin–St Jeor: BMR × activity, then a cut or surplus. Protein defaults to 1.8 g/kg, fat to 25% of calories, and carbs take the rest. Going over a goal is amber, never red.

## How it works

```
Flutter UI  →  Riverpod  →  repositories  →  Supabase (when configured)
                                      ↘ fixtures (food, crew, progress, today)
```

Screens never call Supabase directly. Each feature has a repository. If you launch without Supabase keys, those repositories serve in-memory sample data so the UI still runs.

With keys, the app initializes Supabase and turns on the auth gate:

1. Signed out → sign in (`fuelcrew://login-callback` brings you back into the app).
2. Signed in, no height on your profile → onboarding.
3. Otherwise → Today.

Signing up inserts a `profiles` row. Row Level Security lets you read and update only your own profile. Onboarding answers are still kept in memory until profile saving is connected. Food logs, crews, charts, and the AI scan are not in the database yet.

Deeper notes live in [PRD.md](PRD.md), [architecture.md](architecture.md), and [design.md](design.md).

## Setup

You need Flutter (Dart 3.13 or newer). For the backend you also need Docker and the [Supabase CLI](https://supabase.com/docs/guides/cli).

### Run the app on sample data

```bash
flutter pub get
flutter run
```

This opens Today with the sample day. Sign-in buttons report that the backend is not connected.

### Run against local Supabase

This project’s local API is on port **56321** (not the CLI default), because other local projects already use 54321.

```bash
supabase start
supabase status
```

Copy the API URL and anon key into `.env.json` (this file is gitignored; start from the example):

```json
{
  "SUPABASE_URL": "http://127.0.0.1:56321",
  "SUPABASE_ANON_KEY": "<anon key from supabase status>"
}
```

Apply the migrations, then launch with those defines:

```bash
supabase db reset
flutter run --dart-define-from-file=.env.json
```

Useful local URLs:

| | |
|---|---|
| API | http://127.0.0.1:56321 |
| Studio | http://127.0.0.1:56323 |
| Magic-link inbox | http://127.0.0.1:56324 |

Local email is not delivered to a real inbox. Open the mail UI, click the link, and the app receives `fuelcrew://login-callback`.

Google sign-in needs a **Web** OAuth client whose redirect URI is `http://127.0.0.1:56321/auth/v1/callback`. Put the client id and secret in `supabase/.env` (gitignored):

```bash
SUPABASE_AUTH_EXTERNAL_GOOGLE_CLIENT_ID=...
SUPABASE_AUTH_EXTERNAL_GOOGLE_SECRET=...
```

Restart the local stack after changing that file (`supabase stop && supabase start`). Do not commit `.env.json` or `supabase/.env`. The app only ships the anon key. Gemini and push credentials, when they exist, stay in Edge Function secrets.

### Checks

```bash
flutter analyze
flutter test
```

After changing freezed or Riverpod models:

```bash
dart run build_runner build --delete-conflicting-outputs
```
