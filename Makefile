.PHONY: build dev install clean supabase-start supabase-stop supabase-status supabase-reset test-unit test-backend test-integration test-all

export PATH := /opt/homebrew/opt/ruby/bin:/Users/daerean/.local/share/gem/ruby/4.0.0/bin:$(PATH)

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

# ── Build ─────────────────────────────────────────────────────────────────────

build:
	@if [ ! -f supabase/.env.local ]; then \
		echo "❌  supabase/.env.local not found. Run 'supabase start' and copy the anon key."; \
		exit 1; \
	fi
	@set -a; . ./supabase/.env.local; set +a; \
	if [ "$(TARGET)" = "ios-adhoc" ]; then \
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

# ── Dev ───────────────────────────────────────────────────────────────────────

dev:
	@if [ ! -f supabase/.env.local ]; then \
		echo "❌  supabase/.env.local not found. Run 'supabase start' and copy the anon key."; \
		exit 1; \
	fi
	@set -a; . ./supabase/.env.local; set +a; \
	if [ "$(TARGET)" = "waydroid" ]; then \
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
		DEVICE=$$(idevice_id -l | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "❌  No iOS device connected."; \
			exit 1; \
		fi; \
		echo "📱  Running on device: $$DEVICE"; \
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
	@	if [ "$(TARGET)" = "ios-adhoc" ] || [ "$(TARGET)" = "ios-adhoc-tf" ]; then \
		IPAF="$(IPA_ADHOC)"; \
	elif [ "$(TARGET)" = "ios-release" ] || [ "$(TARGET)" = "ios-release-asc" ]; then \
		IPAF="$(IPA_RELEASE)"; \
	fi; \
	if [ -n "$${IPAF:-}" ]; then \
		if [ ! -f "$$IPAF" ]; then \
			echo "❌  IPA not found at $$IPAF. Run 'make build TARGET=$(TARGET)' first."; \
			exit 1; \
		fi; \
		DEVICE=$$(idevice_id -l | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "❌  No iOS device connected."; \
			exit 1; \
		fi; \
		echo "📱  Installing to device: $$DEVICE"; \
		ideviceinstaller -u "$$DEVICE" install "$$IPAF" && \
		echo "✅  Installed $$IPAF to device"; \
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
	@if [ "$(TARGET)" = "waydroid" ]; then \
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



# ── Clean ─────────────────────────────────────────────────────────────────────

clean:
	flutter clean

# ── Supabase (Docker Compose) ────────────────────────────────────────────────
supabase-start:
	cd supabase && SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) docker compose up -d --wait

supabase-stop:
	cd supabase && docker compose down

supabase-status:
	cd supabase && docker compose ps

supabase-reset:
	cd supabase && docker compose down && \
	rm -rf volumes/db/data volumes/storage && \
	SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) docker compose up -d --wait && \
	sh migrate.sh

# ── Tests ──────────────────────────────────────────────────────────────────

test-unit:
	flutter test test/

test-backend:
	@for f in test/opt-*.sh; do \
		echo "━━━ Running $$f ━━━"; \
		bash "$$f" || exit 1; \
	done

test-integration:
	@if [ "$(TARGET)" = "waydroid" ]; then \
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
