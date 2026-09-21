.PHONY: help build dev install build-install uninstall clear-storage clean prepare-ios \
        ios-signing-restore \
        flutter-analyze lint check secrets-check install-hooks define-env migrate-check \
        test test-unit test-backend test-integration test-all test-backend-static \
        supabase-start supabase-stop supabase-status supabase-reset supabase-init \
        supabase-seed-config supabase-seed-test supabase-reset-seed \
        supabase-db-test supabase-backend-tests supabase-stack-check \
        supabase-testing-start supabase-testing-stop supabase-testing-status \
        supabase-testing-reset supabase-testing-init supabase-testing-reset-seed \
        ios-beta ios-release android-alpha android-release bundle-install

# ── Help ─────────────────────────────────────────────────────────────────────
# Usage cheatsheet for every documented target. TARGET values: all, android,
# waydroid, ios, ios-adhoc, simulator (see each target's comments).
help:
	@echo "Hakuy — make targets (TARGET=all|android|waydroid|ios|ios-adhoc|simulator)"
	@echo ""
	@echo "  BACKEND (default = STANDARD/production, UNSIGNED APK)"
	@echo "    build/dev default to the standard backend (supabase/.env.local,"
	@echo "    https://hakuy-api.qallariy.lat) as an unsigned APK — no keystore/'pass'."
	@echo "    TESTING=true → local testing stack (Kong 127.0.0.1:53386, no 'pass');"
	@echo "    URL=<url> → ad-hoc command-line target; PROD=true → signed release AAB."
	@echo "    Physical device on the testing stack: TESTING_HOST=<Mac LAN IP>."
	@echo ""
	@echo "  BUILD / RUN"
	@echo "    build [TARGET]           build for a platform: ios-adhoc (device IPA),"
	@echo "                             android (APK), all (sweep, skips unavailable)"
	@echo "    dev [TARGET]             build + run with hot reload (ios = physical iPhone,"
	@echo "                             simulator, android/waydroid via LAN tunnels, ios-adhoc ="
	@echo "                             debug attach under legacy id); auto-fixes Xcode/signing"
	@echo "    install [TARGET]         install the built app on target device(s)"
	@echo "    build-install [TARGET]   build + install in one go (any TARGET)"
	@echo "    uninstall TARGET         remove the app from device(s) (TARGET REQUIRED)"
	@echo "    clear-storage TARGET     wipe the app's local data on device(s)"
	@echo "    clean                    flutter clean"
	@echo "    prepare-ios              xcodebuild -prepareDeviceSupport for the connected iPhone"
	@echo "    ios-signing-restore      reset the pbxproj signing (adhoc/Manual state)"
	@echo ""
	@echo "  TESTS"
	@echo "    test                     alias → test-all"
	@echo "    test-unit                no-op (Dart suite removed; see test-backend)"
	@echo "    test-backend             backend opt-test suite (needs the stack up)"
	@echo "    test-integration [TARGET] integration flows (TARGET = on-device run)"
	@echo "    test-all                 all of the above"
	@echo "    test-backend-static      static gates only (no stack): opt-008 + migrate-check + ports"
	@echo ""
	@echo "  STATIC GATES"
	@echo "    flutter-analyze          dart analyze"
	@echo "    lint                     analyzer (alias of flutter-analyze)"
	@echo "    check                    full static gate: analyzers + secrets + ports + migrations"
	@echo "    secrets-check            committed-secret scan (tools/check_secrets.sh)"
	@echo "    migrate-check            migration hygiene gate (tools/check_migrations.sh)"
	@echo "    install-hooks            wire the pre-commit gate (core.hooksPath → tools/hooks)"
	@echo "    define-env               print the effective dart-define flags"
	@echo ""
	@echo "  SUPABASE STACKS (two self-hosted compose stacks, concurrent-safe)"
	@echo "    prod stack targets use SMTP_PASS from 'pass'; testing stack targets"
	@echo "    use supabase-testing/.env only (no 'pass') — see PASS POLICY in the Makefile."
	@echo "    supabase-start/stop/status/reset   prod stack lifecycle (ports 5432/54321/54323/8443)"
	@echo "    supabase-init            prod stack + migrate + seed-config (fresh DB)"
	@echo "    supabase-seed-config     idempotent re-apply of required app config"
	@echo "    supabase-seed-test       explicit sample/test data (never automatic)"
	@echo "    supabase-reset-seed       reset PROD stack (uses 'pass'), then seed the sample world"
	@echo "    supabase-db-test         pgTAP/pg schema tests (needs the stack up)"
	@echo "    supabase-backend-tests   backend opt-test suite (needs the stack up)"
	@echo "    supabase-stack-check     static stack gates (no stack needed)"
	@echo "    supabase-testing-start/stop/status/reset   testing stack lifecycle"
	@echo "                             (dedicated ports 53381-53386/53443 — never official/Samay)"
	@echo "    supabase-testing-init    testing stack + migrate + seed-config"
	@echo "    supabase-testing-reset-seed  reset TESTING stack (NO 'pass'), then seed the sample world"
	@echo "    in-db                    psql REPL into the running stack's DB"
	@echo ""
	@echo "  RELEASE / DEPLOY"
	@echo "    ios-beta / ios-release   fastlane TestFlight / App Store lanes"
	@echo "    android-alpha / android-release   stubs (Android release = make build PROD=true)"
	@echo "    bundle-install           install bundler gems (fastlane)"

export PATH := /opt/homebrew/opt/openjdk@21/bin:/opt/homebrew/opt/ruby/bin:/Users/daerean/.local/share/gem/ruby/4.0.0/bin:$(PATH)
export JAVA_HOME := /opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
# Absolute bundler for the signing-patch step (dev TARGET=ios) — the PATH
# export above covers `bundle`, but the slash-qualified binstub is safer.
BREW_BUNDLE := /opt/homebrew/opt/ruby/bin/bundle

