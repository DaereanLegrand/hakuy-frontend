.PHONY: build dev install clean supabase-start supabase-stop supabase-status supabase-reset

APP_NAME := juega
APK := build/app/outputs/flutter-apk/app-release.apk
AAB := build/app/outputs/bundle/release/app-release.aab
IPA := build/ios/ipa/$(APP_NAME).ipa
XARCHIVE := build/ios/archive/Runner.xcarchive

NO_PUB ?= true
TARGET ?=
PROD   ?= false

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
		flutter build ipa $(PUB_FLAG) \
			--export-options-plist ios/ExportOptions-adhoc.plist \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY" && \
		echo "✅  IPA: $(IPA)"; \
	elif [ "$(TARGET)" = "ios-release" ]; then \
		flutter build ipa $(PUB_FLAG) \
			--export-options-plist ios/ExportOptions-appstore.plist \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY" && \
		echo "✅  IPA: $(IPA)"; \
	elif [ "$(PROD)" = "true" ]; then \
		flutter build appbundle $(PUB_FLAG) \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY" && \
		echo "✅  AAB: $(AAB)"; \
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
	elif [ -n "$(TARGET)" ]; then \
		flutter run $(PUB_FLAG) -d "$(TARGET)" $(DART_DEFINES); \
	else \
		flutter run $(PUB_FLAG) $(DART_DEFINES); \
	fi

# ── Install ───────────────────────────────────────────────────────────────────

install:
	@if [ "$(TARGET)" = "ios-adhoc" ] || [ "$(TARGET)" = "ios-release" ]; then \
		if [ ! -f "$(IPA)" ]; then \
			echo "❌  IPA not found at $(IPA). Run 'make build TARGET=$(TARGET)' first."; \
			exit 1; \
		fi; \
		DEVICE=$$(idevice_id -l | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "❌  No iOS device connected."; \
			exit 1; \
		fi; \
		echo "📱  Installing to device: $$DEVICE"; \
		ideviceinstaller -u "$$DEVICE" install "$(IPA)" && \
		echo "✅  Installed $(IPA) to device"; \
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

# ── Supabase ──────────────────────────────────────────────────────────────────
supabase-start:
	SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) supabase start

supabase-stop:
	SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) supabase stop

supabase-status:
	SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) supabase status

supabase-reset:
	SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) supabase db reset
