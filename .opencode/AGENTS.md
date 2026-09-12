# Juega — Project Conventions

## Stack parity

"Parity" in this repository refers to exactly one relationship: the parity
between the two local Supabase stacks.

- `supabase/` — the production/dev stack.
- `supabase-testing/` — the generated testing stack.

`supabase-testing/` is always a deterministic mirror of `supabase/`. Never edit
`supabase-testing/` by hand. After changing migrations, seed files, compose
files, or `.env` in `supabase/`, regenerate the mirror and verify parity:

```bash
bash tools/sync_supabase_testing.sh
tools/check_migrations.sh
```

Do not use the word "parity" for any other relationship (repositories, other
apps, prior projects, etc.).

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