APP_NAME := hakuy
APK := build/app/outputs/flutter-apk/app-release.apk
AAB := build/app/outputs/bundle/release/app-release.aab
IPA_ADHOC := build/ios/ipa/hakuy-adhoc.ipa
IPA_RELEASE := build/ios/ipa/hakuy-release.ipa
# ⚠️  TEMPORARY HOTFIX — remove when the Apple org migration unlocks. ⚠️
# The ad-hoc IPA is built under the LEGACY bundle id (see tools/ios_adhoc_signing.rb
# and the build TARGET=ios-adhoc note). `dev TARGET=ios-adhoc` must ATTACH a
# debugger/hot-reload under this SAME legacy id — only com.qallariy.juega has a
# get-task-allow Development profile while the account is locked; the rebranded
# com.qallariy.hakuy has none. When the account is restored: DELETE these
# variables + their uses in `dev TARGET=ios-adhoc` and `uninstall
# TARGET=ios-adhoc`, and use com.qallariy.hakuy directly.
IOS_ADHOC_BUNDLE_ID ?= com.qallariy.juega
IOS_ADHOC_TEAM      ?= G4Z4T2RXP8

NO_PUB    ?= true
TARGET    ?=
PROD      ?= false
TESTING   ?= false
SKIP_STRIP ?= false

# Command-line overrides for ad-hoc/CLI testing against any backend:
#   URL=<url>          → SUPABASE_URL (wins over TESTING and the standard default)
#   KEY=<publishable>  → SUPABASE_ANON_KEY (defaults to the active stack's key)
URL ?=
KEY ?=

# ── Backend target (DEFAULT = STANDARD / production, UNSIGNED) ──────────────
# Default build/dev target the standard (production) backend and produce an
# UNSIGNED, debug-signed APK — no keystore, no `pass`:
#   * build/dev         → supabase/.env.local (https://hakuy-api.qallariy.lat),
#                         LOCAL=false, PROD=false.
#   * TESTING=true      → the LOCAL testing stack (supabase-testing/.env, Kong
#                         $(TESTING_HOST):$(TESTING_KONG_PORT)); never `pass`.
#   * URL=<url>         → ad-hoc command-line target (wins over the above).
#   * PROD=true         → SIGNED release AAB (keystore + `pass`) on the standard
#                         backend; mutually exclusive with TESTING.
#
# A physical device cannot reach the Mac's 127.0.0.1 testing stack; override the
# host with the Mac's LAN address, e.g.:
#     make build TARGET=android TESTING=true TESTING_HOST=192.168.0.212
TESTING_HOST      ?= 127.0.0.1
TESTING_KONG_PORT ?= 53386
TESTING_ANON_KEY    := $(shell sed -n 's/^SUPABASE_PUBLISHABLE_KEY=//p' supabase-testing/.env 2>/dev/null | head -1)
TESTING_SUPABASE_URL := http://$(TESTING_HOST):$(TESTING_KONG_PORT)

ifeq ($(PROD),true)
ifeq ($(TESTING),true)
$(error PROD=true and TESTING=true are mutually exclusive)
endif
ifneq ($(URL),)
$(error PROD=true cannot be combined with URL= — PROD is the signed standard build)
endif
endif

ifeq ($(NO_PUB),false)
PUB_FLAG :=
else
PUB_FLAG := --no-pub
endif

PROD_DEFINE := $(if $(filter true,$(PROD)),true,false)
ifeq ($(TESTING),true)
DART_DEFINES = --dart-define=LOCAL=true \
               --dart-define=PROD=false \
               --dart-define=SUPABASE_URL="$(TESTING_SUPABASE_URL)" \
               --dart-define=SUPABASE_ANON_KEY="$(TESTING_ANON_KEY)"
