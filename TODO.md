# TODO — hakuy-frontend

## Facts
- Flutter app `hakuy` (`com.qallariy.hakuy`). Split from `Juega`; rebranded on `main`.
- Makefile is Flutter-only with local-only release guard.
- Fastlane lanes: `beta_testflight`, `release_appstore`, `alpha_firebase`, `release_play` (Play `beta`).
- CI: `.gitea/workflows/ci.yml`. iOS `PrivacyInfo.xcprivacy` wired into the Runner target.

## TODO
- [ ] Remove the legacy `com.qallariy.juega` ad-hoc bridge once the Apple org migration unlocks (`IOS_ADHOC_BUNDLE_ID/TEAM`, `tools/ios_adhoc_signing.rb`, Makefile notes).
- [ ] Fix `docs/INSTRUCTIONS.md` stale path (`/apps/Hakuy`).
- [ ] Add `fastlane/metadata/` store copy + screenshots.
- [ ] Comment prune (lib/, docs/).
- [ ] TODO(vault): `qallariy/hakuy/{signing/android,signing/apple,server,public}` (absent).
