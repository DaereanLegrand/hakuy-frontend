# AlleyCat UI Consistency — 5-Round Closure

Five sequential UI-review rounds on branch `ui/alleycat-consistency`. Rounds 1–4
landed design-system and per-surface fixes; Round 5 added harness determinism,
the scanner SnackBar fix, an l10n key, and this closure. Scores are the
baseline verdicts from `01`–`10`; no re-scoring was done (fixes were scoped to
P1/P2, not a full redesign).

## Round map

| Round | Commit | Theme |
|-------|--------|-------|
| 1 | `89135e0` | Design-system tokens: `accentForeground`, `filledButtonTheme`, `segmentedButtonTheme`, brighter `darkTextMuted` |
| 2 | `ecfcc9f` | Sheets, cards, pickers: `PremiumCard`, sheet `surface`+grabber, staff-search rows |
| 3 | `a808141` | Canonical states (`HakuyErrorView`) + theme-correct QR/scan chrome |
| 4 | `02ffa09` | Legible live event map: accent/foreground, timer, tap targets, state colours |
| 5 | this commit | Deterministic goldens, scanner SnackBar, camera-recenter l10n, closure |

## Per-surface scoreboard

| # | Surface | Score | P1/P2 landed | Deliberately deferred |
|---|---------|-------|--------------|-----------------------|
| 01 | `home` (`alleycat_home_screen.dart`) | 5/10 | P1 legible live/accent icons (R1); P2 mapped error + retry (R3) | P2 "mejor tiempo" truncation; P2 US `MM/DD` dates; P2 status/label branches; P3 close tooltip, spinner tone, chip padding |
| 02 | `admin_list` (`admin_alleycat_screen.dart`) | 5/10 | P1 chip contrast (R1); P2 `PremiumCard` (R2); P2 mapped error + retry + tinted spinner (R3); P3 AppBar title (R2) | P3 chip casing, FAB hard-coded foreground, chevron contrast |
| 03 | `admin_event_create` (`admin_event_screen.dart`) | 6/10 | P1 themed `FilledButton` (R1); P3 AppBar title (R2) | P2 inline validation, P2 localized dates, P2 save placement, P2 container unification, P3 duplicate lock copy, counters |
| 04 | `checkpoint_editor` | 5/10 | P1 `segmentedButtonTheme` (R1); P1 `Material(transparency)` ink fix (R2); P2 sheet `surface` + grabber (R2); P2 radius slider range 10–500 (R2); P2 location icon (R1) | P3 counters, chevron/semantics, field radius, 44dp segment (now themed globally) |
| 05 | `location_picker` | 6/10 | P2 sheet `surface` + grabber (R2); P1 picker glyph contrast (R1) | P1 crosshair non-text contrast, P1 stale centre readout, P2 my-location control, P3 shared tile URL |
| 06 | `staff_picker` | 5/10 | P1 stable sheet height + house search rows (R2); P2 `noUsersFound` (R2); P2 avatar guard/`CachedNetworkImageProvider` (R2) | P2 assignment success SnackBar, P3 debounce token, P3 dialog semantics |
| 07 | `qr_view` | 5/10 | P1 quiet zone + opaque symbol (R3); P2 grey track / white fill, semantics (R3) | P3 fractional `FittedBox` scaling; `errorCorrectionLevel` left at the `qr_flutter` default L |
| 08 | `qr_sheet` / `qr_sheet_confirmed` | 6/10 | P1 forced-dark loader + retry (R3); P2 error chrome + `darkSurface` legibility (R3); P3 icon tokens, semantics, stale comment (R3) | P3 grabber parity with `HakuyBottomSheet` |
| 09 | `checkpoint_picker` / `scan_camera_denied` | 5/10 | P1 picker glyph contrast (R1); P1 retry buttons on dark (R3); P1 error text colour (R3); P2 card edge/radius → `PremiumCard` (R2); P2 canonical `HakuyErrorView` (R3); P2 pending → `warning` (R3) | P3 meta text size/contrast, shared empty-state column, motion tokens |
| 10 | event map (`alleycat_event_screen.dart`) | 6/10 | P1 accent foregrounds (R4); P1 timer tabular + fixed floor (R4); P1 dynamic-type min-heights (R4); P2 pending `warning` / confirmed `success` (R4); P2 abandoned-label fix → **moot: state removed** (ALLC-CFG-002); P2 44dp tap targets + tooltips (R4); P3 header type (R4); two-line collapsed CTA + right-aligned orange QR button (follow-up) | P2 QR-badge label on photo; P3 integrity-banner overlap; P3 empty-day "1 / 0"; P3 prisma start marker |

## Round 5 additions

- **Deterministic golden harness** — fixed absolute event instants and an
  overridden `clockSyncProvider` (`_FixedClock`) pinning `serverNow()` to
  `2026-05-01T12:00Z`; the QR countdown ring is now driven by the sheet's
  `Ticker` (frame clock) instead of a wall-clock `Stopwatch`, so
  `UI_GOLDENS=1 flutter test test/ui/alleycat_screens_golden_test.dart` passes
  with no `--update-goldens`.
- **Scanner SnackBar theming** — the forced-dark scanner wraps its scaffold in a
  `Theme` whose `snackBarTheme` uses `darkSurface`/`darkPrimary`, so the camera
  rationale no longer renders as a light M3 strip (visible in
  `scan_camera_denied.png`).
- **l10n polish** — dedicated `alleycatCameraRecenter` key (es/en) replaces the
  reused admin "use this location" string for the map recenter semantic label.

## Post-round additions (AlleyCat TODO 1a–2f, 2026-09-11)

The remaining AlleyCat worklist landed after the five review rounds (see
`TODO.md`):

- **QR visuals** — standard dark-on-light symbol on an explicit light plate +
  quiet zone in both themes (`alleycat_qr_view.dart`); theme-aware sheet surface
  (`alleycat_qr_sheet.dart`); new goldens `admin_event_detail.png` and
  `qr_sheet_light.png`, with `qr_view.png` / `qr_sheet.png` /
  `qr_sheet_confirmed.png` regenerated.
- **Collapsed carousel bar** — CTA renders two lines (`Registrarme` /
  `(estoy en la salida)`, keys `alleycatJoinPrimary`/`alleycatJoinSecondary`)
  and a compact right-aligned orange QR button when a QR is available.
- **Admin console** — card tap opens the read-only
  `admin_event_detail_screen.dart` (draft-only edit affordances), and
  `alleycat_event_stats` backs the detail read model.
- **No `abandoned` state** — `alleycat_runs.status ∈ {active, finished}`;
  `alleycat_dnf` dropped (migration `20260911000002`). Non-finishers stay
  `active` and are never ranked.

## Deferred (out of scope for the 5 rounds)

Cross-feature/systemic items were intentionally left: US-style date formatting
shared by home and the admin event editor; the participant map's crosshair
contrast and stale centre readout; the admin-event inline-validation and
save-placement redesigns; and various P3 nits (chip casing, icon-size literals,
counters, grabber parity). None block the feature's core flows.