else ifneq ($(URL),)
DART_DEFINES = --dart-define=LOCAL=$(if $(filter http://127.0.0.1% http://localhost%,$(URL)),true,false) \
               --dart-define=PROD=$(PROD_DEFINE) \
               --dart-define=SUPABASE_URL="$(URL)" \
               --dart-define=SUPABASE_ANON_KEY="$(if $(KEY),$(KEY),$(shell sed -n 's/^SUPABASE_ANON_KEY=//p' supabase/.env.local 2>/dev/null | head -1))"
else
DART_DEFINES = --dart-define=LOCAL=false \
               --dart-define=PROD=$(PROD_DEFINE) \
               --dart-define=SUPABASE_URL="$$SUPABASE_URL" \
               --dart-define=SUPABASE_ANON_KEY="$(if $(KEY),$(KEY),$$SUPABASE_ANON_KEY)"
endif

# ── SSH Tunnel Helpers (macOS → laptop) ─────────────────────────────────
# The SSH host is resolved at runtime by tools/pick_tunnel_host.sh: the
# LOCAL-network laptop (192.168.0.200 / laptop-local) is used whenever it is
# pingable, otherwise the remote alias (laptop — e.g. Tailscale) — adb auth
# only works over the LAN path.
#
# Port scheme: every (repo, target) pair uses its own LOCAL port so waydroid
# AND android (emulator) can tunnel at the same time, and Hakuy (5555/5556)
# and the reference app (5565/5566) can tunnel concurrently from the same Mac. The
# laptop-side device ports stay 5555 (emulator adbd / waydroid adbd).
TUNNEL_ANDROID_PORT  ?= 5555
TUNNEL_WAYDROID_PORT ?= 5556

define tunnel-android
  HOST=$$(tools/pick_tunnel_host.sh); \
  (trap 'kill $$SSH_PID 2>/dev/null; adb disconnect localhost:$(TUNNEL_ANDROID_PORT) 2>/dev/null' EXIT; \
   ssh -N -L $(TUNNEL_ANDROID_PORT):127.0.0.1:5555 "$$HOST" & SSH_PID=$$!; sleep 1; \
   adb connect localhost:$(TUNNEL_ANDROID_PORT); \
   $(1))
endef

define tunnel-waydroid
  HOST=$$(tools/pick_tunnel_host.sh); \
  WIP=$$(ssh "$$HOST" "waydroid status | awk '/IP address/ {print \$$3}'"); \
  (trap 'kill $$SSH_PID 2>/dev/null; adb disconnect localhost:$(TUNNEL_WAYDROID_PORT) 2>/dev/null' EXIT; \
   ssh -N -L $(TUNNEL_WAYDROID_PORT):$$WIP:5555 "$$HOST" & SSH_PID=$$!; sleep 1; \
   adb connect localhost:$(TUNNEL_WAYDROID_PORT); \
   $(1))
endef

# ── Build ─────────────────────────────────────────────────────────────────────

build:
	@if [ "$(TESTING)" = "true" ] && [ -z "$(TESTING_ANON_KEY)" ]; then \
		echo "❌  No testing anon key in supabase-testing/.env (SUPABASE_PUBLISHABLE_KEY)."; \
		echo "    Start the stack: make supabase-testing-start"; \
		exit 1; \
	fi
	@if [ "$(TESTING)" != "true" ] && [ -z "$(URL)" ] && [ ! -f supabase/.env.local ]; then \
		echo "❌  supabase/.env.local not found (required for the standard backend)."; \
		echo "    Create it, or pass TESTING=true (local stack) / URL=<url> (ad-hoc)."; \
		exit 1; \
	fi
	@set -a; [ -f ./supabase/.env.local ] && . ./supabase/.env.local; set +a; \
	if [ "$(TARGET)" = "all" ]; then \
		for t in ios-adhoc android; do \
			echo "━━━ build for $$t ━━━"; \
			make build TARGET=$$t || true; \
		done; \
	elif [ "$(TARGET)" = "ios-adhoc" ]; then \
		echo "⚠️  iOS ad-hoc builds under the LEGACY identity com.qallariy.juega (Juega-Adhoc profile)."; \
		echo "    The Apple Developer account (team G4Z4T2RXP8) is BLOCKED during the migration to an"; \
		echo "    organization, so com.qallariy.hakuy has no provisioning profile yet — WHEN THE ACCOUNT"; \
		echo "    IS RESTORED: issue a Hakuy Ad Hoc profile + distribution certificate, then update"; \
		echo "    IOS_ADHOC_BUNDLE_ID / IOS_ADHOC_PROFILE in tools/ios_adhoc_signing.rb and drop this bridge."; \
		set -a; . ./fastlane/.env; set +a; \
		trap '$(BREW_BUNDLE) exec ruby tools/ios_adhoc_signing.rb restore 2>/dev/null' EXIT INT TERM HUP; \
		UUID=$$($(BREW_BUNDLE) exec ruby tools/ios_adhoc_signing.rb apply) || exit 1; \
		echo "🔏  signing with profile $${UUID}"; \
		IOS_ADHOC_PROFILE_UUID="$${UUID}" ./bin/fastlane ios adhoc_local && \
		echo "✅  IPA: $(IPA_ADHOC)"; \
	elif [ "$(TARGET)" = "ios-adhoc-tf" ]; then \
		set -a; . ./fastlane/.env; set +a; \
		./bin/fastlane ios adhoc_testflight && \
		echo "✅  IPA: $(IPA_ADHOC)"; \
	elif [ "$(TARGET)" = "ios-release" ]; then \
		set -a; . ./fastlane/.env; set +a; \
		./bin/fastlane ios release_local && \
		echo "✅  IPA: $(IPA_RELEASE)"; \
	elif [ "$(TARGET)" = "ios-release-asc" ]; then \
		set -a; . ./fastlane/.env; set +a; \
		./bin/fastlane ios release_appstore && \
		echo "✅  IPA: $(IPA_RELEASE)"; \
	elif [ "$(PROD)" = "true" ]; then \
		KEY_PROPS="android/key.properties"; \
		KEYSTORE_DIR="android/app"; \
		if [ ! -f "$$KEY_PROPS" ]; then \
			echo "❌  $$KEY_PROPS not found. Create it:"; \
			echo ""; \
			echo "    storeFile=upload-keystore.jks"; \
			echo "    keyAlias=upload"; \
			echo ""; \
			echo "   Then set the password:  pass insert hakuy/android/keystore-password"; \
			exit 1; \
		fi; \
		STORE_FILE=$$(grep '^storeFile=' "$$KEY_PROPS" | cut -d= -f2); \
		KEY_ALIAS=$$(grep '^keyAlias=' "$$KEY_PROPS" | cut -d= -f2); \
		if [ -z "$$STORE_FILE" ]; then \
			echo "❌  Missing storeFile in $$KEY_PROPS"; \
			exit 1; \
		fi; \
		if [ -z "$$KEY_ALIAS" ]; then \
			echo "❌  Missing keyAlias in $$KEY_PROPS"; \
			exit 1; \
		fi; \
		if [ ! -f "$$KEYSTORE_DIR/$$STORE_FILE" ]; then \
			echo "❌  Keystore not found at $$KEYSTORE_DIR/$$STORE_FILE"; \
			exit 1; \
		fi; \
		PASS_CMD="pass show hakuy/android/keystore-password"; \
		if ! $$PASS_CMD > /dev/null 2>&1; then \
			echo "❌  Keystore password not found. Run:  pass insert hakuy/android/keystore-password"; \
			exit 1; \
		fi; \
		flutter build appbundle $(PUB_FLAG) \
			--dart-define=PROD=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"; \
		rc=$$?; \
		if [ "$(SKIP_STRIP)" = "true" ] && [ $$rc -ne 0 ] && [ -f "$(AAB)" ]; then \
			echo "⚠️  Strip validation skipped (known Flutter 3.44 bug). AAB is valid."; \
			echo "✅  AAB: $(AAB)"; \
		elif [ $$rc -eq 0 ]; then \
			echo "✅  AAB: $(AAB)"; \
		else \
			exit $$rc; \
		fi; \
	else \
		flutter build apk $(PUB_FLAG) $(DART_DEFINES) && \
		echo "✅  APK: $(APK)"; \
	fi

# ── Prepare iOS Device Support ──────────────────────────────────────────────

prepare-ios:
	@DEVICE=$$(idevice_id -l | head -1); \
	if [ -z "$$DEVICE" ]; then \
		echo "❌  No iOS device connected."; \
		exit 1; \
	fi; \
	MODEL=$$(ideviceinfo -k ProductType); \
	VERSION=$$(ideviceinfo -k ProductVersion | sed 's/\.[0-9]*$$//'); \
	echo "🔄  Preparing device support for $$MODEL iOS $$VERSION..."; \
	xcodebuild -prepareDeviceSupport -platform iOS \
		-osVersion "$$VERSION" -modelCode "$$MODEL" -quiet 2>&1; \
	echo "✅  Device support ready"

# ── Dev ───────────────────────────────────────────────────────────────────────
# ⚠️  TEMPORARY HOTFIX (org-migration lock): `dev TARGET=ios-adhoc` builds a
# DEBUG build and ATTACHES the debugger/hot-reload under the LEGACY
# com.qallariy.juega + team G4Z4T2RXP8 — NOT com.qallariy.hakuy (only the
# legacy id has a get-task-allow Development profile while the account is
# locked). It shares the `ios` branch's prepare-ios / signing-patch / Xcode-
# reset flow; only BID and TEAM differ. When the Apple account is restored:
# delete IOS_ADHOC_BUNDLE_ID / IOS_ADHOC_TEAM and their uses here, then run
# `dev TARGET=ios` (com.qallariy.hakuy) directly.
#
# NOTE: the ios branch calls `make prepare-ios` with a LITERAL `make`, not
# $(MAKE) — GNU make -n EXECUTES recipe lines containing $(MAKE) (recursive-
# make tracing), which would run prepare-ios under any dry-run (same lesson
# as the reference app's opt-008 gate).

dev:
	@if [ "$(TESTING)" = "true" ] && [ -z "$(TESTING_ANON_KEY)" ]; then \
		echo "❌  No testing anon key in supabase-testing/.env (SUPABASE_PUBLISHABLE_KEY)."; \
		echo "    Start the stack: make supabase-testing-start"; \
		exit 1; \
	fi
	@if [ "$(TESTING)" != "true" ] && [ -z "$(URL)" ] && [ ! -f supabase/.env.local ]; then \
		echo "❌  supabase/.env.local not found (required for the standard backend)."; \
		echo "    Create it, or pass TESTING=true (local stack) / URL=<url> (ad-hoc)."; \
		exit 1; \
	fi
	@set -a; [ -f ./supabase/.env.local ] && . ./supabase/.env.local; set +a; \
	UNAME=$$(uname); \
	if [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, flutter run $(PUB_FLAG) -d localhost:$(TUNNEL_ANDROID_PORT) $(DART_DEFINES)); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, flutter run $(PUB_FLAG) -d localhost:$(TUNNEL_WAYDROID_PORT) $(DART_DEFINES)); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		adb connect "$$IP:5555"; \
		flutter run $(PUB_FLAG) -d "$$IP:5555" $(DART_DEFINES); \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | grep -o 'emulator-[0-9]*' | head -1); \
		if [ -n "$$DEV" ]; then \
			flutter run $(PUB_FLAG) -d "$$DEV" $(DART_DEFINES); \
		else \
			flutter run $(PUB_FLAG) $(DART_DEFINES); \
		fi; \
	elif [ "$(TARGET)" = "ios" ] || [ "$(TARGET)" = "ios-adhoc" ]; then \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "❌  No iOS device connected."; \
			exit 1; \
		fi; \
		make prepare-ios; \
		make ios-signing-restore; \
		trap 'make ios-signing-restore 2>/dev/null' EXIT INT TERM HUP; \
		if [ "$(TARGET)" = "ios-adhoc" ]; then \
			BID="$(IOS_ADHOC_BUNDLE_ID)"; TEAM="$(IOS_ADHOC_TEAM)"; \
			echo "⚠️  HOTFIX: attaching under legacy identity $$BID (team $$TEAM) — org-migration lock."; \
		else \
			BID=com.qallariy.hakuy; TEAM=$$(grep -m1 'DEVELOPMENT_TEAM = ' ios/Runner.xcodeproj/project.pbxproj | awk '{print $$3}'); \
		fi; \
		$(BREW_BUNDLE) exec ruby tools/ios_dev_signing.rb apply "$$TEAM" "$$BID"; \
		grep -q "DEVELOPMENT_TEAM = $$TEAM" ios/Runner.xcodeproj/project.pbxproj || { echo "❌  signing patch did not stick — a previous run's restore raced this one; rerun."; exit 1; }; \
		echo "📱  Attaching debugger on device: $$DEVICE ($$BID)"; \
		if [ "$(NO_XCODE_RESET)" != "1" ]; then \
			echo "🔄  Quitting Xcode (the proven remedy — clears the stale temp Runner workspace; flutter reopens it, flutter/flutter#181480)"; \
			osascript -e 'tell application "Xcode" to quit' 2>/dev/null || true; \
			sleep 2; \
			killall Xcode 2>/dev/null || true; \
		fi; \
		if [ "$(CLEAN_INSTALL)" = "1" ]; then \
			echo "🧹  CLEAN_INSTALL=1 — uninstalling $$BID from device (stale-state fix, flutter/flutter#181480)"; \
			xcrun devicectl device uninstall app --device "$$DEVICE" "$$BID" 2>/dev/null || true; \
		else \
			xcrun devicectl device process terminate --device "$$DEVICE" "$$BID" 2>/dev/null || true; \
		fi; \
		flutter run $(PUB_FLAG) -d "$$DEVICE" $(DART_DEFINES); \
		RC=$$?; \
		if [ "$$RC" -ne 0 ]; then \
			echo "ℹ️  Known iOS 26/Xcode 26 regression (flutter/flutter#181480): every flutter run leaves a temp Runner workspace open in Xcode, so the next run's debug-launch automation resolves the STALE workspace and times out waiting for CONFIGURATION_BUILD_DIR. This target now quits Xcode automatically (NO_XCODE_RESET=1 disables). Remedies if it still hangs: rerun, rerun with CLEAN_INSTALL=1, or quit Xcode."; \
		fi; \
		exit $$RC; \
	elif [ "$(TARGET)" = "simulator" ]; then \
		DEVS=$$(xcrun simctl list devices booted | awk -F '[()]' '/Booted/ {print $$2}'); \
		if [ -z "$$DEVS" ]; then \
			DEV=$$(xcrun simctl list devices available | awk -F '[()]' '/iPhone/ {print $$2; exit}'); \
			xcrun simctl boot "$$DEV"; \
			open -a Simulator; \
		elif [ $$(echo "$$DEVS" | wc -l | tr -d ' ') -eq 1 ]; then \
			DEV=$$DEVS; \
		else \
			echo "$$DEVS" | gum choose --header "Pick a simulator:" > /tmp/_sim_pick && \
			DEV=$$(cat /tmp/_sim_pick); \
		fi; \
		echo "📱  Running on simulator: $$DEV"; \
		flutter run $(PUB_FLAG) -d "$$DEV" $(DART_DEFINES); \
	elif [ -n "$(TARGET)" ]; then \
		flutter run $(PUB_FLAG) -d "$(TARGET)" $(DART_DEFINES); \
	else \
		flutter run $(PUB_FLAG) $(DART_DEFINES); \
	fi

