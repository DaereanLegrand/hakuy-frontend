#!/usr/bin/env bash
# Hakuy frontend static contract: target resolution, separation, fastlane, gates.
set -uo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
MAKEFILE="$REPO/Makefile"
FAILURES=0
pass() { echo "  PASS: $*"; }
fail() { echo "  FAIL: $*"; FAILURES=$((FAILURES + 1)); }

echo "frontend makefile-static"

# ---- target resolution (ENV is required on every run/build/install verb) ----
ENV=testing-local
TARGETS="help init start build dev install build-install clean clear uninstall \
signing-restore track-guard \
check test analyze env secrets hooks ruby-toolchain \
tunnel-android tunnel-waydroid login testing-kong-register \
bundle-install"
for t in $TARGETS; do
  if make -n "$t" ENV=$ENV >/dev/null 2>&1; then pass "make -n $t"; else fail "make -n $t does not resolve"; fi
done
grep -qE '^release:' "$MAKEFILE" && pass "release target present" || fail "release target missing"
# deploy/publish support DRY_RUN (release is a plain two-build wrapper, Samay parity).
make -s deploy ENV=staging TARGET=android TRACK=internal DRY_RUN=1 >/dev/null 2>&1 && pass "deploy DRY_RUN short-circuits" || fail "deploy DRY_RUN did not short-circuit"

# ---- ENV contract: testing-local|testing|staging|prod; no PROD/TESTING input -
for e in testing-local testing staging prod; do
  if make -s env ENV=$e >/dev/null 2>&1; then pass "ENV=$e accepted"; else fail "ENV=$e rejected"; fi
done
if make -s env ENV=bogus >/dev/null 2>&1; then fail "bogus ENV accepted"; else pass "bogus ENV rejected"; fi
if make -s env ENV=testing-local PROD=true >/dev/null 2>&1; then fail "PROD is still an input"; else pass "PROD is not an input"; fi
if make -s env ENV=testing-local TESTING=true >/dev/null 2>&1; then fail "TESTING is still an input"; else pass "TESTING is not an input"; fi

# ---- legacy identity is gone -------------------------------------------------
if grep -rq "com.qallariy.juega" "$MAKEFILE" "$REPO/fastlane/Fastfile" "$REPO/tools" 2>/dev/null; then
  fail "legacy juega identity still referenced"
else
  pass "no legacy juega identity"
fi
[ -e "$REPO/tools/ios_adhoc_signing.rb" ] && fail "legacy ios_adhoc_signing.rb still present" || pass "legacy ios_adhoc_signing.rb removed"

# ---- TRACK vocabulary contract (`build ENV=…` + `deploy`) --------------------
check_track() { # label TARGET TRACK expect-zero?
  local st; make -s track-guard TARGET="$2" TRACK="$3" >/dev/null 2>&1; st=$?
  if { [ "$4" = 0 ] && [ "$st" = 0 ]; } || { [ "$4" != 0 ] && [ "$st" != 0 ]; }; then
    pass "TRACK: $1"
  else
    fail "TRACK: $1 (expected exit-nonzero=$4, got $st)"
  fi
}
check_track "ios accepts prod"              ios     prod           0
check_track "ios rejects alpha"             ios     alpha          1
check_track "android accepts production"    android production     0
check_track "android rejects external"      android external       1
check_track "TARGET=all accepts the union"  all     internal,prod  0
check_track "TARGET=all rejects TRACK=all"  all     all            1
make -s deploy TARGET=ios >/dev/null 2>&1 && fail "deploy without TRACK must fail" || pass "deploy without TRACK fails"
if grep -qE '^deploy:' "$MAKEFILE" && grep -qE '^publish:' "$MAKEFILE"; then
  pass "deploy + publish targets present"
else
  fail "deploy/publish targets missing"
fi

# ---- separation: no backend-only targets ------------------------------------
for t in stop status reset seed tunnel in-db db api \
         secrets migrate hooks test-static \
         supabase-start supabase-stop supabase-status supabase-reset supabase-init; do
  if grep -qE "^$t:" "$MAKEFILE" && [ "$t" != "secrets" ] && [ "$t" != "hooks" ]; then
    fail "backend target '$t' leaked into frontend Makefile"
  fi
done
pass "no backend-only targets defined"

