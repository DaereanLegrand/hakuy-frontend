# TODO — hakuy-frontend

## Facts
- Flutter app `hakuy` (`com.qallariy.hakuy`).
- Makefile is Flutter-only with a local-only release guard; ENV is explicit
  (`testing-local|testing|staging|prod`).
- Fastlane lanes: `adhoc_local`, `track_internal|track_external|track_prod`,
  `track_play` (the only lanes; `deploy`/`publish`/`release` drive them).
- CI removed (local-only gates: `make check`, `make test`). iOS
  `PrivacyInfo.xcprivacy` wired into the Runner target.

## TODO
- [ ] Add `fastlane/metadata/` store copy + screenshots (absent; the release
      lanes fall back to "Open beta build.").
- [ ] Comment prune (lib/, docs/).
- [ ] TODO(vault): `qallariy/hakuy/{signing/android,signing/apple,server,public}` + `{testing,staging}/**` (now also `qallariy/hakuy/**` flat prod).
- [x] Google/Apple sign-in client (`SocialAuthService`, native id-token flow).
- [x] Billing: one cosmetic microtransaction (tail pack) — `core/services/billing_service.dart`,
      settings picker, `purchases_flutter`. Store products/entitlement are console work.
- [x] Cosmetic tails: fire / saber / pulse (`features/map/tail/`), replacing the retired
      Thanos painter; unit tests in `test/tail/`.
- [ ] Push notifications: no client token lifecycle, no `device_tokens` table,
      no sender worker. Adoption steps: `Admin/infra/PUSH-NOTIFICATIONS.md` §"Adopting for a new app".
- [ ] Realtime: no feature subscribes to a channel (client is configured only).
- [ ] Attestation half of ALLC-SEC-001 (Play Integrity / App Attest, anomaly
      telemetry, TLS pinning) — see `docs/to-fix/TODO.md`.
