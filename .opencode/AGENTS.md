# Hakuy — Project Conventions

## Supabase stack

One stack: `supabase/` (no testing mirror). Migrations are a single tree.

- Never hand-edit generated files; author migrations and seeds directly.
- Run `make start` locally and `tools/check_migrations.sh` before committing.

## Commands

Run commands from the current working directory. Do **not** prefix commands
with `cd <dir> && ...`; use the command runner's working-directory option or an
absolute path instead. Only change directory when it is genuinely necessary
(for example, a tool that has no path/working-directory flag).

## Naming and provenance

Do not reference other repositories, apps, or codebases by name in source,
comments, tests, or documentation. Describe behavior on its own terms.

## Tests

There is no Dart/Flutter test suite under `test/` (the Dart tests and the UI
golden harness were deliberately removed). Verification is the backend
integration suite `test/opt-*.sh` — run `bash test/run_all_backend.sh` or
`make test-backend` — plus the static Makefile gate `test/opt-008-...`.
