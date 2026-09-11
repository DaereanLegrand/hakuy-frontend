# UI Review — 10 AlleyCat participant event map (`alleycat_event_screen.dart`)

**Verdict:** A feature-complete, largely on-token live HUD whose four core states (timer, pending-QR, visited, finish) are undermined by the near-invisible dark-theme accent, a fixed-height panel that cannot take dynamic type, and bespoke chrome that duplicates the app's `PremiumCard`/map idioms.

**Score: 6/10** — The run state machine is well modelled (GPS arrival → `arrivedQrPending` → staff confirm → finish gate) and the checkpoint-marker language, token usage and camera framing are genuinely good. But the most important live information is the least legible: accent on dark is ~#5C0000, the timer is 10 px proportional type that reflows every second, and pending/confirmed states share one colour. Several tap targets and semantics are below standard. Not broken, but not the polished flagship this screen needs to be.

## Strengths
- Arrival/confirm/finish is a clear, well-documented state machine (`_needsQrCheckIn :471-475`, `_shouldShowFinishQr :480-489`, `alleycat_run_provider.dart:115-130`); visited + arrival times are merged live (`_loadVisits`, `refreshFromServer`) so the carousel converges.
- Checkpoint markers reuse the app's circular-letter idiom with `alleycatOnColor` for guaranteed foreground contrast (`:2100-2176`), and `_RiderMarker` caps the accuracy halo so a bad fix can't scale it off the map (`:1212-1215`).
- Spacing/radius/typography all come from tokens; map HUD, radius ring and camera insets explicitly track measured chrome (`_measureChrome`, `_framePadding`) — thoughtful.
- Panning → Free, button → Player Follow, selection → rider+goal is a coherent three-mode camera (`_onMapEvent :747-753`).

## Defects (prioritized)

- **[P1] Dark-theme accent renders core states nearly invisible.** `context.hakuyColors.accent` in dark = `HakuyColors.darkAccent` `#5C0000` (~1.4:1 on black), yet it is the foreground/background of: the live **timer** (`:2301-2305` via `_StatusPill :2364`), the "golden" visited check + split label (`:1744`, `:1755`), the QR badge + glow (`:1948-1959`), the finish-QR button (`:2029-2037`), the rider marker (`:2071`, `:2080`), and the inside-radius distance (`:1861`). Same systemic bug flagged in `01-home.md`. **Fix:** use `HakuyColors.darkAccentBright`/`beastAccent` (or `colors.primary` for text) wherever accent is the foreground; reserve raw accent only for large fills.
- **[P1] The timer — the one value that matters — is tiny, proportional and jitters.** `_StatusPill` renders `labelSmall` (10 px) (`:2364`) inside a pill whose width changes as `formatElapsed` flips `M:SS`↔`H:MM:SS`, reflowing the `Expanded` title beside it every second (`:1010-1016`). **Fix:** set the timer in a tabular-figure style at `labelLarge`/`headlineSmall` and give the pill a fixed `minWidth`.
- **[P1] Fixed heights defeat dynamic type.** `collapsedH = 86.0` (`:1236`) and `_expandedPanelHeight` clamped to ≥260 (`:1222-1225`) lay out text rows and card footers (`:1772-1827`) at fixed sizes; `AppSpacing.scale`/`MediaQuery.textScalerOf` are unused and the code already admits overflow at short heights (`:1217-1220`). At 1.5–2× text the bar/footer overflow. **Fix:** use `IntrinsicHeight`/`minHeight` or scale the constants with `AppSpacing.scale`.
- **[P2] Pending-QR and confirmed states are the same colour, and the check contradicts the QR sheet.** Both use `colors.accent` (`_ArrivalRow :1888,:1895`; visited check `:1744`), while the sheet's terminal confirmation uses `HakuyColors.success` (`alleycat_qr_sheet.dart:374`). Arrived-pending vs confirmed is distinguishable only by icon. **Fix:** pending → `HakuyColors.warning`; confirmed check → `colors.success`.
- **[P2] Abandoned runs display "COMPLETADO".** `_PrimaryCta` branches only on `run != null` (finished *or* abandoned) (`:1544-1556`), so an abandoned run shows the success word. Home distinguishes it (`alleycat_home_screen.dart:206-209`). **Fix:** branch `run.isFinished` vs `run.abandoned` (`l10n.alleycatMyRunAbandoned`).
- **[P2] Bespoke, untokenized motion.** The QR pulse hardcodes 1100 ms (`:1922-1927`) and the live dot 600 ms (`:2328-2331`); neither maps to `AppDurations`, and there is no `MediaQuery.disableAnimations` guard. **Fix:** use `AppDurations.slow`/`shimmer` and skip the repeat when animations are disabled.
- **[P2] Interactive tap targets below 44 px.** Primary CTA ≈33 px (`:1576-1581`), compact finish-QR ≈25 px (`:2024-2027`), compact QR badge 40 px (`:1946-1947`). **Fix:** add `constraints: BoxConstraints(minWidth/minHeight: 44)`.
- **[P2] QR badge label is drawn on the photo, not on the badge.** In the card the `alleycatQrCheckIn` text uses `onAccent` (black/white) over an arbitrary `imageUrl` (`:1990-1994`), so contrast is uncontrolled. **Fix:** place the label in a small surface pill or add a scrim behind it.