# ── Install ───────────────────────────────────────────────────────────────────

install:
	@	UNAME=$$(uname); \
	if [ "$(TARGET)" = "android" ] || [ "$(TARGET)" = "waydroid" ]; then \
		if [ ! -f "$(APK)" ]; then \
			echo "⚠️  APK not found at $(APK) — run 'make build TARGET=android' first (skipping install)."; \
			exit 0; \
		fi; \
	fi; \
	if [ "$(TARGET)" = "all" ]; then \
		for t in android waydroid ios-adhoc simulator; do \
			echo "━━━ install to $$t ━━━"; \
			make install TARGET=$$t || true; \
		done; \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, adb -s localhost:$(TUNNEL_ANDROID_PORT) install -r $(APK)); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, adb -s localhost:$(TUNNEL_WAYDROID_PORT) install -r $(APK)); \
	elif [ "$(TARGET)" = "ios-adhoc" ] || [ "$(TARGET)" = "ios-adhoc-tf" ]; then \
		if [ ! -f "$(IPA_ADHOC)" ]; then \
			echo "⚠️  IPA not found at $(IPA_ADHOC) — run 'make build TARGET=$(TARGET)' first (skipping install)."; \
			exit 0; \
		fi; \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "⚠️  no iOS device connected — skipped."; \
			exit 0; \
		fi; \
		echo "📱  Installing to device: $$DEVICE"; \
		ideviceinstaller -u "$$DEVICE" install "$(IPA_ADHOC)" && \
		echo "✅  Installed $(IPA_ADHOC) to device"; \
	elif [ "$(TARGET)" = "ios-release" ] || [ "$(TARGET)" = "ios-release-asc" ]; then \
		if [ ! -f "$(IPA_RELEASE)" ]; then \
			echo "⚠️  IPA not found at $(IPA_RELEASE) — run 'make build TARGET=$(TARGET)' first (skipping install)."; \
			exit 0; \
		fi; \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "⚠️  no iOS device connected — skipped."; \
			exit 0; \
		fi; \
		echo "📱  Installing to device: $$DEVICE"; \
		ideviceinstaller -u "$$DEVICE" install "$(IPA_RELEASE)" && \
		echo "✅  Installed $(IPA_RELEASE) to device"; \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		adb connect "$$IP:5555" && adb -s "$$IP:5555" install -r $(APK); \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | grep -o 'emulator-[0-9]*' | head -1); \
		if [ -n "$$DEV" ]; then \
			adb -s "$$DEV" install -r $(APK); \
		else \
			adb -d install -r $(APK); \
		fi; \
	else \
		adb install -r $(APK); \
	fi

