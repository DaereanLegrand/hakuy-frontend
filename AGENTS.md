# Hakuy frontend — agent rules

The Flutter app **Hakuy** (`com.qallariy.hakuy`).
Detailed conventions: `.opencode/AGENTS.md`.

## Commands
- Setup: `make init` (gum; writes `.env`).
- Run: `make start ENV=testing-local|testing|staging|prod` (= `make dev`). Build: `make build ENV=… TARGET=...`.
- Gates: `make check`, `make test`.
- Release (local-only, vault-gated): `make ios-beta|ios-release|android-alpha|android-release`, or `make deploy ENV=staging|prod TARGET=ios|android|all TRACK=…`.

## Rules
- Testing is backend-only; do not recreate Dart tests.
- Never kill/restart the user's `make dev`; ask them to press `r`/`R`
  (`.opencode/DEV-SERVER.md`).
- `.env` is local + gitignored; staging/prod material comes from the vault into
  a RAM disk (`tools/release-secrets.sh`), never into the repo.

## Layout
`lib/features/*`, `lib/core/*`, `docs/`, `tools/`, `.opencode/`.
