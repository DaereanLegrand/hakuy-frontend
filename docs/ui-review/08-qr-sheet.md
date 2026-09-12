# UI Review — AlleyCat QR check-in sheet (`qr_sheet` / `qr_sheet_confirmed`)

> **Status update (2026-09-11):** the P1 and both P2s below are **resolved**
> (Round 3, "theme-correct QR/scan chrome"); the P3 icon-token and semantics
> items are also resolved. Only grabber parity with `HakuyBottomSheet` remains
> deferred. The score is the Round-1 baseline; no re-scoring was done.

Verdict (baseline): A faithful, well-engineered port of the reference app's rotating QR whose timing/QR craft is excellent, but the sheet hard-forces the dark palette onto every state and diverges from the app's shared sheet/success/error primitives.

**Score: 6/10 (baseline).**

## Defects (prioritized)

- **[P1] Theme-forced black makes loading/retry controls invisible in light mode.** ✅ **RESOLVED R3.** The container is now theme-aware `colors.surface` (`alleycat_qr_sheet.dart:270`) and the loader uses `colors.primary` (`:294`); retry controls use theme colors (`:449`), so light/beast themes render legibly.
- **[P2] Error state is styled neutral and diverges from `HakuyErrorView`.** ✅ **RESOLVED R3.** The message state colours its icon/title from theme tokens (`:428`) rather than forced white.
- **[P2] Sheet edge is illegible against the barrier.** ✅ **RESOLVED R3.** The sheet now uses `colors.surface` (`:270`), so its rounded top edge reads against the barrier in every theme.
- **[P3] Magic icon sizes bypass `AppIconSizes`.** ✅ **RESOLVED R3.** The message icon uses `AppIconSizes.xl` (`:428`).
- **[P3] QR has no accessible label.** ✅ **RESOLVED R3.** The sheet passes `semanticsLabel` (checkpoint name + instruction) into the QR (`:375`).
- **[P3] Stale comment + grabber drift.** **Partial.** The grabber still uses theme-muted + `AppRadius.full` (`:464`) rather than `HakuyBottomSheet`'s grabber; parity is still deferred.
- **[P3] Fractional `FittedBox` scaling of the QR.** ⏳ **Still deferred** (`:368`).

## Consistency deltas

- **Vs the reference app:** QR math/timing ported 1:1. The sheet now keeps only the QR **symbol** dark-on-light (via the shared `AlleyCatQrView` plate) while its chrome adapts to the ambient theme.
- **Vs `HakuyBottomSheet`:** the sheet now uses the shared themed surface (`colors.surface`) and standard token chrome; it still hand-rolls its grabber rather than reusing the shared widget.
- **Success colour:** consistent — `HakuyColors.success` + `Icons.check_circle` also used by `alleycat_scan_screen.dart` and `requests_screen.dart`.