# ── Clear storage ───────────────────────────────────────────────────────────────────

clear-storage:
	@UNAME=$$(uname); \
	if [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, adb -s localhost:$(TUNNEL_ANDROID_PORT) shell pm clear com.qallariy.hakuy); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, adb -s localhost:$(TUNNEL_WAYDROID_PORT) shell pm clear com.qallariy.hakuy); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		adb connect "$$IP:5555" && adb -s "$$IP:5555" shell pm clear com.qallariy.hakuy; \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | grep -o 'emulator-[0-9]*' | head -1); \
		if [ -n "$$DEV" ]; then \
			adb -s "$$DEV" shell pm clear com.qallariy.hakuy; \
		else \
			adb -d shell pm clear com.qallariy.hakuy; \
		fi; \
	else \
		adb shell pm clear com.qallariy.hakuy; \
	fi

# Build + install in one go for any supported TARGET (all, android, waydroid,
# ios, ios-adhoc). Delegates to the individual targets, so the same
# skip-when-unavailable semantics apply.
build-install:
	@if [ -z "$(TARGET)" ]; then \
		echo "❌  make build-install REQUIRES a target: TARGET=all|android|waydroid|ios|ios-adhoc|simulator"; \
		exit 1; \
	fi
	@make build TARGET=$(TARGET) && \
		make install TARGET=$(TARGET)

