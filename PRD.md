# PRD — FuelCrew (working name)

> A private calorie & macro tracker for a small friend group, built with Flutter + Supabase.

| | |
|---|---|
| Owner | Jayish Satheesh |
| Status | Draft v0.2 (decisions locked 4 Dec 2026) |
| Platforms | Android + iOS at launch (Flutter) |
| Backend | Supabase (Auth, Postgres, Storage, Edge Functions) |
| Audience | Open sign-up (Google or email). Anyone can create a crew and invite friends by code |
| Cost target | ₹0 / month (Supabase free tier) |

---

## 1. Problem

We're a group of friends training together. Paid trackers (MyFitnessPal, HealthifyMe, Cal AI) put the useful features behind subscriptions, are full of ads, and have no simple way to keep each other accountable. We want a clean, free, private app that does three things well:

1. Log food fast.
2. Show calories + macros against a goal.
3. Let the crew see each other's consistency (not judge each other's plates).

## 2. Goals & non-goals

**Goals**
- Log a meal in **under 10 seconds** for a repeat food (recents / favorites).
- Accurate daily totals for calories, protein, carbs, fat.
- Good coverage of **Indian foods** (roti, dal, paneer, rice, dosa, etc.) plus packaged foods via barcode.
- Lightweight social: streaks, crew leaderboard, nudges.
- Runs entirely on free tiers.

**Non-goals (v1)**
- Public sign-up / App Store growth.
- Workout programming, wearable sync, micronutrients.
- Paid plans, ads, coaches.
- Web app.

## 3. Users

| Persona | Need |
|---|---|
| **The Logger** (most of us) | Wants to hit a protein target and stay in a deficit/surplus without thinking hard. |
| **The Crew Owner** (anyone) | Creates a crew, shares the invite code, adds missing foods. |
| **The Lurker** | Logs inconsistently; needs a streak + friendly nudge to keep going. |

## 4. Scope — MVP (v1)

### 4.1 Auth & onboarding
- Sign in with **Google** and **email magic link** (Supabase Auth).
- Onboarding (≤ 5 steps): name + avatar → sex, age, height, weight → activity level → goal (lose / maintain / gain + rate) → generated targets (editable).
- Targets: BMR via **Mifflin–St Jeor**, × activity factor, ± goal adjustment. Protein default 1.8 g/kg, fat 25 % kcal, carbs = remainder.

### 4.2 Today (home)
- Calorie ring: eaten / goal / remaining.
- Macro bars: protein, carbs, fat (g / target).
- Meals: Breakfast, Lunch, Snacks, Dinner — each a card with items + kcal subtotal.
- Water counter (glasses) — optional, one tap.
- Date switcher (swipe/arrow to previous days).

### 4.3 Add food
- **Search**: one search box across (a) our own `foods` table (Indian staples + custom), (b) Open Food Facts.
- **Barcode scan** → Open Food Facts lookup → cache into `foods`.
- **Recents & Favorites** tabs, shown before typing.
- **Quick add**: just kcal (+ optional macros) with a label.
- **Custom food**: create with per-100 g or per-serving values; visible to the crew.
- Serving picker: grams, or named servings (1 roti, 1 katori, 1 cup, 1 piece).
- **AI photo scan (v1)**: snap a plate → Gemini (model set by `GEMINI_MODEL`, target: Gemini 3.5) returns detected items with estimated grams, kcal and macros + a confidence level → user reviews/edits each item → logs. Called only through a Supabase Edge Function; the API key never ships in the app.
  - Rate limit: 30 scans/user/day to protect the free quota.
  - Photo is processed and not stored unless the user chooses to attach it to the log.

### 4.4 Crew (social)
- Any signed-in user can **create a crew** (becoming its owner) or join one by **6-char invite code** or link. No member cap. One crew per user in v1.
- Crew feed of highlights: "Arjun hit his protein goal 💪", "Riya logged all meals 5 days in a row".
- **Leaderboard (weekly)**: ranked by **consistency score** (days logged + goals hit), *not* by weight or calories, to keep it healthy. Score = (days logged + days within ±10 % of the calorie goal + days at the protein goal) / 21 over the last 7 days.
- Streaks: consecutive days with ≥ 2 meals logged.
- Nudge: tap a friend → push "Log your lunch 👀" (rate-limited to 1/friend/day).
- **Full food logs are shared with the crew by default** — tap a friend to see their day (meals, macros, AI-scan photos if attached). A per-user toggle can switch to *summary only*.

### 4.5 Progress
- Weight log (manual), 7-day moving average line chart.
- Weekly calories & protein bar chart vs target.
- Adherence %: days within ±10 % of calorie goal.

### 4.6 Profile & settings
- Edit body stats & targets, units (kg/lb), theme (dark/light/system), reminders (meal-time push notifications), privacy toggle, sign out, delete account (wipes data).

## 5. Later (v2+)
- Voice / text logging ("2 rotis and dal").
- Recipes / meal builder (sum of ingredients).
- Crew challenges (e.g., "100 g protein × 7 days").
- Health Connect / Apple Health weight sync.
- Multiple crews; home-screen widget.

## 6. Success metrics (for a friend group, keep it simple)
- ≥ 80 % of crew logs ≥ 5 days/week after 4 weeks.
- Median time to log a repeat food < 10 s.
- Nobody goes back to a paid app 🙂.

## 7. Requirements (non-functional)
- Offline-tolerant: logging works offline and syncs later.
- Cold start < 2 s on a mid-range Android.
- All tables protected by Supabase **Row Level Security**.
- No tracking SDKs; only data we need.
- Accessibility: min touch target 44 px, contrast AA, supports system text scale.

## 8. Risks
| Risk | Mitigation |
|---|---|
| Open Food Facts has weak Indian home-food data | Seed our own `foods` table with ~200 Indian staples (IFCT 2017 values) + crew-added custom foods. |
| Leaderboard feels toxic / encourages under-eating | Rank by consistency, never by lowest calories or weight lost; show a floor warning if intake < BMR for 3 days. |
| iOS launch needs a paid Apple Developer account ($99/yr) | Required for TestFlight; Android via Play internal testing or direct APK. |
| AI estimates can be wrong (hidden oil, portion size) | Always show an editable review screen + confidence; never auto-log. |
| Gemini key leakage / quota abuse | Key only in Edge Function secrets; per-user daily limit. |
| Free-tier Supabase pauses after 7 days of inactivity | Daily use prevents it; add a cron ping if needed. |

## 9. Milestones
1. **Week 1** — Project setup, auth, onboarding, targets.
2. **Week 2** — Foods DB + search + barcode + AI photo scan + logging + Today screen.
3. **Week 3** — Crew, invite codes, leaderboard, streaks, nudges.
4. **Week 4** — Progress charts, reminders, polish, Android build + iOS TestFlight to friends.

## 10. Open questions
Resolved: AI photo scan + search + barcode in v1 · full food logs shared · Android + iOS at launch · name FuelCrew, dark-first.
Gemini model: `gemini-3.5-flash` (set via `GEMINI_MODEL`; chosen 4 Dec 2026 after testing the key: 3.5/3.6 Flash answered in ~3 s, 3.7/3.8 Flash were overloaded). Still open: who owns the Apple Developer account.
