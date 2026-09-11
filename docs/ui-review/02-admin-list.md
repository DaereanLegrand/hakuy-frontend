# UI Review — Admin AlleyCat list (`admin_list`)

Verdict: Structurally on-token, but the status/QR chip palette is unreadable in dark mode and the hand-rolled card drops the feature's PremiumCard language.

**Score: 5/10.** Spacing, radius, l10n and the FAB all follow house patterns. But 3 of 4 status colors (accent/`textMuted`/error) fail WCAG AA on black (~1.4–3.2:1), the card duplicates `PremiumCard` instead of reusing it, and the error branch neither maps nor retries.

## Strengths
- Uses `AppSpacing`/`AppRadius` tokens correctly; list padding and card rhythm match the participant home.
- FAB (`FloatingActionButton.extended`, `colors.accent` / `HakuyColors.darkPrimary`) is byte-for-byte consistent with `privacy_zones_screen.dart:230`; white-on-#5C0000 measures ~14:1.
- All strings go through l10n; `RefreshIndicator` is wired to provider refresh.

## Defects (prioritized)

- **[P1] Status/QR chips fail contrast in dark mode.** `_statusColor` maps `live`→`colors.accent` (#5C0000) and `finished`→`colors.textMuted` (#666666); `cancelled`→`HakuyColors.error` (#B71C1C). On black these render at ~1.45:1, ~1.5:1 and ~3.2:1 against the 10px `labelSmall` text — effectively invisible in the golden. Where: `admin_alleycat_screen.dart:142-153` + `_chip` :131-140. Why: accent in dark is the darkest blood red, not a readable text color. Minimal fix: derive chip foreground from a bright token — e.g. `HakuyColors.darkAccentBright` (#8B0000 still marginal, use `colors.accent.withValues(alpha:…)` for bg only and `colors.primary`/`HakuyColors.warning`/`HakuyColors.success` for text) so text contrast ≥4.5:1.

- **[P2] `_EventCard` duplicates `PremiumCard`.** Hand-rolled `Container` with `colors.surface` + `border.withValues(alpha: 0.4)` (`:97-103`) while every AlleyCat home card uses `PremiumCard(...)` (`alleycat_home_screen.dart:217`) with blur, `surface@0.05` and `border@0.2`. Why: the feature's signature glass surface is lost and border alpha drifts from the shared widget. Minimal fix: wrap the existing `Column`/`InkWell` in `PremiumCard(padding: EdgeInsets.all(AppSpacing.md), borderRadius: AppRadius.xl)` and delete the local decoration.

- **[P2] Error state shows raw exception and offers no retry.** `alleycatAdminEventsLoadError('$e')` (`:42-51`) leaks the exception and is dead-ended. Profile screens use `e.toAppError().message` + a `retry` `TextButton` (`profile_screen.dart:405-420`). Minimal fix: map via the error extension and add a `TextButton` that invalidates `alleycatAdminEventsProvider`.

- **[P2] Chip row can overflow at large text scale.** `Row(children: [_chip, SizedBox, if qr _chip, Spacer, chevron])` (`:107-115`) has no `Flexible`/`Wrap`; at 200% text scale "Borrador"+"QR activo" exceeds the 358px content width. Minimal fix: wrap the chip pair in `Flexible`/`Expanded` with `overflow: TextOverflow.ellipsis`, or use `Wrap`.

- **[P3] Inconsistent chip casing.** `alleycatAdminStatusLive` is rendered verbatim as "EN VIVO" while draft/finished/cancelled are sentence case (`:155-165`). Normalize one convention (currently mixed within one chip family).

- **[P3] AppBar title override.** Explicit `AppTypography.headlineSmall` + `foregroundColor` (`:28-31`) bypasses the house `AppBarTheme.titleTextStyle = headlineMedium` (`app_theme.dart:67`); other screens leave this to the theme. Drop the manual `style`/`foregroundColor`.

- **[P3] Empty state and spinner diverge from house.** Plain centered `Text` (`:53-57`) and uncolored `CircularProgressIndicator()` (`:41`); profile uses an icon+title+hint `PremiumCard`, leaderboard tints the spinner `colors.accent` (`leaderboard_screen.dart:108`). Minimal fix: tint spinner; optionally wrap empty copy in `PremiumCard`.

- **[P3] `foregroundColor: HakuyColors.darkPrimary` is hard-coded** (`:36`). In light theme the FAB becomes white text on gold (~2.3:1). Fix: use `colors.background`/a computed on-accent color rather than a dark-theme constant (shared bug with `privacy_zones_screen.dart:233`).

- **[P3] Finished chevron** uses `colors.textMuted` (#666) at ~1.5:1 on surface (`:113`); it is redundant with the row's tap target, so mark it `ExcludeSemantics` or accept as decorative.

## Consistency deltas vs comparable screens
- **PremiumCard:** admin list = raw `Container`; home (`alleycat_home_screen.dart:217`), profile stat/empty cards (`profile_screen.dart:268,309,359`) = `PremiumCard`. Largest visual delta.
- **Border alpha:** admin uses `border@0.4`; `PremiumCard` default = `border@0.2`; settings/leaderboard = solid `colors.border`. Three different border treatments.
- **Empty/error states:** profile has mapped errors + retry + card-based empties; this screen has raw `$e` and plain text.
- **Entrance motion:** home cards animate (`.fadeIn().slideY`, `:162-164`); admin list is static.