# ---- standardization: legacy long names must be gone ------------------------
for t in clear-storage define-env flutter-analyze ios-signing-restore secrets-check \
         install-hooks prepare-ios test-unit test-integration test-all lint; do
  if grep -qE "^$t:" "$MAKEFILE"; then fail "legacy target '$t' still defined"; fi
done
pass "no legacy/renamed targets defined"

# ---- fastlane contract -------------------------------------------------------
FL="$REPO/fastlane/Fastfile"
# Redundant legacy release verbs must be gone (deploy/publish/release are the path).
for TGT in prepare ios-beta ios-release android-alpha android-release; do
  grep -qE "^$TGT:" "$MAKEFILE" && fail "redundant target '$TGT:' still defined" || pass "redundant target '$TGT:' removed"
done
if [ -f "$FL" ]; then
  for lane in adhoc_local track_internal track_external track_prod track_play; do
    grep -q "lane :$lane" "$FL" && pass "Fastfile defines :$lane" || fail "Fastfile missing :$lane"
  done
  for lane in beta_testflight release_appstore alpha_firebase release_play; do
    grep -q "lane :$lane" "$FL" && fail "redundant lane :$lane still defined" || pass "redundant lane :$lane removed"
  done
  grep -q 'app_identifier("com.qallariy.hakuy")' "$REPO/fastlane/Appfile" && pass "Appfile bundle id" || fail "Appfile bundle id wrong"
else
  fail "fastlane/Fastfile missing"
fi

# ---- release tooling ---------------------------------------------------------
for f in "$REPO/tools/release-secrets.sh" "$REPO/tools/ios_store_signing.rb" "$REPO/tools/ios_dev_signing.rb" "$REPO/tools/ios_google_oauth.sh" "$REPO/tools/init.sh" "$REPO/tools/check_ruby_toolchain.sh" "$REPO/tools/xcode_login.py" "$REPO/tools/pick_simulator.sh"; do
  [ -e "$f" ] && pass "exists: ${f#$REPO/}" || fail "missing: ${f#$REPO/}"
done

# ---- simulator picker (Admin/infra/FRONTEND-STANDARD.md) ---------------------
[ -x "$REPO/tools/pick_simulator.sh" ] && pass "pick_simulator.sh executable" || fail "pick_simulator.sh not executable"
grep -q 'tools/pick_simulator.sh' "$MAKEFILE" && pass "Makefile uses tools/pick_simulator.sh" || fail "Makefile does not call tools/pick_simulator.sh"
grep -q 'gum choose --header "Pick a simulator:"' "$MAKEFILE" && fail "Makefile still has an inline simulator picker" || pass "Makefile has no inline simulator picker"
if command -v python3 >/dev/null 2>&1; then
  python3 -c "import ast,sys; ast.parse(open(sys.argv[1]).read())" "$REPO/tools/xcode_login.py" 2>/dev/null && pass "python3 parse xcode_login.py" || fail "python3 parse xcode_login.py"
fi
if bash -n "$REPO/tools/check_ruby_toolchain.sh" 2>/dev/null; then pass "bash -n check_ruby_toolchain.sh"; else fail "bash -n check_ruby_toolchain.sh"; fi

# ---- shell/Ruby parse gates --------------------------------------------------
for f in "$REPO/tools/check_secrets.sh" "$REPO/tools/pre-commit.sh" "$REPO/tools/pick_tunnel_host.sh" "$REPO/tools/pick_simulator.sh" "$REPO/tools/release-secrets.sh" "$REPO/tools/ios_google_oauth.sh" "$REPO/tools/init.sh"; do
  if bash -n "$f" 2>/dev/null; then pass "bash -n $(basename "$f")"; else fail "bash -n $(basename "$f")"; fi
done
if command -v ruby >/dev/null 2>&1; then
  for f in "$REPO/fastlane/Fastfile" "$REPO/tools/ios_store_signing.rb" "$REPO/tools/ios_dev_signing.rb"; do
    if ruby -c "$f" >/dev/null 2>&1; then pass "ruby -c $(basename "$f")"; else fail "ruby -c $(basename "$f")"; fi
  done
fi
if bash -n "$0" 2>/dev/null; then pass "bash -n $(basename "$0")"; else fail "bash -n $(basename "$0")"; fi

echo ""
if [ "$FAILURES" -gt 0 ]; then echo "  $FAILURES frontend static check(s) failed."; exit 1; fi
echo "  all frontend static checks passed."
exit 0
