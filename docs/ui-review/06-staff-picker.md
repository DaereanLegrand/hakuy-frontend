# UI Review — AlleyCat Staff Picker sheet (`staff_picker`)

Verdict: Correct plumbing (debounce, self-exclusion, inline assign error) wrapped in a content-height sheet that opens as a tiny card in a black void and uses raw Material rows instead of the app's user-search language.

**Score: 5/10.** Debounce, self-filtering, spinner-per-row and the themed scope dialog are solid and mostly on-token. But it diverges sharply from the invite/search screens it should mirror — generic `ListTile` rows, no "no users found" state, no success feedback, and a sheet that collapses to content height (golden: sheet only ~bottom 30%, ~70% dead black).

## Strengths
- Debounced search (300ms), self-exclusion (`u.id != myId`), and per-row assigning spinner with `onTap: assigning ? null` are correct and race-safe (`staff_picker_sheet.dart:66-90, 296-321`).
- Scope dialog is copy-correct Spanish ("Toda la prueba" / "Una estación"), on-token radius/title, and correctly disables Assign when checkpoint scope has no id (`:129-197`).
- Avatar fallback guards `username.isEmpty` (`:305`) — safer than `invite_screen.dart:222`.
- Reuses the AlleyCat admin sheet shell (transparent bg + `colors.background` container + border) matching `checkpoint_editor_sheet.dart:164-292`.

## Defects (prioritized)

- **[P1] Sheet collapses to content height → dead black void above.** `ConstrainedBox(maxHeight: h*0.9)` + `mainAxisSize: MainAxisSize.min` (`:207-213, 263`) lets the sheet shrink to just title+field+prompt; with `Colors.black54` barrier over a `#000` scaffold the golden shows ~70% pure black and a disconnected sliver. Minimal fix: wrap `_resultsView` in `ConstrainedBox(constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height * 0.45))` so the surface opens at a stable height and the list scrolls inside it.

- **[P1] Result rows are default `ListTile`, not the house search row.** `:297-322` — zero-padding full-bleed row, no `surface@0.3` pill, no `AppRadius.card`, `NetworkImage` (no cache/`isNotEmpty` guard), trailing `Icon(Icons.add)` in default (white) instead of accent, avatar fallback `labelLarge(colors.primary)` not `accent`. Compare `invite_screen.dart:203-240` / `search_screen.dart:166-192`. Minimal fix: replace the `ListTile` with the invite row markup (rounded `Container`, `CachedNetworkImageProvider`, accent avatar + `Icons.add` in `colors.accent`).

- **[P2] No empty-results state — prompt lies after a real search.** `_resultsView` returns `alleycatAdminSearchUserPrompt` whenever `_results.isEmpty` (`:281-290`), even after "zzz" returns zero. Invite/search branch on non-empty text to show `l10n.noUsersFound` (`invite_screen.dart:183-184`). Minimal fix: `if (_results.isEmpty) return Text(_controller.text.trim().isEmpty ? prompt : l10n.noUsersFound, …)`.

- **[P2] Assignment success is silent.** Sheet pops `true` and caller only `ref.invalidate`s (`admin_event_screen.dart:258-260`); no SnackBar, unlike `invite_screen.dart:104-113`. Minimal fix: show `_snack(l10n.alleycatAdminAssignStaffSuccess)` in the caller's `assigned == true` branch.

- **[P2] Avatar URL handling diverges / can throw.** `user.avatarUrl != null ? NetworkImage(user.avatarUrl!)` (`:301-302`) attempts a load for `''` and skips the app's `CachedNetworkImageProvider`. Minimal fix: guard `avatarUrl != null && avatarUrl!.isNotEmpty` and use `CachedNetworkImageProvider`.

- **[P3] Debounce/threshold not parity.** Hardcoded `Duration(milliseconds: 300)` (`:75`) instead of `AppDurations.normal`; min length 2 (`:68`) vs invite/search's any-non-empty. Fix: use the token and align the threshold.

- **[P3] Scope dialog bypasses shared dialog + semantics.** Raw `AlertDialog` with painterly `Icons.radio_button_checked` (`:136-167`) has no `Radio` semantics; the app's `HakuyAlertDialog` supports custom `content`. Fix: use `RadioListTile<AlleyCatStaffScope>` inside `HakuyAlertDialog` `content`, or add `Semantics(checked:)`.

- **[P3] Prompt contrast fails AA.** `bodySmall` (12px) `colors.textMuted` #666 on #000 ≈ 3.7:1 (`:284-288`); invite uses `bodyMedium` and the same muted fails there too. Fix: render the prompt in `colors.primary.withValues(alpha: 0.7)` or a brighter neutral.

- **[P3] Search field styling drifts.** Unstyled prefix `Icon(Icons.search)` (white) and `bodySmall` hint (`:248-255`) vs invite's `muted` icon + `bodyMedium` hint + `filled` `surface@0.5` + `AppRadius.card` (`invite_screen.dart:146-156`); autofocus surfaces the theme's 2px blood-red `focusedBorder` as a heavy ring.

## Consistency deltas vs `invite_screen.dart` / `search_screen.dart`
- **Rows:** invite/search = tappable rounded `surface@0.3` pills with accent avatar; staff = default `ListTile`. Largest delta.
- **Empty/loading:** invite/search show `noUsersFound` on empty query results and a tinted-centered spinner; staff shows the onboarding prompt forever and a default spinner.
- **Feedback:** invite shows a floating success SnackBar on completion; staff success is silent.
- **Sheet vs shared widget:** staff rolls its own bottom sheet; a shared `HakuyBottomSheet` with grabber exists (`shared/widgets/hakuy_bottom_sheet.dart`) — though sibling AlleyCat admin sheets also diverge, so staff matches its immediate siblings.
- **Dialog:** staff bypasses `HakuyAlertDialog` used elsewhere in this same admin feature.
