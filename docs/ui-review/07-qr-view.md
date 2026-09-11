# UI Review — AlleyCat QR view (`qr_view`)

Verdict: A clean, faithful port with crisp square modules and a well-engineered shared clock, but it ships a raw inverted QR with no quiet zone, no accessible alternative, and a countdown ring that literally dissolves into the black page as the code expires.

**Score: 5/10.** The module rendering and token-based colors are correct and the timing model is solid, but the widget's one job is scanability and it violates two QR fundamentals — an inverted symbol and no quiet zone between modules and the white ring — with no text fallback if a scanner rejects the inversion. The framing affordance is also self-erasing, so near rotation the QR floats unframed.

## Strengths
- Module craft is right: `QrDataModuleShape.square` + `QrEyeShape.square`, transparent background, sharp eyes and finders, no tile/gradient (`alleycat_qr_view.dart:34-41`).
- Countdown and rotation share ONE monotonic clock (`Stopwatch` + server phase), so the ring can never disagree with the code, and only the ring canvas repaints (`:95-107,132-133,187-188`).
- Colors come from tokens (`HakuyColors.darkPrimary`/`darkBackground`), not raw hex — color-level consistency is good.
- Geometry is deliberate and matches Vive exactly (250 side, 3px ring flush inside; `:13-14,176-184`).

## Defects (prioritized)
- **[P1] Inverted QR (white on black) with no fallback.** `darkPrimary` modules on `darkBackground` (`:33-41`) scan on modern iOS/Android cameras but fail many handheld/rugged scanners at checkpoints, and there is no manual-code fallback in the sheet (`alleycat_qr_sheet.dart:334-363`). Minimal fix: keep the dark stage but render the symbol black-on-white on a small white rounded tile (or at minimum add a short human-readable code under the ring and keep inversion only as enhancement).
- **[P1] No quiet zone; the white ring abuts the modules.** `padding: EdgeInsets.zero` (`:32`) plus a white track drawn 1.5px from module edge (`:176-184`) leaves ~0.3 modules of separation, far below the required 4-module quiet zone, so a white-on-white frame can be read as part of the symbol. Minimal fix: give the `QrImageView` a black quiet zone (`padding >= 4 modules`) and draw the ring OUTSIDE that gap.
- **[P2] Countdown ring vanishes at expiry and inverts its documented meaning.** The "fill" is `HakuyColors.darkBackground` (`:169`) = the sheet's own black (`alleycat_qr_sheet.dart:263`), so progress erases the white track: full frame at a fresh code → no frame at rotation, opposite of the doc comment "empty at a fresh code → full when it rotates" (`:124-128`). Minimal fix: track `HakuyColors.darkSecondary`, fill `HakuyColors.darkPrimary` — a persistent grey frame that fills white, always framing the QR.
- **[P2] No accessible / non-QR representation of the code.** `QrImageView` is built without a `semanticsLabel` (`:29-42`), so screen readers announce the library default "qr code"; the rotating code and instruction exist only visually. Minimal fix: pass `semanticsLabel` (checkpoint + "show this to staff") from l10n.
- **[P3] Golden has zero coverage of the actual hero frame.** `qr_view` renders the bare `AlleyCatQrView` with no ring (`alleycat_screens_golden_test.dart:423-439`), so the countdown/framing — the part most likely to regress — is untested. Minimal fix: add a golden for `AlleyCatCountdownQr` at a fixed phase.
- **[P3] Fractional scaling can blur modules.** The sheet wraps the code in `FittedBox(fit: BoxFit.scaleDown)` (`alleycat_qr_sheet.dart:352-360`); on short/narrow viewports this scales 250/25 down non-integrally and anti-aliases module edges. Minimal fix: constrain with the fixed size (or a scrollable column) rather than scaling the QR.
- **[P3] Defaults left at minimum robustness.** `errorCorrectionLevel` is not set, so it defaults to L/7% for a screen-to-screen scan (`:29-42`); a one-line bump to M materially improves read reliability under glare.

## Consistency deltas
- **Vs Vive:** logic and geometry ported 1:1 (same painter, same CCW sweep, cap `butt`); colors correctly re-pointed `AppColors.white`/`discoBlack` → `HakuyColors.darkPrimary`/`darkBackground`. But Vive also had no quiet zone / fallback — the port inherited those flaws rather than fixing them.
- **Vs Juega tokens:** `kAlleyCatQrSide = 250` and `kAlleyCatQrRingWidth = 3` (`:13-14`) are magic numbers living in the widget instead of `AppSpacing`/`AppRadius`; the ring is a hand-rolled `CustomPainter` where the app otherwise uses token radii. `Colors.transparent` (`:33`) is used where `HakuyColors.transparent` exists (`app_colors.dart:72`).
- **Vs sheet container:** the countdown fill equals the sheet background exactly (`darkBackground`), so the frame has no independent visual identity on the black page — on any non-black host theme the ring semantics would break.
