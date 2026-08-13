.PHONY: build dev install uninstall clean prepare-ios ios-signing-restore supabase-start supabase-stop supabase-status supabase-reset test-unit test-backend test-integration test-all

export PATH := /opt/homebrew/opt/openjdk@21/bin:/opt/homebrew/opt/ruby/bin:/Users/daerean/.local/share/gem/ruby/4.0.0/bin:$(PATH)
export JAVA_HOME := /opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
# Absolute bundler for the signing-patch step (dev TARGET=ios) — the PATH
# export above covers `bundle`, but the slash-qualified binstub is safer.
BREW_BUNDLE := /opt/homebrew/opt/ruby/bin/bundle

APP_NAME := juega
APK := build/app/outputs/flutter-apk/app-release.apk
AAB := build/app/outputs/bundle/release/app-release.aab
IPA_ADHOC := build/ios/ipa/juega-adhoc.ipa
IPA_RELEASE := build/ios/ipa/juega-release.ipa

NO_PUB    ?= true
TARGET    ?=
PROD      ?= false
SKIP_STRIP ?= false

ifeq ($(NO_PUB),false)
PUB_FLAG :=
else
PUB_FLAG := --no-pub
endif

DART_DEFINES = --dart-define=LOCAL=true \
               --dart-define=SUPABASE_URL="$$SUPABASE_URL" \
               --dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"

# ── SSH Tunnel Helpers (macOS → laptop) ─────────────────────────────────
# The SSH host is resolved at runtime by tools/pick_tunnel_host.sh: the
# LOCAL-network laptop (192.168.0.200 / laptop-local) is used whenever it is
# pingable, otherwise the remote alias (laptop — e.g. Tailscale) — adb auth
# only works over the LAN path.
#
# Port scheme: every (repo, target) pair uses its own LOCAL port so waydroid
# AND android (emulator) can tunnel at the same time, and Juega (5555/5556)
# and Vive (5565/5566) can tunnel concurrently from the same Mac. The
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
	@if [ ! -f supabase/.env.local ]; then \
		echo "❌  supabase/.env.local not found. Run 'supabase start' and copy the anon key."; \
		exit 1; \
	fi
	@set -a; . ./supabase/.env.local; set +a; \
	if [ "$(TARGET)" = "all" ]; then \
		for t in ios-adhoc android; do \
			echo "━━━ build for $$t ━━━"; \
			make build TARGET=$$t || true; \
		done; \
	elif [ "$(TARGET)" = "ios-adhoc" ]; then \
		set -a; . ./fastlane/.env; set +a; \
		./bin/fastlane ios adhoc_local && \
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
			echo "   Then set the password:  pass insert juega/android/keystore-password"; \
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
		PASS_CMD="pass show juega/android/keystore-password"; \
		if ! $$PASS_CMD > /dev/null 2>&1; then \
			echo "❌  Keystore password not found. Run:  pass insert juega/android/keystore-password"; \
			exit 1; \
		fi; \
		flutter build appbundle $(PUB_FLAG) \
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
# NOTE: the ios branch calls `make prepare-ios` with a LITERAL `make`, not
# $(MAKE) — GNU make -n EXECUTES recipe lines containing $(MAKE) (recursive-
# make tracing), which would run prepare-ios under any dry-run (same lesson
# as Vive's opt-008 gate).

dev:
	@if [ ! -f supabase/.env.local ]; then \
		echo "❌  supabase/.env.local not found. Run 'supabase start' and copy the anon key."; \
		exit 1; \
	fi
	@set -a; . ./supabase/.env.local; set +a; \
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
	elif [ "$(TARGET)" = "ios" ]; then \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "❌  No iOS device connected."; \
			exit 1; \
		fi; \
		echo "📱  Running on device: $$DEVICE"; \
		make prepare-ios; \
		make ios-signing-restore; \
		cp ios/Runner.xcodeproj/project.pbxproj /tmp/juega-pbxproj.bak && \
		trap 'make ios-signing-restore 2>/dev/null' EXIT INT TERM HUP; \
		TEAM=$$(grep -m1 'DEVELOPMENT_TEAM = ' ios/Runner.xcodeproj/project.pbxproj | awk '{print $$3}'); \
		$(BREW_BUNDLE) exec ruby tools/ios_dev_signing.rb apply "$$TEAM"; \
		if [ -n "$$TMUX" ]; then \
			echo "⚠️  You are inside tmux — macOS Local Network (mDNS) grants do NOT propagate through the tmux server, so Dart VM discovery will fail with 'No route to host' (errno 65). Detach and run directly in the terminal: tmux detach, then make dev TARGET=ios."; \
		fi; \
		flutter run $(PUB_FLAG) -d "$$DEVICE" $(DART_DEFINES); \
	elif [ "$(TARGET)" = "simulator" ]; then \
		SIMULATOR=$$(xcrun simctl list devices booted | grep -Eo '[0-9A-F]{8}-([0-9A-F]{4}-){3}[0-9A-F]{12}' | head -1); \
		if [ -z "$$SIMULATOR" ]; then \
			echo "❌  No booted simulator found. Open Simulator.app first."; \
			exit 1; \
		fi; \
		echo "📱  Running on simulator: $$SIMULATOR"; \
		flutter run $(PUB_FLAG) -d "$$SIMULATOR" $(DART_DEFINES); \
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
		$(call tunnel-android, adb -s localhost:$(TUNNEL_ANDROID_PORT) shell pm clear com.qallariy.juega); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, adb -s localhost:$(TUNNEL_WAYDROID_PORT) shell pm clear com.qallariy.juega); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		adb connect "$$IP:5555" && adb -s "$$IP:5555" shell pm clear com.qallariy.juega; \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | grep -o 'emulator-[0-9]*' | head -1); \
		if [ -n "$$DEV" ]; then \
			adb -s "$$DEV" shell pm clear com.qallariy.juega; \
		else \
			adb -d shell pm clear com.qallariy.juega; \
		fi; \
	else \
		adb shell pm clear com.qallariy.juega; \
	fi

