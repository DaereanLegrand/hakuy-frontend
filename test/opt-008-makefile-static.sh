#!/usr/bin/env bash
# Hakuy frontend static contract: target resolution, fastlane, gate syntax.
set -uo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
MAKEFILE="$REPO/Makefile"
FAILURES=0
pass() { echo "  PASS: $*"; }
fail() { echo "  FAIL: $*"; FAILURES=$((FAILURES + 1)); }

echo "frontend makefile-static"

TARGETS="help init start build dev install build-install clean clear-storage uninstall \
prepare-ios ios-signing-restore \
lint check test test-unit test-integration test-all \
flutter-analyze define-env secrets-check install-hooks \
ios-beta ios-release android-alpha android-release bundle-install"
for t in $TARGETS; do
  if make -n "$t" >/dev/null 2>&1; then pass "make -n $t"; else fail "make -n $t does not resolve"; fi
done

# Separation: no backend-only targets may be defined here.
for t in supabase-start supabase-stop supabase-status supabase-reset supabase-init \
         supabase-db-test supabase-backend-tests supabase-stack-check \
         supabase-testing-start supabase-testing-reset in-db; do
  if grep -qE "^$t:" "$MAKEFILE"; then fail "backend target '$t' leaked into frontend Makefile"; fi
done
pass "no backend-only targets defined"

FL="$REPO/fastlane/Fastfile"
for TGT in ios-beta ios-release android-alpha android-release; do
  grep -qE "^$TGT:" "$MAKEFILE" && pass "target '$TGT:' exists" || fail "target '$TGT:' missing"
done
if [ -f "$FL" ]; then
  grep -q "ios adhoc_testflight" "$MAKEFILE" && pass "ios-beta -> fastlane ios adhoc_testflight" || fail "ios-beta not wired"
  grep -q "ios release_appstore" "$MAKEFILE" && pass "ios-release -> fastlane ios release_appstore" || fail "ios-release not wired"
  grep -q 'lane :adhoc_testflight' "$FL" && pass "Fastfile defines :adhoc_testflight" || fail "Fastfile missing :adhoc_testflight"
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
