# Hakuy frontend

Flutter app (`hakuy`, `com.qallariy.hakuy`) — GPS fitness tracking, prismas,
leaderboards and a social feed.

## Make

- `make init` → `make start` (= `make dev`) — run against the backend chosen at init.
- `make build TARGET=ios-adhoc|simulator|android|all` · `make install` · `make prepare`.
- `make analyze check secrets hooks env` · `make test` · `make test integration` · `make test all`.
- Release (local-only, vault-gated): `make ios-beta|ios-release|android-alpha|android-release`.

## Docs

`docs/architecture/README.md` · `docs/frontend/README.md` ·
`docs/INSTRUCTIONS.md` · `.opencode/DEV-SERVER.md`.

## Architecture

![Architecture](docs/diagrams/architecture.svg)

## Deployment

![Deployment](docs/diagrams/deployment.svg)