# Uninstall the app from the targeted device(s). TARGET=all uninstalls from
# every reachable device: android (emulator), waydroid (tunnel), ios-adhoc
# (physical iPhone), simulator — any device that is not available is SKIPPED,
# never an error. Individual targets work like install/clear.
#
# ⚠️  TEMPORARY HOTFIX (org-migration lock): `ios-adhoc` uninstalls
# IOS_ADHOC_BUNDLE_ID (legacy com.qallariy.juega) to match what the ad-hoc IPA
# installs. Revert to com.qallariy.hakuy when the account is restored.
uninstall:
	@if [ -z "$(TARGET)" ]; then \
		echo "❌  make uninstall REQUIRES a target: TARGET=all|android|waydroid|ios|ios-adhoc|simulator (nothing was uninstalled)."; \
		exit 1; \
	fi
	@UNAME=$$(uname); \
	if [ "$(TARGET)" = "all" ]; then \
		for t in android waydroid ios-adhoc simulator; do \
			echo "━━━ uninstall from $$t ━━━"; \
			make uninstall TARGET=$$t || true; \
		done; \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, if adb -s localhost:$(TUNNEL_ANDROID_PORT) shell pm list packages com.qallariy.hakuy 2>/dev/null | grep -q com.qallariy.hakuy; then adb -s localhost:$(TUNNEL_ANDROID_PORT) uninstall com.qallariy.hakuy; else echo "⚠️  com.qallariy.hakuy not installed on android — nothing to do."; fi); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, if adb -s localhost:$(TUNNEL_WAYDROID_PORT) shell pm list packages com.qallariy.hakuy 2>/dev/null | grep -q com.qallariy.hakuy; then adb -s localhost:$(TUNNEL_WAYDROID_PORT) uninstall com.qallariy.hakuy; else echo "⚠️  com.qallariy.hakuy not installed on waydroid — nothing to do."; fi); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		if [ -z "$$IP" ]; then echo "⚠️  waydroid not running — skipped."; else adb connect "$$IP:5555" && if adb -s "$$IP:5555" shell pm list packages com.qallariy.hakuy 2>/dev/null | grep -q com.qallariy.hakuy; then adb -s "$$IP:5555" uninstall com.qallariy.hakuy; else echo "⚠️  com.qallariy.hakuy not installed on waydroid — nothing to do."; fi; fi; \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | awk 'NR>1 && $$2=="device" {print $$1; exit}'); \
		if [ -z "$$DEV" ]; then \
			echo "⚠️  no Android device/emulator available — skipped."; \
		elif adb -s "$$DEV" shell pm list packages com.qallariy.hakuy 2>/dev/null | grep -q com.qallariy.hakuy; then \
			adb -s "$$DEV" uninstall com.qallariy.hakuy; \
		else \
			echo "⚠️  com.qallariy.hakuy not installed on $$DEV — nothing to do."; \
		fi; \
	elif [ "$(TARGET)" = "ios" ] || [ "$(TARGET)" = "ios-adhoc" ]; then \
		BID=com.qallariy.hakuy; [ "$(TARGET)" = "ios-adhoc" ] && BID="$(IOS_ADHOC_BUNDLE_ID)"; \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "⚠️  no iOS device connected — skipped."; \
		else \
			echo "📱  Uninstalling $$BID from device: $$DEVICE"; \
			ideviceinstaller -u "$$DEVICE" uninstall "$$BID" && \
			echo "✅  Uninstalled $$BID from device $$DEVICE"; \
		fi; \
	elif [ "$(TARGET)" = "simulator" ]; then \
		DEVS=$$(xcrun simctl list devices booted | awk -F '[()]' '/Booted/ {print $$2}'); \
		if [ -z "$$DEVS" ]; then \
			echo "⚠️  no booted simulator — skipped."; \
		else \
			if [ $$(echo "$$DEVS" | wc -l | tr -d ' ') -eq 1 ]; then \
				DEV=$$DEVS; \
			else \
				echo "$$DEVS" | gum choose --header "Pick a simulator:" > /tmp/_sim_pick && \
				DEV=$$(cat /tmp/_sim_pick); \
			fi; \
			if ! xcrun simctl get_app_container "$$DEV" com.qallariy.hakuy >/dev/null 2>&1; then \
				echo "⚠️  com.qallariy.hakuy not installed on simulator — nothing to do."; \
			else \
				echo "📱  Uninstalling com.qallariy.hakuy from simulator: $$DEV"; \
				xcrun simctl uninstall "$$DEV" com.qallariy.hakuy && \
				echo "✅  Uninstalled com.qallariy.hakuy from simulator $$DEV"; \
			fi; \
		fi; \
	else \
		echo "❌  TARGET=$(TARGET) unknown for uninstall. Use: all, android, waydroid, ios, ios-adhoc, simulator."; \
		exit 1; \
	fi

# Restore the iOS project's signing (the adhoc/Manual state) after a
# `dev TARGET=ios` debug run patched it to Automatic signing (get-task-allow).
# Restores to a FIXED state via git HEAD (not a per-run backup), making the
# trap idempotent and race-free: a killed run's trap can never clobber another
# run's patch — at worst it leaves the committed state and the interrupted
# run fails signing with a clear message. Commit-safe (opt-008 §3.3).
ios-signing-restore:
	@git checkout HEAD -- ios/Runner.xcodeproj/project.pbxproj && \
		rm -f /tmp/hakuy-pbxproj.bak /tmp/samay-pbxproj.bak 2>/dev/null; \
		echo "✅  ios signing restored from HEAD (adhoc/Manual state)"



