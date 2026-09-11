# UI Review — Checkpoint location picker (`location_picker`)

Verdict: On-token and correctly composed from house primitives, but the map mode's core affordances (crosshair, recenter, centre readout) don't meet the contrast/touch/handling bar set by the planned-route editor.

**Score: 6/10.** Token usage, l10n, `SegmentedButton` reuse and tile/`RetryVectorTileProvider` reuse are all consistent with the admin sheets. But the crosshair (dark blood red on a near-black basemap) fails WCAG 1.4.11, the my-location control diverges from the feature's glass idiom and sits under 44dp, and the map-mode centre readout is stale/misleading.

## Strengths
- Correct token discipline: `AppSpacing`/`AppRadius.bottomSheet`, `AppTypography`, `context.hakuyColors`, all copy via `AppLocalizations`.
- Sheet chrome replicates `staff_picker_sheet.dart:209-268` / `checkpoint_editor_sheet.dart:170-190` (background + `bottomSheet` radius + `border@0.4`).
- Mode selector is the same `SegmentedButton` idiom as the QR selector (`checkpoint_editor_sheet.dart:252-261`); selected red fill is byte-for-byte the established "Hereda" treatment.
- Busy/error feedback (inline `bodySmall` error, spinner swapped inside the button) matches `checkpoint_editor_sheet.dart:268-283`. Copy is correct Spanish.

## Defects (prioritized)

- **[P1] Crosshair fails non-text contrast on the dark basemap.** `_Crosshair` draws a 1.5px `colors.accent` ring at 8% fill with no halo (`location_picker_sheet.dart:359-377`); in dark theme `accent` = `#5C0000` (app_theme.dart:166) on Protomaps `darkV4`, ~1.6:1 — below the 3:1 required for a UI component, so the aim point is nearly invisible. Minimal fix: draw the ring/cross in `colors.primary` (white in dark) and add a contrasting outer stroke (`HakuyColors.darkBackground`), mirroring the marker treatment in `planned_route_editor_screen.dart:509-520`.

- **[P1] Map-mode centre readout is stale/misleading.** Line 332 renders `_mapController.camera.center` during build while `_resolved` is only set by `_useMyLocation` (`:100-105`); panning never calls `setState`, so the "Coordenadas" line is absent until a recentre and then frozen. Minimal fix: add `onPositionChanged: (_, __) => setState(() {})` to `MapOptions` (`:296-300`) and always render the camera centre.

- **[P2] Missing grabber + no surface separation = generic modal.** The sheet uses `colors.background` (#000 in dark, `:133`) on a black scrim with only a `border@0.4` hairline and no drag handle (`:131-139`); `HakuyBottomSheet` (`shared/widgets/hakuy_bottom_sheet.dart:49-59`) and `alleycat_qr_sheet.dart:431-440` both ship a grabber and `colors.surface`. Minimal fix: switch to `colors.surface` and prepend the 40×4 grabber used by the QR sheet.

- **[P2] My-location FAB diverges and is under-sized.** `FloatingActionButton.small` (`:313-323`) is 40dp (< 44dp min) and unlike the planned-route editor's glass `PremiumCard`+`GestureDetector` recenter (`planned_route_editor_screen.dart:659-675`); it also has no `tooltip`/semantic label. Minimal fix: reuse the `PremiumCard` recenter button with an l10n tooltip.

- **[P2] Status text fails AA.** Error `#B71C1C` (~3.2:1) and success `#2E7D32` (~4.1:1) as 12px `bodySmall` on black (`:222,228,333,338`) fall under 4.5:1. Minimal fix: use `HakuyColors.warning`/`colors.primary` for error copy, or bump to `bodyMedium`; note this is an app-wide pattern (checkpoint editor is identical), so fix consistently.

- **[P3] Duplicated tile URL literal.** `_tileUrl` (`:46-47`) is a sixth copy of the qallariy template (also `planned_route_editor_screen.dart:473`, `map_screen.dart:520`, `alleycat_event_screen.dart:1121`, `ride_route_preview.dart:102`). Minimal fix: reference one shared constant.

- **[P3] `SegmentedButton` tap height ~40dp** and no explicit size (`:160-177`); below the 44dp target. Minimal fix: add `style: ButtonStyle(minimumSize: WidgetStatePropertyAll(Size(0, 44)))`. (Same latent issue in the checkpoint editor, so keep them aligned.)

- **[P3] Map inside `SingleChildScrollView`.** At large text scale the column can overflow (`:141`), letting the scroll view claim vertical drags and block map panning. Minimal fix: give the map subtree a fixed non-scrolling layout.

## Consistency deltas
- **Recenter control:** picker = `FloatingActionButton.small`; planned-route editor = glass `PremiumCard` + `my_location` `AppIconSizes.lg` (`planned_route_editor_screen.dart:659-675`).
- **Crosshair vs markers:** route editor markers carry white borders + coloured glow for contrast; picker crosshair has neither.
- **Sheet shell:** shared `HakuyBottomSheet` and `AlleyCatQrSheet` use grabber + `colors.surface` + `AppRadius.xxl`; admin sheets (this one, staff, checkpoint) use no grabber + `colors.background` + `AppRadius.bottomSheet` — the admin trio is internally consistent but diverges from the shared widget.
- **Tile URL:** never centralised; six independent copies.
