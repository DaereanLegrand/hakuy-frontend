#!/usr/bin/env bash
# Hakuy frontend static contract: target resolution, separation, fastlane, gates.
set -uo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
MAKEFILE="$REPO/Makefile"
FAILURES=0
pass() { echo "  PASS: $*"; }
fail() { echo "  FAIL: $*"; FAILURES=$((FAILURES + 1)); }

echo "frontend makefile-static"

TARGETS="help init start build dev install build-install clean clear uninstall \
prepare signing-restore \
check test analyze env secrets hooks \
ios-beta ios-release android-alpha android-release bundle-install"
for t in $TARGETS; do
  if make -n "$t" >/dev/null 2>&1; then pass "make -n $t"; else fail "make -n $t does not resolve"; fi
done
for pair in "test integration" "test all"; do
  if make -n $pair >/dev/null 2>&1; then pass "make -n $pair"; else fail "make -n $pair does not resolve"; fi
done

# Separation: no backend-only targets may be defined here.
for t in start stop status reset seed tunnel in-db db api \
         secrets migrate hooks test-static \
         supabase-start supabase-stop supabase-status supabase-reset supabase-init; do
  if grep -qE "^$t:" "$MAKEFILE" && [ "$t" != "start" ] && [ "$t" != "secrets" ] && [ "$t" != "hooks" ]; then
    fail "backend target '$t' leaked into frontend Makefile"
  fi
done
pass "no backend-only targets defined"

# Standardization: legacy long names must be gone.
for t in clear-storage define-env flutter-analyze ios-signing-restore secrets-check \
         install-hooks prepare-ios test-unit test-integration test-all lint; do
  if grep -qE "^$t:" "$MAKEFILE"; then fail "legacy target '$t' still defined"; fi
done
pass "no legacy/renamed targets defined"

FL="$REPO/fastlane/Fastfile"
for TGT in ios-beta ios-release android-alpha android-release; do
  grep -qE "^$TGT:" "$MAKEFILE" && pass "target '$TGT:' exists" || fail "target '$TGT:' missing"
done
if [ -f "$FL" ]; then
  grep -q "ios beta_testflight" "$MAKEFILE" && pass "ios-beta -> fastlane ios beta_testflight" || fail "ios-beta not wired"
  grep -q "ios release_appstore" "$MAKEFILE" && pass "ios-release -> fastlane ios release_appstore" || fail "ios-release not wired"
  grep -q 'lane :beta_testflight' "$FL" && pass "Fastfile defines :beta_testflight" || fail "Fastfile missing :beta_testflight"
  grep -q 'lane :release_appstore' "$FL" && pass "Fastfile defines :release_appstore" || fail "Fastfile missing :release_appstore"
else
  fail "fastlane/Fastfile missing"
fi

for f in "$REPO/tools/check_secrets.sh" "$REPO/tools/pre-commit.sh" "$REPO/tools/pick_tunnel_host.sh"; do
  if bash -n "$f" 2>/dev/null; then pass "bash -n $(basename "$f")"; else fail "bash -n $(basename "$f")"; fi
done
if bash -n "$0" 2>/dev/null; then pass "bash -n $0"; else fail "bash -n $0"; fi

echo ""
if [ "$FAILURES" -gt 0 ]; then echo "  $FAILURES frontend static check(s) failed."; exit 1; fi
echo "  all frontend static checks passed."
exit 0
