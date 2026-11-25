# Hakuy — End-to-End Encryption (E2EE)

> **Last Updated:** 2026-11-23 (Phases B–E landed)

## Model

Anything stored server-side is encrypted end-to-end by default, **except**
content whose `visibility` is `public` (the product's public map / public feed).
The server is blind: it stores only public identity keys, opaque wrapped content
keys, and ciphertext.

| Visibility | Route / trail geometry | Feed item | Storage |
|---|---|---|---|
| `public` | plaintext (`rides.route`, `trail_segments.point`) | plaintext | server-readable |
| `friends` | E2EE (`rides.route_ct`, `trail_segments.point_ct`) | E2EE | server-blind |
| `only_me` | E2EE | E2EE | server-blind |

AlleyCat check-in coordinates are an explicit, disclosed exception: taking part
in an AlleyCat makes the run public by default and the server validates the
kinematic anti-cheat from those positions (see `docs/to-fix/TODO.md`
ALLC-SEC-001). They are transient and are not stored as a route.

## Primitives (`lib/crypto/`)

| File | Purpose |
|---|---|
| `constants.dart` | Domain-separation strings (`hakuy.*`), lengths |
| `e2ee_primitives.dart` | X25519 / Ed25519 keypairs, DH, HKDF-SHA256, AES-256-GCM, constant-time compare |
| `codec.dart` | base64url no-pad, `nonce ‖ ciphertext` helpers |
| `content_key.dart` | per-item 256-bit content key; ECIES sealed-box seal/open (`sealContentKey` / `openContentKey`) |
| `envelope.dart` | `encryptRoute` / `decryptRoute` (JSON `[[lat,lng],…]`), `encryptPoint` / `decryptPoint`, AAD binds domain + content id |
| `e2ee_key_store.dart` | `SecureE2eeKeyStore` — identity private keys in Keychain / EncryptedSharedPreferences, owner-uid guard, `wipeAll()` |
| `e2ee_service.dart` | `E2eeService` — publish identity, encrypt a ride, wrap/unwrap content keys |

## Envelope formats

- **Route/point blob** (`ride.route_ct`, `trail_segment.point_ct`):
  `nonce(12) ‖ AES-256-GCM(ciphertext ‖ tag)`, AES key = `HKDF-SHA256(contentKey,
  info='hakuy.e2ee.content.v1', 32)`, AAD = `hakuy.route.v1:<rideId>` (or
  `hakuy.point.v1:<rideId>`). Canonical plaintext is compact JSON.
- **Wrapped content key** (`e2ee_wrapped_keys`):
  `ephemeral_public(32)` + `nonce(12)` + `AES-256-GCM(contentKey, wrapKey)` where
  `shared = DH(ephemeral_priv, recipient_identity_pub)`,
  `wrapKey = HKDF-SHA256(shared, info='hakuy.e2ee.wrap.v1', 32)`, AAD =
  `recipient_identity_pub ‖ ephemeral_pub`. The recipient unwraps with their
  identity private key — no sender identity required.

## Key lifecycle

1. First authenticated use → `E2eeService.ensureIdentityPublished()` creates this
   device's X25519 + Ed25519 keypairs (if absent) and upserts the **public**
   halves to `e2ee_identity_keys` (`(user_id, device_id)`).
2. Saving a non-public ride → a fresh content key encrypts the route and every
   point; `wrapContentKey()` seals it to the owner and to each accepted friend
   via `wrap_content_key` (the server rejects non-friends).
3. Viewing a non-public ride → the viewer's own wrapped-key row (RLS-scoped to
   `recipient_user_id = auth.uid()`) is unsealed locally, then the route_ct is
   decrypted. A viewer with no wrapped key (e.g. a non-friend) sees no preview.
4. **Revocation is atomic**: `block_user()` and `unfriend()` delete the friendship
   **and** every wrapped key shared between the two in the same transaction.
   Wrapped keys are also removed by the paper trail when a profile is deleted
   (`ON DELETE CASCADE`).
5. Account switch on one device → the owner-uid guard wipes all E2EE material
   before the new identity is created (`wipeAll()` on every `hakuy.e2ee.` key).

## Friend history (O3)

Future-only by default: a newly accepted friend can read only content wrapped
after acceptance. An owner can explicitly backfill older `friends`-scoped items
with `friends_content_to_backfill(friend_id)` → re-wrap each via
`wrap_content_key`. There is no automatic retroactive sharing.

## Privacy zones (D4)

Computed **on device** (`lib/features/map/utils/privacy_zone_evaluator.dart`).
`public_trails` returns plaintext public-route points; the client drops any point
inside one of the viewer's active zones before drawing. The server never learns a
zone's location or radius and no longer runs the `ST_DWithin` anti-join.

## Feed (D5)

Only `public` feed items render a geographic route preview. `friends`/`only_me`
items render a non-geographic "route hidden" card
(`feedPrivateRoute` l10n key), because no other user can decrypt their geometry.

## Operational rules

- No key material in logs — `AppLogger` / `PIIRedactor` redaction applies; never
  print private keys or content keys.
- No key in `SharedPreferences`; only `flutter_secure_storage`.
- No plaintext key in a `--dart-define`.
- Export compliance: the binary ships AES-256-GCM / X25519 / Ed25519, so
  `ITSAppUsesNonExemptEncryption` is `true` and the Fastfile lanes pass
  `uses_non_exempt_encryption: true` (TestFlight) /
  `submission_information.export_compliance_uses_encryption` (App Store). The
  App Store export-compliance code (`ITSEncryptionExportComplianceCode`) is
  added once Apple issues it (Phase F blocker).

## Profile E2EE (WS3)

`profiles.handle` is the one plaintext directory field (unique, case-insensitive,
set at signup) so a private profile remains discoverable. `profile_visibility`
controls the rest:

| `profile_visibility` | `display_name` | discoverability |
|---|---|---|
| `public` | plaintext | prefix search on handle |
| `friends` | `display_name_ct` (E2EE) | exact-handle only; friends decrypt |
| `only_me` | `display_name_ct` (E2EE) | exact-handle only; owner only |

The client encrypts the name in `ProfileNotifier.updateProfile` (content type
`profile`, AAD `hakuy.profile.v1:<userId>`) and wraps the key to self and, for
`friends`, each accepted friend. `_fetchProfile` decrypts the caller's own name.
Views (`user_search_view`, `social_feed_safe`, `get_monthly_leaderboard`) return
NULL name/avatar unless `profile_visible_to(caller)`; the UI falls back to
`@handle` (`UserSearchResult.displayLabel`).

## Private media (WS2)

`ride_photos` and private avatars live in private buckets. `ride_photos` rows
store the object PATH; reads mint short-lived signed URLs (`signedRidePhotoUrl`),
and the storage RLS policy only allows a signature when the parent ride is
visible to the caller (public, owner, or accepted friend).

## Known follow-ups (post-F, not blocking internal testing)
- Feed/leaderboard show a friend's *decrypted* display name only if their view
  gate returns it (public profiles). For a `friends`-only profile viewed by a
  friend, the row currently renders `@handle` because the SQL view cannot decrypt;
  a client-side decrypt pass (fetch the wrapped profile key + decrypt
  `display_name_ct`) would let friends see the real name in feeds. Tracked in
  `docs/to-fix/TODO.md`.
