# Hakuy frontend — agent rules

The Flutter app **Hakuy** (`com.qallariy.hakuy`).
Detailed conventions: `.opencode/AGENTS.md`.

## Commands
- Setup: `make init` (checks `../backend/.env/testing-local.env`; there is no frontend `.env`).
- Run: `make start ENV=testing-local|testing|staging|prod` (= `make dev`). Build: `make build ENV=… TARGET=...`.
- Gates: `make check`, `make test`.
- Release (local-only, vault-gated): `make deploy ENV=staging|prod TARGET=ios|android|all TRACK=…`.

## Rules
- Simulator pickers use `tools/pick_simulator.sh` (labels `Name (UDID)`, UDID
  passed to flutter/simctl). Standard: `Admin/infra/FRONTEND-STANDARD.md`.
- Testing is backend-only; do not recreate Dart tests.
- Never kill/restart the user's `make dev`; ask them to press `r`/`R`
  (`.opencode/DEV-SERVER.md`).
- `ENV=testing-local` reads `../backend/.env/testing-local.env`; `ENV=testing|staging|prod`
  read the vault into a RAM disk (`tools/release-secrets.sh`). Never into the repo.

## Layout
`lib/features/*`, `lib/core/*`, `docs/`, `tools/`, `.opencode/`.