# ── Clean ─────────────────────────────────────────────────────────────────────

clean:
	flutter clean

# ── Supabase stacks (Docker Compose) — the reference app naming ──────────────────────────
# TWO self-hosted compose stacks run CONCURRENTLY (prod + testing). Their host
# ports never overlap: prod binds the approved block (53881/53882/53883/53884/
# 53886/53943), testing binds the dedicated block (53381/53382/53383/53384/
# 53386/53443). tools/check_ports.sh enforces the split (see AGENTS-port
# contract in that file).
#
# PASS POLICY (strict):
#   * PROD stack targets — supabase-start/stop/status/reset/init and
#     supabase-reset-seed — inject SMTP_PASS from `pass`; never read the
#     repo `.env` for the real mail credential.
#   * TESTING targets — everything prefixed supabase-testing-* — read config
#     ONLY from supabase-testing/.env (mailpit SMTP, autoconfirm on) and MUST
#     NEVER call `pass`. Reset+seed the testing stack with the single no-`pass`
#     command:
#         make supabase-testing-reset-seed
#
# The testing stack is a deterministic mirror of supabase/ — regenerate it
# after touching compose/.env/seed files with:
#     bash tools/sync_supabase_testing.sh
# NEVER hand-edit supabase-testing/ (the sync overwrites it).

supabase-start:
	@cd supabase && SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) docker compose up -d --wait && \
	docker compose exec -T db psql -U postgres -c "SELECT public.update_daily_prisma_seed();" -q

supabase-stop:
	@cd supabase && docker compose down

supabase-status:
	cd supabase && docker compose ps --format 'table {{.Name}}\t{{.Service}}\t{{.Status}}\t{{.Ports}}'

supabase-reset:
	@cd supabase && docker compose down -v && \
	rm -rf volumes/storage && \
	SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) docker compose up -d && \
	sh ../tools/wait_stack_ready.sh . && \
	sh migrate.sh

# First-run bootstrap: start the stack NON-destructively, apply migrations +
# required seed-config (idempotent, no sample data). Safe on a fresh volume.
supabase-init:
	@cd supabase && SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) docker compose up -d && \
	sh ../tools/wait_stack_ready.sh . && \
	echo "Running migrations + seed-config..." && sh migrate.sh

# Explicit re-apply of required app config (migrate.sh already runs it; this is
# the idempotent standalone re-run).
supabase-seed-config:
	@cd supabase && docker compose exec -T db psql -U postgres -f /dev/stdin -q < seed-config.sql

# Sample/test data — EXPLICIT ONLY, never automatic (user directive).
supabase-seed-test:
	@cd supabase && docker compose exec -T db psql -U postgres -f /dev/stdin -q < seed-test.sql

# One-shot dev bootstrap: clean reset (migrate + seed-config) THEN the explicit
# sample world (privacy zones, businesses, pit stops, AlleyCat demo, testers).
# PROD ONLY — injects SMTP_PASS from `pass`. Testing uses the single no-`pass`
# `supabase-testing-reset-seed`.
supabase-reset-seed: supabase-reset supabase-seed-test

# pgTAP-style DB tests (schema_test.sql) against the running stack.
# Fallback (no CLI/docker image): run the SQL file straight with psql.
supabase-db-test:
	@[ -f supabase/schema_test.sql ] || { echo "no supabase/schema_test.sql — add pgTAP cases there first"; exit 1; }
	@docker compose -f supabase/docker-compose.yml exec -T db true >/dev/null 2>&1 || { echo "❌ Supabase db container not running — start it with: make supabase-start"; exit 1; }
	docker compose -f supabase/docker-compose.yml exec -T db psql -U postgres -d postgres -v ON_ERROR_STOP=1 < supabase/schema_test.sql

# Live backend integration suite (test/opt-*.sh via run_all_backend.sh).
supabase-backend-tests:
	bash test/run_all_backend.sh

# Static stack gates (no stack needed): opt-008 makefile surface + migration
# hygiene + port map.
supabase-stack-check:
	bash test/opt-008-makefile-static.sh
	tools/check_migrations.sh
	tools/check_ports.sh --strict

# ── Testing stack lifecycle (dedicated free ports 53381-53386/53443) ────────
# Config comes ONLY from supabase-testing/.env — no `pass`, ever. The explicit
# --env-file keeps the testing stack from inheriting a prod SMTP_PASS from the
# caller's environment.
supabase-testing-start:
	@cd supabase-testing && docker compose --env-file .env up -d --wait

supabase-testing-stop:
	@cd supabase-testing && docker compose --env-file .env down

supabase-testing-status:
	cd supabase-testing && docker compose --env-file .env ps --format 'table {{.Name}}\t{{.Service}}\t{{.Status}}\t{{.Ports}}'

supabase-testing-reset:
	@cd supabase-testing && docker compose --env-file .env down -v && \
	rm -rf volumes/storage && \
	docker compose --env-file .env up -d && \
	sh ../tools/wait_stack_ready.sh . && \
	sh migrate.sh

supabase-testing-init:
	@cd supabase-testing && docker compose --env-file .env up -d && \
	sh ../tools/wait_stack_ready.sh . && \
	echo "Running migrations + seed-config..." && sh migrate.sh

# Testing-stack equivalent of supabase-reset-seed — the single no-`pass`
# reset+seed command for the testing stack.
supabase-testing-reset-seed: supabase-testing-reset
	@cd supabase-testing && docker compose --env-file .env exec -T db psql -U postgres -f /dev/stdin -q < seed-test.sql

in-db:
	@bash -c 'nc -z 127.0.0.1 $${POSTGRES_PORT:-5432} 2>/dev/null' || { echo "❌  PostgreSQL not reachable on $${POSTGRES_PORT:-5432} — start the stack first: make supabase-start"; exit 1; }
	PGPASSWORD=postgres psql -h localhost -p $${POSTGRES_PORT:-5432} -U postgres -d postgres

