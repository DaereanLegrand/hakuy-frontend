# TODO — hakuy-frontend

## Facts
- Flutter app `hakuy` (`com.qallariy.hakuy`).
- Makefile is Flutter-only with a local-only release guard; ENV is explicit
  (`testing-local|testing|staging|prod`).
- Fastlane lanes: `adhoc_local`, `track_internal|track_external|track_prod`,
  `track_play`, plus convenience `beta_testflight|release_appstore|alpha_firebase|release_play`.
- CI removed (local-only gates: `make check`, `make test`). iOS
  `PrivacyInfo.xcprivacy` wired into the Runner target.

## TODO
- [ ] Fix `docs/INSTRUCTIONS.md` stale path (`/apps/Hakuy`).
- [ ] Add `fastlane/metadata/` store copy + screenshots.
- [ ] Comment prune (lib/, docs/).
- [ ] TODO(vault): `qallariy/hakuy/{signing/android,signing/apple,server,public}` + `{testing,staging}/**`.
- [ ] Add a Google/Apple sign-in path (the GOTRUE providers are wired but the app has no client code yet).
