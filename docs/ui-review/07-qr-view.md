# UI Review — AlleyCat QR view (`qr_view`)

> **Status update (2026-09-11):** the two P1s and both P2s below are **resolved**
> (Round 3, "theme-correct QR/scan chrome"). The symbol now renders
> dark-on-light on an explicit light plate with a real quiet zone, the countdown
> ring no longer dissolves, and the QR exposes a semantics label. The remaining
> P3 items are noted as still-deferred. The score is the Round-1 baseline; no
> re-scoring was done.

Verdict (baseline): A clean, faithful port with crisp square modules and a well-engineered shared clock, but it ships a raw inverted QR with no quiet zone, no accessible alternative, and a countdown ring that literally dissolves into the black page as the code expires.

**Score: 5/10 (baseline).**

## Defects (prioritized)

- **[P1] Inverted QR (white on black) with no fallback.** ✅ **RESOLVED R3.** `alleycat_qr_view.dart` now paints near-black modules/eyes (`HakuyColors.lightPrimary`) on an explicit near-white plate (`HakuyColors.lightSurface`, `:51-55`) in BOTH themes, with `QrImageView` transparent and zero-padded (`:58-72`). Scannability wins over a literal theme-aware module colour — documented at `:28-37`.
- **[P1] No quiet zone; the white ring abuts the modules.** ✅ **RESOLVED R3.** The symbol sits inside `Padding(kAlleyCatQrPlatePadding = 16)` on the light plate (`:21,:56-57`) — that margin *is* the quiet zone — and `_ringRect` draws the ring flush **outside** the plate (`:216-227`), so the ring can never be read as part of the symbol.
- **[P2] Countdown ring vanishes at expiry and inverts its documented meaning.** ✅ **RESOLVED R3.** The painter now draws a persistent muted track (`colors.textMuted`) under a primary fill (`colors.primary`) (`:126-133,197-213`) that consumes the track — empty at a fresh code → full at rotation, matching the doc comment.
- **[P2] No accessible / non-QR representation of the code.** ✅ **RESOLVED R3.** `AlleyCatQrView` accepts `semanticsLabel` (`:39,45,63`) and the sheet passes the checkpoint name + instruction (`alleycat_qr_sheet.dart:375`).
- **[P3] Golden has zero coverage of the actual hero frame.** ⏳ **Still deferred.** The `qr_view` golden still renders the bare `AlleyCatQrView` with no countdown ring (`test/ui/alleycat_screens_golden_test.dart:537-553`); `qr_view.png` was regenerated for the light-plate symbol only.
- **[P3] Fractional scaling can blur modules.** ⏳ **Still deferred.** The sheet still wraps the code in `FittedBox(fit: BoxFit.scaleDown)` (`alleycat_qr_sheet.dart:368`).
- **[P3] Defaults left at minimum robustness.** **Partially resolved.** No `errorCorrectionLevel` is set, so it remains `qr_flutter`'s default **L** (7%). (An earlier revision of the closure note incorrectly claimed R3 raised this to M; the code does not set it.)

## Consistency deltas

- **Vs the reference app:** logic and geometry ported 1:1 (same painter, same CCW sweep, cap `butt`). the reference app had no quiet zone / fallback; the port now fixes those with an explicit light plate + plate padding.
- **Vs Hakuy tokens:** `kAlleyCatQrSide = 290`, `kAlleyCatQrRingWidth = 3`, `kAlleyCatQrPlatePadding = 16` and `kAlleyCatQrPlateRadius` (`:15-26`) now live in the widget; the ring remains a hand-rolled `CustomPainter`. `Colors.transparent` is still used for the `QrImageView` background (`:62`).
- **Vs sheet container:** the sheet background is now theme-aware `colors.surface` (`alleycat_qr_sheet.dart:270`) rather than forced black, so the ring has independent identity in every theme.
