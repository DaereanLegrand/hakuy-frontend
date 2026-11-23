# Hakuy — Project Conventions

## Supabase stack

The backend lives in the sibling `backend/` repo: one stack `supabase/` (no
testing mirror), migrations single-tree, applied by the ledger-aware
`backend/tools/apply_migrations.sh`.

- Never hand-edit generated files; author migrations and seeds directly.
- Run the backend `make check` / `make migrate` before committing backend changes.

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
integration suite `test/opt-*.sh` — run `bash test/run_all_backend.sh` from the
backend repo — plus the static Makefile gate `make test` (`test/opt-008-...`).
