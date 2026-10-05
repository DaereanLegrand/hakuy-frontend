#!/usr/bin/env bash
# =============================================================================
# pre-commit.sh — the Hakuy fast pre-commit gate.
#
# Runs the FAST static gates only. The full validation matrix is CI's job
# (`make check` + `make test`); a pre-commit hook must finish in seconds, not
# minutes, or developers will bypass it.
#
# What IS enforced here (fail-fast, exit 1 on first failure):
#   1. flutter analyze     — 0 ERROR-level issues in lib/ + test/ (the info/
#      warning baseline and the known integration_test dependency gap are
#      tolerated; new errors in shipped code block the commit)
#   2. make secrets-check    — no committed secrets (tools/check_secrets.sh)
#   3. bash test/opt-008-makefile-static.sh — Makefile surface resolves
#
# Usage: bash tools/pre-commit.sh     (or via tools/hooks/pre-commit)
# Exit 0 = all gates pass, 1 = a gate failed (message printed).
# =============================================================================
set -uo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT" || exit 2

step() { printf '\n\033[1m━━━ %s\033[0m\n' "$1"; }
fail() { printf '  ❌ %s\n' "$1" >&2; }

step "1/3  flutter analyze (lib/ + test/ must be 0 error-level issues)"
# Hakuy keeps a pre-existing info/warning baseline (84 infos as of 2026-09);
# only ERROR-level findings in shipped code (lib/ + test/) block a commit.
# integration_test/ is excluded from the gate: it imports the Flutter SDK's
# integration_test package, which is NOT (yet) declared in pubspec.yaml —
# analyzer reports phantom uri_does_not_exist errors on every integration
# test (known pre-existing baseline, tracked separately). flutter analyze (not
# dart analyze) is required — dart analyze cannot resolve SDK packages.
OUT="$(flutter analyze 2>&1)"; ST=$?
ERR="$(printf '%s\n' "$OUT" | grep -E '^\s*error' | grep -E '• (lib|test)/' | wc -l | tr -d ' ')"
if [ "$ST" -ne 0 ] && [ "${ERR:-0}" -eq 0 ]; then
  # analyze exits 1 purely on the known integration_test baseline — not a gate failure.
  ST=0
fi
if [ "${ERR:-0}" -gt 0 ]; then
  printf '%s\n' "$OUT" | grep -E '^\s*error' | grep -E '• (lib|test)/'
  fail "flutter analyze: ${ERR} error-level issue(s) in lib/ or test/ — fix them before committing."
  exit 1
fi
printf '  ✅ flutter analyze clean (lib/ + test/ error-free; info/warning + integration_test baseline tolerated)\n'

step "2/3  secrets-check (committed-secret scan)"
if ! make secrets-check; then
  fail "secrets-check FAILED — a secret pattern was found in tracked files."
  exit 1
fi
printf '  ✅ secrets-check passed\n'

step "3/3  Makefile surface (test/opt-008-makefile-static.sh)"
if ! bash test/opt-008-makefile-static.sh >/dev/null; then
  fail "makefile-static gate failed — see bash test/opt-008-makefile-static.sh"
  exit 1
fi
printf '  ✅ makefile surface OK\n'

printf '\n✅  All pre-commit gates passed (fast gate: %ss).\n' "$SECONDS"
exit 0
