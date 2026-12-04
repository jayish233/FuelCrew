# design.md — FuelCrew

Visual language inspired by **shadcn/ui** (neutral zinc surfaces, 1 px borders, quiet typography, no heavy shadows) and **21st.dev** (subtle motion, glowy accent details, bento-style cards). Dark-first, with a light theme.

---

## 1. Principles
1. **Numbers first.** The ring and macro bars are the hero; everything else is quiet.
2. **Neutral UI, one accent.** Zinc greys everywhere; lime is reserved for progress and the primary action.
3. **Borders, not shadows.** Cards are separated by `border` + slight surface shift, like shadcn.
4. **One-thumb logging.** Primary actions live in the bottom 40 % of the screen.
5. **Encourage, don't shame.** No red for "over goal" — use amber. Red is only for destructive actions.

## 2. Color tokens

| Token | Dark | Light | Use |
|---|---|---|---|
| `background` | `#09090B` | `#FFFFFF` | App background |
| `card` | `#111113` | `#FFFFFF` | Cards, sheets |
| `muted` | `#18181B` | `#F4F4F5` | Inputs, segmented controls, tracks |
| `border` | `#27272A` | `#E4E4E7` | All 1 px borders |
| `foreground` | `#FAFAFA` | `#09090B` | Primary text |
| `muted-foreground` | `#A1A1AA` | `#71717A` | Secondary text, labels |
| `primary` | `#FAFAFA` | `#18181B` | Default button (shadcn style) |
| `primary-foreground` | `#09090B` | `#FAFAFA` | Text on primary |
| `accent` (brand) | `#A3E635` | `#65A30D` | Calorie ring, FAB, streak flame, focus ring |
| `protein` | `#60A5FA` | `#2563EB` | Protein bar |
| `carbs` | `#FBBF24` | `#D97706` | Carbs bar |
| `fat` | `#F472B6` | `#DB2777` | Fat bar |
| `warning` | `#F59E0B` | `#D97706` | Over goal |
| `destructive` | `#EF4444` | `#DC2626` | Delete, sign out |

21st.dev touch: a soft radial glow of `accent` at 12 % opacity behind the calorie ring and the FAB.

## 3. Typography
- **Font:** Geist (via `google_fonts`), fallback Inter. Numbers use **Geist Mono** with tabular figures.

| Style | Size / Line | Weight | Use |
|---|---|---|---|
| `display` | 40 / 44 | 600 | Calories remaining in ring |
| `h1` | 24 / 32 | 600 | Screen titles |
| `h2` | 18 / 26 | 600 | Card titles |
| `body` | 15 / 22 | 400 | Default |
| `small` | 13 / 18 | 500 | Labels, meta |
| `caption` | 11 / 14 | 500, +0.4 tracking, uppercase | Section eyebrows |

## 4. Spacing, radius, elevation
- Spacing scale (px): 4, 8, 12, 16, 20, 24, 32, 40. Screen padding 20.
- Radius: `sm 8` (chips, inputs), `md 12` (buttons), `lg 16` (cards), `xl 24` (bottom sheets), `full` (avatars, FAB).
- Elevation: none by default. Bottom sheet = `border-top` + backdrop blur 12 + `black/60` scrim.

## 5. Components (Flutter equivalents)

| Component | Spec |
|---|---|
| **Button** | Variants: `default` (primary), `secondary` (muted bg), `outline` (border), `ghost`, `accent` (lime, for "Log food"), `destructive`. Height 44, radius 12, label 15/600. Pressed = scale 0.98. |
| **Card** | `card` bg, 1 px `border`, radius 16, padding 16. Header row: title (h2) + optional muted action. |
| **Input** | Height 44, `muted` bg, 1 px border, radius 8; focus = 2 px `accent` ring at 40 %. |
| **Badge** | Height 22, radius full, `muted` bg, small text. Variants for protein/carbs/fat with 15 % tint. |
| **Calorie ring** | 200 px, 14 px stroke, track `muted`, progress `accent`, rounded caps, center = remaining (display) + "kcal left" (small). |
| **Macro bar** | Label + `eaten / target g`, 8 px track, radius full, colored fill. |
| **Meal card** | Icon + meal name + kcal subtotal; rows: food name, serving (muted), kcal (mono). "+ Add" ghost button. |
| **Segmented tabs** | shadcn Tabs: `muted` container, active item = `background` + border. |
| **Bottom nav** | 4 items (Today, Progress, Crew, Profile) + center FAB (56 px lime, `+`). Active = foreground, inactive = muted-foreground. |
| **Avatar** | 36 px circle, initials fallback on `muted`. Stacked avatars overlap −8 px. |
| **Toast** | shadcn Sonner style, bottom, card bg + border. |

## 6. Screens
1. **Onboarding** — stepper (dots), one question per screen, big number pickers, "Your targets" summary card.
2. **Today** — date header + streak chip → calorie ring + macro bars (bento card) → water row → meal cards → FAB.
3. **Add food (sheet)** — search input, tabs (Recents / Favorites / My foods), result rows with kcal + macro badges, barcode + quick-add buttons in header.
4. **Food detail** — serving size stepper + unit chips, live macro preview, "Add to Lunch" accent button.
5. **Crew** — crew name + invite code chip, weekly leaderboard (rank, avatar, consistency score, streak), activity feed, nudge button.
6. **AI scan** — full-bleed camera with corner guides → result sheet listing detected items (name, grams stepper, kcal, confidence badge), total, "Log all to Lunch" accent button. Low confidence = amber badge.
7. **Progress** — weight line (7-day avg), weekly kcal bars vs goal line, adherence stat tiles.
8. **Profile** — stats, targets, privacy, reminders, theme.

## 7. Motion (21st.dev feel, kept subtle)
- Ring & bars animate from 0 on load: 600 ms, `easeOutCubic`.
- Number counters tick up (`TweenAnimationBuilder`).
- Sheet: 280 ms spring; list items stagger 30 ms.
- Streak flame: gentle 2 s pulse on the day it increments.
- Respect `MediaQuery.disableAnimations`.

## 8. Iconography & imagery
- **Lucide** icons (`lucide_icons_flutter`), 20 px, stroke 1.75.
- No stock photos; emoji allowed in crew feed only.

## 9. Accessibility
- Contrast ≥ 4.5:1 for text; macro colors always paired with a text label.
- Touch targets ≥ 44 px; supports text scale up to 1.3 without clipping.