# Uninstall the app from the targeted device(s). TARGET=all uninstalls from
# every reachable device: android (emulator), waydroid (tunnel), ios-adhoc
# (physical iPhone), simulator. Individual targets work like install/clear.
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
		$(call tunnel-android, if adb -s localhost:$(TUNNEL_ANDROID_PORT) shell pm list packages com.qallariy.juega 2>/dev/null | grep -q com.qallariy.juega; then adb -s localhost:$(TUNNEL_ANDROID_PORT) uninstall com.qallariy.juega; else echo "⚠️  com.qallariy.juega not installed on android — nothing to do."; fi); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, if adb -s localhost:$(TUNNEL_WAYDROID_PORT) shell pm list packages com.qallariy.juega 2>/dev/null | grep -q com.qallariy.juega; then adb -s localhost:$(TUNNEL_WAYDROID_PORT) uninstall com.qallariy.juega; else echo "⚠️  com.qallariy.juega not installed on waydroid — nothing to do."; fi); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		if [ -z "$$IP" ]; then echo "⚠️  waydroid not running — skipped."; else adb connect "$$IP:5555" && if adb -s "$$IP:5555" shell pm list packages com.qallariy.juega 2>/dev/null | grep -q com.qallariy.juega; then adb -s "$$IP:5555" uninstall com.qallariy.juega; else echo "⚠️  com.qallariy.juega not installed on waydroid — nothing to do."; fi; fi; \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | awk 'NR>1 && $$2=="device" {print $$1; exit}'); \
		if [ -z "$$DEV" ]; then \
			echo "⚠️  no Android device/emulator available — skipped."; \
		elif adb -s "$$DEV" shell pm list packages com.qallariy.juega 2>/dev/null | grep -q com.qallariy.juega; then \
			adb -s "$$DEV" uninstall com.qallariy.juega; \
		else \
			echo "⚠️  com.qallariy.juega not installed on $$DEV — nothing to do."; \
		fi; \
	elif [ "$(TARGET)" = "ios" ] || [ "$(TARGET)" = "ios-adhoc" ]; then \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "⚠️  no iOS device connected — skipped."; \
		else \
			echo "📱  Uninstalling com.qallariy.juega from device: $$DEVICE"; \
			ideviceinstaller -u "$$DEVICE" uninstall com.qallariy.juega && \
			echo "✅  Uninstalled com.qallariy.juega from device $$DEVICE"; \
		fi; \
	elif [ "$(TARGET)" = "simulator" ]; then \
		DEV=$$(xcrun simctl list devices booted | grep -Eo '[0-9A-F]{8}-([0-9A-F]{4}-){3}[0-9A-F]{12}' | head -1); \
		if [ -z "$$DEV" ]; then \
			echo "⚠️  no booted simulator — skipped."; \
		elif ! xcrun simctl get_app_container "$$DEV" com.qallariy.juega >/dev/null 2>&1; then \
			echo "⚠️  com.qallariy.juega not installed on simulator — nothing to do."; \
		else \
			echo "📱  Uninstalling com.qallariy.juega from simulator: $$DEV"; \
			xcrun simctl uninstall "$$DEV" com.qallariy.juega && \
			echo "✅  Uninstalled com.qallariy.juega from simulator $$DEV"; \
		fi; \
	else \
		echo "❌  TARGET=$(TARGET) unknown for uninstall. Use: all, android, waydroid, ios, ios-adhoc, simulator."; \
		exit 1; \
	fi

# Restore the iOS project's signing (the adhoc/Manual state) after a
# `dev TARGET=ios` debug run patched it to Automatic signing (get-task-allow).
# From the fixed backup when present, else from git HEAD — a killed flutter
# run can never leave the debug patch in place (adb-free, commit-safe).
ios-signing-restore:
	@if [ -f /tmp/juega-pbxproj.bak ]; then \
		cp /tmp/juega-pbxproj.bak ios/Runner.xcodeproj/project.pbxproj && \
		rm -f /tmp/juega-pbxproj.bak && \
		echo "✅  ios signing restored from backup"; \
	else \
		git checkout HEAD -- ios/Runner.xcodeproj/project.pbxproj && \
		echo "✅  ios signing restored from HEAD (adhoc/Manual state)"; \
	fi



# ── Clean ─────────────────────────────────────────────────────────────────────

clean:
	flutter clean

# ── Supabase (Docker Compose) ────────────────────────────────────────────────
supabase-start:
	cd supabase && SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) docker compose up -d --wait && \
	docker compose exec -T db psql -U postgres -c "SELECT public.update_daily_prisma_seed();" -q

supabase-stop:
	cd supabase && docker compose down

supabase-status:
	cd supabase && docker compose ps

supabase-reset:
	cd supabase && docker compose down && \
	rm -rf volumes/storage && \
	docker volume rm supabase_db-data 2>/dev/null || true && \
	SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) docker compose up -d --wait && \
	sh migrate.sh

# ── Tests ──────────────────────────────────────────────────────────────────

test-unit:
	@if [ ! -f supabase/.env.local ]; then \
		echo "❌  supabase/.env.local not found. Run 'supabase start' and copy the anon key."; \
		exit 1; \
	fi
	@set -a; . ./supabase/.env.local; set +a; \
	flutter test test/ $(DART_DEFINES)

test-backend:
	@for f in test/opt-*.sh; do \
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
