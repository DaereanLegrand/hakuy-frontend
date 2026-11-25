# Hakuy frontend

Flutter app (`hakuy`, `com.qallariy.hakuy`) — GPS fitness tracking, prismas,
leaderboards and a social feed.

## Make

- `make init` → `make start ENV=…` (= `make dev`) — `ENV=testing-local` (Docker, reads `../backend/.env/testing-local.env`), `testing`/`staging`/`prod` (vault-gated release envs).
- `make build ENV=… TARGET=ios-adhoc|simulator|android|all` · `make install ENV=…` · `make signing-restore`.
- `make analyze check secrets hooks env` · `make test` (static gate + `flutter test test/tail`).
- Release (local-only, vault-gated): `make deploy ENV=testing|staging|prod TARGET=ios|android|all TRACK=… [RC=true]`.

## Docs

`docs/architecture/README.md` · `docs/frontend/README.md` ·
`docs/INSTRUCTIONS.md` · `.opencode/DEV-SERVER.md`.

## Architecture

![Architecture](docs/diagrams/architecture.svg)

## Deployment

![Deployment](docs/diagrams/deployment.svg)
