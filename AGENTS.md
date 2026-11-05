# Hakuy frontend — agent rules

The Flutter app **Hakuy** (`com.qallariy.hakuy`); split from `Juega`.
Detailed conventions: `.opencode/AGENTS.md`.

## Commands
- Setup: `make init` (gum; writes `.env`).
- Run: `make start ENV=testing-local|testing|prod` (= `make dev`). Build: `make build ENV=… TARGET=...`.
- Gates: `make check`, `make test`.
- Release (local-only, vault-gated): `make ios-beta|ios-release|android-alpha|android-release`.

## Rules
- Testing is backend-only; do not recreate Dart tests.
- Never kill/restart the user's `make dev`; ask them to press `r`/`R`
  (`.opencode/DEV-SERVER.md`).
- iOS ad-hoc builds under the legacy `com.qallariy.juega` identity until the
  Apple org migration completes (`tools/ios_adhoc_signing.rb`).

## Layout
`lib/features/*`, `lib/core/*`, `docs/`, `tools/`, `.opencode/`.