- **[P3] Header title type is off-pattern.** Event name is `bodyMedium` (14 px) (`:1011-1015`) while home/admin/map headers use `headlineLarge`/`headlineSmall`; the title reads as secondary to the timer. Minimal fix: `headlineSmall`.
- **[P3] Bare `GestureDetector`s lack tooltip/semantics.** Back button (`:993-996`, `:2180-2202`), camera control (`:1050-1085`) and checkpoint markers (`:2137`) are unlabelled for screen readers; home/admin use `IconButton(tooltip:)`. Minimal fix: add tooltips/`Semantics(button:true,label:)`.
- **[P3] Camera button ignores the house card.** 46 px custom `Container` + inline `BoxShadow` (`:1058-1085`) instead of the `_FloatingMapButton`/`PremiumCard` idiom (`map_screen.dart:947-963`).
- **[P3] Integrity banner overlaps the camera button.** Both sit at `bottom: _panelHeightPx + AppSpacing.lg` (`:1039` vs `:1049`) and both span the right edge; on blocked devices the circle covers the banner. Minimal fix: offset one or hide the camera control while blocked.
- **[P3] Empty-day footer shows "1 / 0".** `_selected + 1 / checkpoints.length` renders even when `checkpoints.isEmpty` (`:1434`). Minimal fix: render only when non-empty.
- **[P3] Start marker borrows a prisma token.** `HakuyColors.prismaLegendary` for the start/finish (`:2121`) misuses the rarity palette; use `colors.accent` or a dedicated event constant.

## Consistency deltas vs home/admin and the map screens
- **Headers:** home/admin/map use `headlineLarge`/`headlineSmall` + `IconButton(tooltip:)`; this screen uses `bodyMedium` + raw `GestureDetector` (title and controls both weaker).
- **HUD card:** map screen's title card uses `AppRadius.card` and default opacity (`map_screen.dart:677-680`); the event HUD uses `AppRadius.xl` + `opacity: 0.12`.
- **Recenter/camera:** `map_screen.dart:947-963` and `planned_route_editor_screen.dart:665-674` both wrap recenter in `PremiumCard`; the event uses a bespoke circular container with a hand-rolled shadow.
- **Rider marker:** map `_UserDot` pulses via flutter_animate (`map_screen.dart:1003-1021`); `_RiderMarker` is static — same concept, diverging motion language.
- **Confirmation semantics:** event check = accent; QR sheet terminal = `HakuyColors.success`. Pending/confirmed distinction is weaker here than in the sheet that produces it.
