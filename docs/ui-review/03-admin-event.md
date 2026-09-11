# UI Review — AlleyCat admin event editor (`admin_event_create`)

Verdict: On-token and calm, but the flagship primary CTA breaks the button language, validation feedback is transient-only, and the date row invents a third container style.

**Score: 6/10.** Typography, spacing, l10n and the create/edit QR gating are correct, and the create-mode hint explains the disabled sections well. But the `FilledButton` renders as a stadium pill while its own `OutlinedButton` sibling uses the theme's 12px radius, errors surface only as floating snackbars (unlike the sibling checkpoint sheet), and three different bordered-container treatments coexist on one surface.

## Strengths
- Inputs reuse the exact AlleyCat `_field` decoration (label + `sm+6` radius) from `checkpoint_editor_sheet.dart:307-313`; spacing uses `AppSpacing` throughout.
- QR gating is well-modeled: `isQrEditable()` (`:46-47`) matches the backend rule, and the create/edit switch is correctly enabled only for create or `draft`.
- Save button shows a proper in-button spinner and disables while `_saving`; publish confirms via `HakuyAlertDialog` (destructive copy consistent).
- Create-mode affordance is clear: `alleycatAdminSaveEventHint` (`:466-470`) explains why checkpoints/staff are absent.

## Defects (prioritized)

- **[P1] Primary `FilledButton` shape contradicts the button system.** No `filledButtonTheme` exists, so `FilledButton` uses M3 `StadiumBorder` (full pill — clearly visible in the golden), while `OutlinedButton`/`ElevatedButton` use `AppRadius.button` = 12 (`app_theme.dart:78-106`). In edit mode "Guardar cambios" (pill) sits directly beside "Publicar" (12px rounded rect). Where: `admin_event_screen.dart:435-461`; `app_theme.dart:78-106`. Why: the same row shows two different primary/secondary shapes. Minimal fix: add a `filledButtonTheme` mirroring `outlinedButtonTheme` with `RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.button))`.

- **[P2] Validation errors are ephemeral only.** `_validate()` results are routed to `_snack()` (`:130-136`, `:286-293`); there is no inline, field-anchored error. The sibling `checkpoint_editor_sheet.dart:268-272` renders `_error` in `bodySmall(HakuyColors.error)`. Why: snackbars are missed and not reliably announced for screen readers; the error is gone before the user fixes the field. Minimal fix: add a `String? _error`, set it in `_validate`/`_save`, clear on save, and render one `Text` in `HakuyColors.error` directly above the CTA.

- **[P2] Muted text fails WCAG AA.** `textMuted` (#666666) on black measures ~3.66:1 — below 4.5:1 for the 12px subtitle "Los corredores necesitan un escaneo de staff." (`:406-411`), the save hint (`:467-470`), and input labels (`:619`). Where: `app_colors.dart:30` + uses above. Why: systemic token, but this screen leans on it for essential guidance. Minimal fix: brighten `darkTextMuted` (e.g. #9E9E9E ≈ 7:1) or use `colors.primary` at reduced emphasis for instructional copy.

- **[P2] Date format is ambiguous and unlocalized.** `_fmtDateTime` emits `MM/DD HH:mm` with no year (`:626-633`), duplicated verbatim in `admin_alleycat_screen.dart:168-175`. In a Spanish app this shows US ordering and can't distinguish year-boundary events. Minimal fix: format with `MaterialLocalizations.of(context).formatMediumDate` + `formatTimeOfDay`, and centralize the helper so both admin surfaces share it.

- **[P2] Save/Publish scroll away in edit mode.** The action `Row` (`:432-464`) is a `ListView` child placed above the checkpoints/staff sections; a long event pushes the primary actions off-screen. Minimal fix: move the row to `bottomNavigationBar`/`persistentFooterButtons`, or add a `Save` action in the `AppBar`.

- **[P2] Three conflicting container treatments.** Date row = solid `colors.border` + radius `sm+6`=14 (`:593-599`); `_CheckpointRow`/`_StaffRow` = `border@0.4` + `AppRadius.md`=12 (`:656-661`, `:729-735`); admin event cards = `border@0.4` + `AppRadius.xl`=20 (`admin_alleycat_screen.dart:97-103`). Why: no shared card primitive; the date/checkbox rows don't read as the same family. Minimal fix: render the date row and list rows inside `PremiumCard` (or one local bordered card) with a single radius/alpha.

- **[P3] Redundant locked-QR copy.** The subtitle already switches to `alleycatAdminQrLockedHint` ("Bloqueado…") **and** a second lock `Row` repeats `alleycatAdminQrLockedNote` (`:406-430`). Minimal fix: keep only the lock row (or only the subtitle) and delete the duplicate.

- **[P3] Hardcoded icon sizes bypass `AppIconSizes`.** `calendar`=18, `edit`=16, `lock`=14 (`:602-603`, `:609`, `:421`); settings rows use `AppIconSizes.md`. Minimal fix: swap to `AppIconSizes.sm`/`md`.

- **[P3] AppBar title overrides the theme.** Explicit `headlineSmall` (`:363-365`) bypasses `AppBarTheme.titleTextStyle = headlineMedium` (`app_theme.dart:67`). Same pattern flagged for the admin list. Minimal fix: drop the manual `style`.

- **[P3] Character counters always visible** (`0/80`, `0/250`, `:382`, `:390`) add noise on empty fields. Minimal fix: pass `counterText: ''` until the field is near its limit.

## Consistency deltas vs comparable form screens
- **Errors:** checkpoint sheet = persistent inline `_error`; this screen = transient snackbar only.
- **Cards:** settings groups fields in a bordered `_SettingsCard` (`settings_screen.dart:213-231`) and profile uses `PremiumCard`; this screen floats fields on raw background with three different local borders.
- **Save placement:** `planned_route_editor_screen.dart:587-620` puts Save in the top bar; this screen's Save scrolls with content.
- **Section headers:** this screen = `headlineSmall` + `add_circle_outline` (`:564-579`); settings = uppercase `labelSmall(textMuted)`; profile = `headlineMedium` + `Icons.add`. No dominant house convention.
- **Date helper:** `_fmtDateTime` is copy-pasted with `admin_alleycat_screen.dart:168` instead of shared.