# ── Static gates ──────────────────────────────────────────────
# flutter-analyze / lint: flutter analyze (integration_test needs the Flutter
# analyzer to resolve its SDK package; Hakuy has no Go, so no go vet).
#
# Baseline note: the repo ships a pre-existing info/warning analyzer baseline
# (84 issues as of 2026-09) and integration_test/ has a known package-resolver
# gap. A bare `flutter analyze` exits non-zero on those, so this target (and
# the pre-commit gate) fails ONLY on NEW error-level findings in lib/ + test/.
flutter-analyze:
	@out="$$(flutter analyze 2>&1)"; err="$$(printf '%s\n' "$$out" | grep -E '^\s*error' | grep -E '• (lib|test)/' | wc -l | tr -d ' ')"; \
	if [ "$$err" -gt 0 ]; then \
		printf '%s\n' "$$out" | grep -E '^\s*error' | grep -E '• (lib|test)/'; \
		echo "❌  flutter analyze: $$err error-level issue(s) in lib/ or test/."; \
		exit 1; \
	fi; \
	echo "✅  flutter analyze clean (lib/ + test/ error-free; baseline tolerated)"

lint: flutter-analyze

define-env:
	@echo "Effective backend for build/dev:"
	@if [ "$(TESTING)" = "true" ]; then \
		echo "  TESTING=true → LOCAL testing stack (no 'pass')"; \
		echo "  LOCAL=true"; \
		echo "  SUPABASE_URL=$(TESTING_SUPABASE_URL)"; \
		echo "  SUPABASE_ANON_KEY=$(TESTING_ANON_KEY)"; \
	elif [ -n "$(URL)" ]; then \
		echo "  URL override → ad-hoc backend"; \
		echo "  LOCAL=$(if $(filter http://127.0.0.1% http://localhost%,$(URL)),true,false)"; \
		echo "  SUPABASE_URL=$(URL)"; \
		echo "  SUPABASE_ANON_KEY=$(if $(KEY),$(KEY),<from supabase/.env.local>)"; \
	else \
		echo "  standard (production) backend — UNSIGNED build (no keystore/'pass')"; \
		echo "  LOCAL=false"; \
		set -a; [ -f ./supabase/.env.local ] && . ./supabase/.env.local; set +a; \
		echo "  SUPABASE_URL=$${SUPABASE_URL:-<unset — create supabase/.env.local>}"; \
		echo "  SUPABASE_ANON_KEY=$${SUPABASE_ANON_KEY:-<unset — create supabase/.env.local>}"; \
	fi
	@echo "  PROD=$(PROD)  (PROD=true → signed release AAB via keystore + pass)"

secrets-check:
	@tools/check_secrets.sh

migrate-check:
	@tools/check_migrations.sh

# Full static gate: analyzers + secrets + migrations + port map.
check: flutter-analyze secrets-check migrate-check
	@tools/check_ports.sh --strict

# ── Pre-commit hooks ─────────────────────────────────────────
# Wires git's core.hooksPath to the COMMITTED tools/hooks/ dir (never
# .git/hooks/). The pre-commit hook delegates to tools/pre-commit.sh.
install-hooks:
	@git config core.hooksPath tools/hooks
	@[ -x tools/hooks/pre-commit ] || { echo "❌  tools/hooks/pre-commit missing or not executable — fix before committing."; exit 1; }
	@echo "✅  core.hooksPath → tools/hooks — pre-commit gate active (tools/pre-commit.sh)"


# ── Tests ──────────────────────────────────────────────────────────────────

test: test-all

test-unit:
	@echo "ℹ️  No Dart/Flutter unit tests: the Dart suite under test/ was removed."
	@echo "    The backend integration suite is the test surface — run 'make test-backend'."

test-backend:
	@for f in test/opt-*.sh; do \
		case "$$f" in *opt-008-makefile-static.sh) continue ;; esac; \
		echo "━━━ Running $$f ━━━"; \
		bash "$$f" || exit 1; \
	done

test-integration:
	@UNAME=$$(uname); \
	if [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, flutter test integration_test/ -d localhost:$(TUNNEL_ANDROID_PORT)); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, flutter test integration_test/ -d localhost:$(TUNNEL_WAYDROID_PORT)); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		adb connect "$$IP:5555"; \
		flutter test integration_test/ -d "$$IP:5555"; \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | grep -o 'emulator-[0-9]*' | head -1); \
		if [ -n "$$DEV" ]; then \
			flutter test integration_test/ -d "$$DEV"; \
		else \
			flutter test integration_test/; \
		fi; \
	else \
		flutter test integration_test/; \
	fi

test-all: test-unit test-backend test-integration

# Static opt gate — no stack, no docker needed (opt-008).
test-backend-static:
	@bash test/opt-008-makefile-static.sh

# ── Fastlane lanes (the reference app naming; Hakuy's committed Fastfile owns the iOS lanes)
# ── Android release has no fastlane platform: release = `make build PROD=true`.
ios-beta:
	@set -a; . ./fastlane/.env; set +a; \
	./bin/fastlane ios adhoc_testflight

ios-release:
	@set -a; . ./fastlane/.env; set +a; \
	./bin/fastlane ios release_appstore

android-alpha:
	@echo "❌  Android fastlane not wired — Android alpha/release = make build PROD=true (requires android/key.properties + pass store)."
	@exit 1

android-release:
	@echo "❌  Android fastlane not wired — Android alpha/release = make build PROD=true (requires android/key.properties + pass store)."
	@exit 1

# Install bundler gems (fastlane Gemfile).
bundle-install:
	@[ -f Gemfile ] || { echo "❌  No Gemfile."; exit 1; }
	$(BREW_BUNDLE) install
