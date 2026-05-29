.PHONY: build dev install clean supabase-start supabase-stop supabase-status supabase-reset

APP_NAME := juega
APK := build/app/outputs/flutter-apk/app-release.apk

# iOS install config
IOS_UDID      ?= 00008110-000254960A79401E
APPLE_ID      ?= burner.dom@icloud.com
APPLE_PASSWORD ?=
MACVM_PATH    ?= /Users/daerean/Codes/Juega

NO_PUB ?= true
TARGET ?=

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
	if [ "$(TARGET)" = "ios" ]; then \
		flutter build ios --release --no-codesign $(PUB_FLAG) $(DART_DEFINES) && \
		cd build/ios && rm -rf Payload && mkdir -p Payload && \
		cp -R iphoneos/Runner.app Payload/ && \
		mkdir -p ipa && zip -r -y ipa/$(APP_NAME).ipa Payload && rm -rf Payload && \
		echo "✅  IPA: build/ios/ipa/$(APP_NAME).ipa"; \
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
	@if [ "$(TARGET)" = "ios" ]; then \
		if [ -z "$(APPLE_PASSWORD)" ]; then \
			echo "❌  APPLE_PASSWORD required. Pass it via: make install TARGET=ios APPLE_PASSWORD=..."; \
			exit 1; \
		fi; \
		ssh macvm "zsh -c 'source ~/.zprofile; source ~/.zshrc 2>/dev/null; export PATH; cd $(MACVM_PATH) && git stash push -m \"build_save\" 2>/dev/null; git pull; make build TARGET=ios NO_PUB=$(NO_PUB); git stash pop 2>/dev/null; true'" && \
		mkdir -p build/ios/ipa && \
		scp macvm:$(MACVM_PATH)/build/ios/ipa/$(APP_NAME).ipa build/ios/ipa/ && \
		ALTSERVER_ANISETTE_SERVER="http://127.0.0.1:6969" \
		altserver -u $(IOS_UDID) -a $(APPLE_ID) -p $(APPLE_PASSWORD) build/ios/ipa/$(APP_NAME).ipa; \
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

# ── Clean ─────────────────────────────────────────────────────────────────────

clean:
	flutter clean
	rm -rf build/ios/ipa

# ── Supabase ──────────────────────────────────────────────────────────────────
supabase-start:
	SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) \
	GOTRUE_RATE_LIMIT_EMAIL_SENT=2 \
	GOTRUE_RATE_LIMIT_SMS_SENT=2 \
	supabase start

supabase-stop:
	supabase stop

supabase-status:
	supabase status

supabase-reset:
	SMTP_PASS=$$(pass mail/juegaverif@qallariy.lat) supabase db reset
