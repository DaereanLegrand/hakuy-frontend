# UI Review — 01 AlleyCat Home (`alleycat_home_screen.dart`)

**Verdict:** Solid, pattern-following hub layout undermined by a near-invisible dark-theme accent (live status/admin entry) and a truncated primary time value.

**Score: 5/10** — Acceptable. Card/title/spacing/animation idioms match the house style and reuse `PremiumCard`, but the most important visual states are effectively unreadable on black (`accent = #5C0000`) and the "mi mejor tiempo" value is cut off. The error path also leaks a raw exception with no retry, which comparable screens do not do.

## Strengths
- Reuses `PremiumCard` (xl radius), `headlineLarge(colors.primary)` title, muted tagline, and the same `fadeIn/slideY` entrance used by profile/feed — visually at home.
- Loading / empty / populated states are all handled; card body hierarchy (chip → title → description → meta) reads cleanly.
- Status is text-labelled, not color-only; admin vs staff header entries are mutually exclusive and both carry tooltips.

## Defects
- **[P1] Live chip and header entry icons are unreadable on black.** `chipColor = colors.accent` (dark `#5C0000`, ~1.4:1 on black) — `alleycat_home_screen.dart:211,233`; same low-contrast accent for admin/staff icons `:102,:108`. The "En vivo" state — the one that matters — will be invisible; admin icon ~1.5:1 fails the 3:1 UI-component minimum. **Fix:** use a legible accent for these (e.g. `HakuyColors.darkAccentBright`/`beastAccent`) or render the live chip with `colors.primary` text on an error/red fill instead of `accent`.
- **[P2] "Mi mejor tiempo: …" is truncated to `1:...` in the golden.** `Spacer` + `Flexible(flex:1)` split the leftover row space 50/50, so the label ellipsizes though it would fit. `:235-241`. **Fix:** drop the `Spacer` and make the label `Expanded` + `textAlign: TextAlign.right` (or `Align.centerRight`) so it gets the full remaining width.
- **[P2] Error state leaks the raw exception and offers no retry.** `:130` renders `'${l10n.alleycatLoadError}\n$e'`. Profile (`profile_screen.dart:411-417`) uses `e.toAppError().message` plus a `l10n.retry` button; leaderboard maps via `toAppError()`. **Fix:** map the error with `toAppError().message` and add a `TextButton(onPressed: () => ref.invalidate(alleycatEventsProvider), child: Text(l10n.retry))`.
- **[P2] Date is rendered US-style `MM/DD` in a Spanish app.** `_d` builds `month/day` (`:273-277`). Spanish template expects `DD/MM`; also repeats the date on every card even when start/end share a day. **Fix:** format with the l10n date convention (or swap to `day/month`) and omit the start date when both are the same day.
- **[P2] Status mislabels scheduled and cancelled events as "Finalizado".** `:197-201` only distinguishes live/draft/else. A `status:'live'` event before `startsAt`, or a `cancelled` event, both render "Finalizado". **Fix:** add branches: `cancelled` → cancelled label; `status=='live' && now<startsAt` → not-open/upcoming.
- **[P2] Close button has no tooltip/semantics.** `:111-114` — the two adjacent icon buttons have `tooltip:`, the close button does not, so TalkBack/VoiceOver announces an unlabelled button. **Fix:** add `tooltip: l10n.cancel` (or a close label).
- **[P3] Loading indicator color diverges from house style.** `:126` uses bare `CircularProgressIndicator()`; feed/leaderboard pass `color: colors.accent` (`feed_screen.dart:180`, `leaderboard_screen.dart:108`). **Fix:** pass `color: colors.accent`.
- **[P3] Chip padding uses raw literals.** `:226-227` hardcodes `horizontal: 10, vertical: 4`; tokens exist (`AppSpacing.sm`/`xs`) and are used everywhere else. **Fix:** use the spacing tokens.
- **[P3] Card tap has no ripple/focus/keyboard affordance.** `GestureDetector` (`:215-216`) matches feed, but provides no `Semantics(button: true)` or focus highlight. **Fix:** add `behavior: HitTestBehavior.opaque` + `Semantics(button: true, label: e.name)` (no visual redesign).
- **[P3] Brand mark is an emoji with no semantics.** `AlleyCatBolt` (`alleycat_bolt.dart:12-15`) renders `⚡`; it appears as a tofu box in the golden and renders differently per platform. **Fix:** wrap with `Semantics(label: l10n.alleycatTitle, ...)` (or use the existing icon set).

## Consistency deltas vs comparable screens
- **Error handling:** profile shows `toAppError().message` + retry; this screen shows the raw `$e` with no recovery (outlier).
- **Loading:** feed/leaderboard tint the spinner with `colors.accent`; this screen uses the default white (`colorScheme.primary`) — a visible tone break.
- **Empty state:** profile wraps empty states in a `PremiumCard` with icon + body + hint; this screen uses a single bare centered `bodyMedium` line (leaderboard is also bare, so the idiom is split — profile is the stronger precedent).
- **Meta typography:** this screen sets status and `5 estaciones • …` in `labelSmall` (10px), smaller than leaderboard/feed list rows (`bodySmall`/`labelLarge`), making the card's secondary line the weakest text on screen.
- **Header:** consistent with settings/leaderboard `headlineLarge(colors.primary)`; feed's `displayMedium(accent)` is the outlier, so no action needed here.
