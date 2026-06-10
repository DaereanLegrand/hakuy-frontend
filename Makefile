.PHONY: build dev install clean supabase-start supabase-stop supabase-status supabase-reset test-unit test-backend test-integration test-all

APP_NAME := juega
APK := build/app/outputs/flutter-apk/app-release.apk
AAB := build/app/outputs/bundle/release/app-release.aab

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
	if [ "$(PROD)" = "true" ]; then \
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
	elif [ -n "$(TARGET)" ]; then \
		flutter run $(PUB_FLAG) -d "$(TARGET)" $(DART_DEFINES); \
	else \
		flutter run $(PUB_FLAG) $(DART_DEFINES); \
	fi

# ── Install ───────────────────────────────────────────────────────────────────

install:
	@if [ "$(TARGET)" = "waydroid" ]; then \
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
