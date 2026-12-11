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
- [x] `fastlane/metadata/` store copy — en-US + es-419 (iOS + Play), Play
      changelogs, `review_information/` scaffold, README with limits.
- [ ] Store graphics: Play icon 512², feature graphic 1024×500, phone
      screenshots; App Store 6.9" + 13" per locale (needs a device run).
- [x] iOS launch screen: replaced the 1×1 placeholder with the branded launch
      image (1x/2x/3x, icon-derived) and matched the storyboard background
      (2026-12-10). Addresses the App Store "default placeholder" warning.
- [ ] `review_information/*` — owner fills contact + demo account.
- [ ] Bump `pubspec.yaml` `version:` and `AppConstants.appVersion` together, and
      add a matching `fastlane/metadata/android/<loc>/changelogs/<build>.txt`.
- [ ] Comment prune (lib/, docs/).
- [x] TODO(vault): `qallariy/hakuy/staging/**` + `qallariy/hakuy/signing/**` complete
      (2026-12-05: 32 staging rows + 7 signing rows, `check` → 0 missing). Flat prod
      `qallariy/hakuy/**` still owed for the `.205` prod VM.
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
