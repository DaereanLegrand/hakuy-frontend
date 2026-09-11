# UI Review — AlleyCat QR check-in sheet (`qr_sheet` / `qr_sheet_confirmed`)

Verdict: A faithful, well-engineered port of Vive's rotating QR whose timing/QR craft is excellent, but the sheet hard-forces the dark palette onto every state and diverges from the app's shared sheet/success/error primitives.

**Score: 6/10.** The QR geometry, server-anchored rotation and the `Icons.check_circle` + `HakuyColors.success` terminal treatment are genuinely on-pattern and reproduce the live scan screen's success look. It loses points because the always-black container combined with theme-inherited controls makes the loading spinner and retry label effectively invisible in light/beast themes, and the message/error states ignore the app's shared `HakuyErrorView`/`HakuyBottomSheet` conventions.

## Strengths
- QR correctness is strong: white modules on black, 250px stage, 3px ring, eased CCW fill sharing one monotonic clock with rotation (`alleycat_qr_view.dart:13-14,98-106,140-171`) — a high-fidelity port of `attendance_code_screen.dart:566-643`.
- Active composition inside the sheet is balanced and bottom-anchored: grabber → 24 gap → checkpoint name (`headlineMedium`) → caption (`bodySmall`) → QR; the large empty area in the golden is the dimmed barrier/host, not dead sheet space.
- Terminal state is on-pattern: green filled `Icons.check_circle` + `HakuyColors.success` matches the live scanner's confirmed banner (`alleycat_scan_screen.dart:394-399`) — not a one-off colour.
- Copy is fully localized and Spanish strings fit without truncation; the confirm-before-pop 1600ms beat is a thoughtful touch (`alleycat_qr_sheet.dart:246`).

## Defects (prioritized)
- **[P1] Theme-forced black makes loading/retry controls invisible in light mode.** The container hardcodes `HakuyColors.darkBackground` (`alleycat_qr_sheet.dart:263`) while the loader (`:281`) and retry `OutlinedButton` (`:421-424`) inherit the ambient theme; in light theme `CircularProgressIndicator` and `outlinedButtonTheme.foregroundColor` resolve to `lightPrimary` `#1A1A1A` on pure black. Minimal fix: force `CircularProgressIndicator(color: HakuyColors.darkPrimary)` and `OutlinedButton.styleFrom(foregroundColor: HakuyColors.darkPrimary, side: BorderSide(color: HakuyColors.darkBorder))`.
- **[P2] Error state is styled neutral and diverges from `HakuyErrorView`.** `_message` paints the icon/title white (`:404-409`) even for `Icons.error_outline` (`:285`), with a raw server message as an 18px headline. The house error pattern (`hakuy_error_view.dart:30-34`) uses a muted icon, warning-coloured message and `TextButton`. Minimal fix: colour the error icon/title with `HakuyColors.error`/`warning` and use body text for the raw message.
- **[P2] Sheet edge is illegible against the barrier.** `barrierColor: Colors.black87` (`:43`) over a pure-black sheet (`:263`) erases the `AppRadius.bottomSheet` top edge in-app. Minimal fix: use `darkSurface` (#080808) for the sheet (or the default `black54` barrier) so the rounded top reads.
- **[P3] Magic icon sizes bypass `AppIconSizes`.** 72 check (`:373`), 56 message icon (`:404`), 220 loading box (`:280`); token scale tops at 48/32 (`app_icons.dart`). Minimal fix: use `AppIconSizes.xxl`/`xl`.
- **[P3] QR has no accessible label.** `QrImageView` is built without `semanticsLabel` (`alleycat_qr_view.dart:29-42`) and nothing exposes the rotating code/instruction to a screen reader. Minimal fix: add `semanticsLabel: l10n.alleycatQrShowStaff` (l10n passed down or wrap in `Semantics`).
- **[P3] Stale comment + grabber drift.** `_SheetState` is documented as a "Centered hairline panel" (`:443`) but is a bare `ConstrainedBox`; the grabber uses `darkTextMuted` + `AppRadius.full` (`:432-439`) rather than `HakuyBottomSheet`'s `muted@0.3` + radius 2 (`hakuy_bottom_sheet.dart:50-59`). Minimal fix: correct the comment and match the shared grabber.

## Consistency deltas
- **Vs Vive:** QR math/timing ported 1:1, but Vive was a full-bleed black *screen* (`attendance_code_screen.dart:468-508`); the port kept the always-black treatment inside a *bottom sheet* on a themed host, so the chrome should adapt even though the QR stage stays dark for scannability. Vive's states also used a bordered hairline panel with a 48px white icon (`:665-677`) which the port dropped.
- **Vs `HakuyBottomSheet`:** bypasses the shared themed shell (`colors.surface`, `AppRadius.xxl`, standard grabber) and hardcodes pure black + all text/icon colours (`:263,343,349,380,386,404,409,416,436`).
- **Vs app error/empty patterns:** reimplements a bespoke `_message` (white headline + `OutlinedButton`) instead of `HakuyErrorView` / `HakuyErrorBanner`.
- **Theme forcing confirmed:** every state's colours are hardcoded to the dark palette regardless of `context.hakuyColors`, so light/beast modes receive a black slab — fix by making the message/terminal chrome theme-aware while keeping only the QR stage black.
- **Success colour:** consistent — `HakuyColors.success` + `Icons.check_circle` also used by `alleycat_scan_screen.dart` and `requests_screen.dart`; only the title size drifts (`headlineMedium` here vs `headlineSmall` in the scanner).
