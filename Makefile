# Hakuy frontend — Flutter app.
.PHONY: help init start build dev install build-install uninstall clear clean prepare \
        signing-restore env analyze check secrets hooks guard-local guard-env guard-release track-guard deploy publish \
        test integration all \
        ios-beta ios-release android-alpha android-release bundle-install

export PATH := /opt/homebrew/opt/openjdk@21/bin:/opt/homebrew/opt/ruby/bin:/Users/daerean/.local/share/gem/ruby/4.0.0/bin:$(PATH)
export JAVA_HOME := /opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
BREW_BUNDLE := /opt/homebrew/opt/ruby/bin/bundle

APP_NAME := hakuy
APP_ID   := com.qallariy.hakuy
# Vault fetch/wipe helper for staging/prod builds (all-or-nothing).
RELEASE_SECRETS ?= tools/release-secrets.sh
# RAM disk for the vault material (marker-gated, wiped on exit).
RAM_DIR             ?= /Volumes/QallariyRAM
PROD_DEFINES        ?= $(RAM_DIR)/dart_defines.env
EXPORT_OPTIONS      ?= $(RAM_DIR)/ExportOptions.plist

NO_PUB     ?= true
TARGET     ?=
SKIP_STRIP ?= false

# Single environment selector; ENV is explicit and has no default.
#   testing-local — local Docker stack (127.0.0.1:53386)
#   testing       — hosted testing API (API_TESTING_URL)
#   staging       — vault-gated staging release
#   prod          — vault-gated production release
RELEASE := $(filter staging prod,$(ENV))
PROD    := $(if $(RELEASE),true,false)
TESTING := $(if $(filter testing-local,$(ENV)),true,false)
BUILD_MODE     ?= $(if $(RELEASE),release,debug)
# Android product flavor (build.gradle.kts flavorDimensions "env"): `dev` for
# testing-local/testing (AGP reserves the "test" prefix), else the ENV value.
ANDROID_FLAVOR ?= $(if $(RELEASE),$(ENV),dev)
# Compile define for the app.
APP_ENV := $(if $(filter prod,$(ENV)),prod,$(if $(filter staging,$(ENV)),staging,dev))
# iOS export method for `build ENV=staging|prod TARGET=ios`: store (App Store
# Connect, default) or ad-hoc (an on-device ad-hoc IPA). MODE=adhoc shorthand.
MODE ?= store
IOS_EXPORT_METHOD ?= $(if $(filter adhoc,$(MODE)),ad-hoc,app-store-connect)

APK := build/app/outputs/flutter-apk/app-$(ANDROID_FLAVOR)-$(BUILD_MODE).apk
IPA_ADHOC := build/ios/ipa/$(APP_NAME)-adhoc.ipa
IPA_RELEASE := build/ios/ipa/$(APP_NAME)-release.ipa

ifneq ($(filter command line environment,$(origin PROD)),)
$(error PROD is not an input; use ENV=testing-local|testing|staging|prod)
endif
ifneq ($(filter command line environment,$(origin TESTING)),)
$(error TESTING is not an input; use ENV=testing-local)
endif

IOS_DEVELOPMENT_TEAM ?= $(shell sed -n 's/^IOS_DEVELOPMENT_TEAM=//p' .env.local 2>/dev/null | head -1)

# Qallariy tiles token (anti-hotlink guard; see .env.example). Read from
# .env or override with TILES_TOKEN=... ; passed as a dart-define.
TILES_TOKEN ?= $(shell sed -n 's/^TILES_TOKEN=//p' .env 2>/dev/null | head -1)

# Store-native release tracks (for `build ENV=staging|prod` + `deploy`). TRACK is
# a comma-separated list; there is NO TRACK=all. Vocabularies are per-TARGET and
# are NOT interchangeable:
#   ios:     internal external prod
#   android: internal alpha beta production
TRACK ?=
IOS_TRACKS     := internal external prod
ANDROID_TRACKS := internal alpha beta production
TRACK_REQUIRED ?= false

# Backend selection: ENV drives everything; these are internal aliases.
TESTING_HOST      ?= 127.0.0.1
TESTING_KONG_PORT ?= $(shell sed -n 's/^KONG_HTTP_PORT=\([0-9]*\).*/\1/p' ../backend/supabase/.env 2>/dev/null | head -1)
ifeq ($(strip $(TESTING_KONG_PORT)),)
TESTING_KONG_PORT := 53386
endif
# The local stack's anon key is registered by kong.yml (HS256) — no mint step.
TESTING_ANON_KEY    := $(shell sed -n 's/^SUPABASE_ANON_KEY=//p' ../backend/supabase/.env 2>/dev/null | head -1 | tr -d '"')
TESTING_SUPABASE_URL := http://$(TESTING_HOST):$(TESTING_KONG_PORT)

API_TESTING_URL := $(shell sed -n 's/^API_TESTING_URL=//p' .env 2>/dev/null | head -1)
API_TESTING_URL := $(if $(API_TESTING_URL),$(API_TESTING_URL),https://hakuy-api-testing.qallariy.lat)

ifeq ($(NO_PUB),false)
PUB_FLAG :=
else
PUB_FLAG := --no-pub
endif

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

define waydroid-preflight
command -v waydroid >/dev/null 2>&1 || { echo "waydroid CLI not found."; exit 1; }; WS=$$(waydroid status 2>/dev/null || true); echo "$$WS" | grep -Eq 'Container:[[:space:]]*RUNNING' || { echo "Waydroid container not RUNNING."; exit 1; }; WIP=$$(echo "$$WS" | awk '/IP address:/ {print $$3}'); [ -n "$$WIP" ] || { echo "Waydroid has no session IP yet."; exit 1; }; echo "$$WIP"
endef

# ── Resolved env defines — ONE source per ENV, used by dev + non-store builds ─
#   testing-local → local Docker stack (:$(TESTING_KONG_PORT)) + the stack anon key
#   testing       → .env verbatim (written by `make init`)
#   staging/prod  → vault app-build profile (staging-apple / staging-android)
ENV_DEFINES = $(if $(filter true,$(TESTING)),--dart-define=LOCAL=true --dart-define=PROD=false --dart-define=SUPABASE_URL=$(TESTING_SUPABASE_URL) --dart-define=SUPABASE_ANON_KEY=$(TESTING_ANON_KEY) --dart-define=TILES_TOKEN=$(TILES_TOKEN) --dart-define=APP_ENV=$(APP_ENV),$(if $(RELEASE),--dart-define-from-file=$(PROD_DEFINES) --dart-define=LOCAL=false --dart-define=PROD=$(PROD) --dart-define=APP_ENV=$(APP_ENV),--dart-define-from-file=.env --dart-define=LOCAL=false --dart-define=PROD=false --dart-define=APP_ENV=$(APP_ENV) --dart-define=TILES_TOKEN=$(TILES_TOKEN)))

# Android/Waydroid dev run command. It ALWAYS pins the selected flavor.
ANDROID_RUN = flutter run --flavor $(ANDROID_FLAVOR) $(PUB_FLAG) $(ENV_DEFINES)

define load-env
set -a; [ -r ./.env.local ] && . ./.env.local || true; [ -r ./.env ] && . ./.env || true; set +a
endef

ENV_TARGETS := init dev start build build-install install env deploy publish
$(ENV_TARGETS): guard-env
guard-env:
	@case "$(ENV)" in testing-local|testing|staging|prod) ;; *) echo "ENV is required: testing-local|testing|staging|prod"; exit 2;; esac

guard-release:
	@case "$(ENV)" in staging|prod) ;; *) echo "ENV=staging|prod required"; exit 2;; esac
deploy publish: guard-release

help:
	@echo "Hakuy frontend — ENV=<testing-local|testing|staging|prod> required"
	@echo "  BUILD/RUN: build dev install build-install uninstall clear clean prepare signing-restore"
	@echo "  ENV:       testing-local (Docker) | testing (tunnel) | staging|prod (vault)"
	@echo "  GATES:     analyze check secrets hooks env"
	@echo "  TESTS:     test   test integration   test all"
	@echo "  RELEASE:   ios-beta ios-release android-alpha android-release bundle-install"
	@echo "  TRACKS:    deploy TARGET=ios|android|all TRACK=<list>  (build honours TRACK too)"
	@echo "  IOS MODE:  build ENV=prod|staging TARGET=ios MODE=store|adhoc"

env:
	@echo "ENV=$(ENV)"
	@echo "config: $(if $(filter true,$(TESTING)),local stack (:$(TESTING_KONG_PORT)),$(if $(RELEASE),vault profile ($(ENV)),.env))"
	@echo "APP_ENV=$(APP_ENV) ANDROID_FLAVOR=$(ANDROID_FLAVOR) BUILD_MODE=$(BUILD_MODE)"
	@echo "ENV_DEFINES=$(ENV_DEFINES)"

init:
	@bash tools/init.sh

start: dev

# ── Flutter ──────────────────────────────────────────────────────────────────
build: guard-local
	$(load-env)
	@if [ "$(TESTING)" = "true" ] && [ -z "$(TESTING_ANON_KEY)" ]; then \
		echo "No anon key in ../backend/supabase/.env (SUPABASE_ANON_KEY). Run 'make -C ../backend init'."; exit 1; \
	fi
	@if [ "$(TESTING)" != "true" ] && [ ! -f .env ]; then \
		echo ".env not found (required for the standard backend)."; exit 1; \
	fi
	@if [ "$(TARGET)" = "all" ]; then \
		for t in ios-adhoc simulator android; do \
			echo "build for $$t"; \
			make build TARGET=$$t ENV="$(ENV)" NO_PUB=$(NO_PUB) || true; \
		done; \
	elif [ "$(TARGET)" = "ios" ] && [ "$(PROD)" != "true" ]; then \
		flutter build ios --release --no-codesign $(PUB_FLAG) $(ENV_DEFINES) && \
		cd build/ios && rm -rf Payload && mkdir Payload && \
		cp -R iphoneos/Runner.app Payload/ && \
		mkdir -p ipa && zip -r -y ipa/$(APP_NAME).ipa Payload && rm -rf Payload && \
		echo "IPA: build/ios/ipa/$(APP_NAME).ipa"; \
	elif [ "$(TARGET)" = "ios-adhoc" ]; then \
		[ -n "$(RELEASE)" ] && { echo "ENV=$(ENV): use 'make build ENV=$(ENV) TARGET=ios MODE=adhoc' for a vault-signed ad-hoc IPA."; exit 1; }; \
		IOS_DEVELOPMENT_TEAM="$(IOS_DEVELOPMENT_TEAM)" \
		SUPABASE_URL="$(TESTING_SUPABASE_URL)" \
		SUPABASE_ANON_KEY="$(TESTING_ANON_KEY)" \
		./bin/fastlane ios adhoc_local && \
		echo "IPA: $(IPA_ADHOC)"; \
	elif [ "$(TARGET)" = "simulator" ]; then \
		flutter build ios --simulator $(PUB_FLAG) $(ENV_DEFINES) && \
		echo "Simulator app: build/ios/iphonesimulator/Runner.app"; \
	elif [ "$(TARGET)" = "android" ] && [ "$(PROD)" = "true" ]; then \
		[ -x "$(RELEASE_SECRETS)" ] || { echo "ENV=staging|prod needs executable $(RELEASE_SECRETS) (vault fetch/wipe)."; exit 1; }; \
		android_cleanup() { rm -f android/app/src/$(ANDROID_FLAVOR)/google-services.json; $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; }; \
		trap android_cleanup EXIT INT TERM HUP; \
		$(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; \
		$(RELEASE_SECRETS) fetch android $(ENV); \
		[ -f "$(PROD_DEFINES)" ] || { echo "vault '$(ENV)/android' profile yielded no $(PROD_DEFINES)."; exit 1; }; \
		KEYSTORE_PROPERTIES="$(RAM_DIR)/keystore.properties"; \
		KEYSTORE_PROPERTIES="$$KEYSTORE_PROPERTIES" flutter build appbundle --release --flavor $(ANDROID_FLAVOR) $(PUB_FLAG) --dart-define-from-file="$(PROD_DEFINES)" --dart-define=APP_ENV=$(APP_ENV) && \
		KEYSTORE_PROPERTIES="$$KEYSTORE_PROPERTIES" flutter build apk --release --flavor $(ANDROID_FLAVOR) $(PUB_FLAG) --dart-define-from-file="$(PROD_DEFINES)" --dart-define=APP_ENV=$(APP_ENV) && \
		echo "AAB: build/app/outputs/bundle/$(ANDROID_FLAVOR)Release/app-$(ANDROID_FLAVOR)-release.aab" && \
		echo "APK: $(APK)"; \
	elif [ "$(TARGET)" = "ios" ] && [ "$(PROD)" = "true" ]; then \
		[ -x "$(RELEASE_SECRETS)" ] || { echo "ENV=staging|prod needs executable $(RELEASE_SECRETS) (vault fetch/wipe)."; exit 1; }; \
		PBX_BACKUP=""; PLIST_BACKUP=""; \
		cleanup() { \
			[ -n "$$PBX_BACKUP" ] && cp "$$PBX_BACKUP" ios/Runner.xcodeproj/project.pbxproj; \
			[ -n "$$PLIST_BACKUP" ] && tools/ios_google_oauth.sh restore "$$PLIST_BACKUP" >/dev/null 2>&1; \
			$(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; \
		}; \
		trap cleanup EXIT INT TERM HUP; \
		$(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; \
		IOS_EXPORT_METHOD="$(IOS_EXPORT_METHOD)" $(RELEASE_SECRETS) fetch apple $(ENV); \
		[ -f "$(EXPORT_OPTIONS)" ] || { echo "vault '$(ENV)/apple' profile yielded no $(EXPORT_OPTIONS)."; exit 1; }; \
		[ -f "$(PROD_DEFINES)" ] || { echo "vault '$(ENV)/apple' profile yielded no $(PROD_DEFINES)."; exit 1; }; \
		[ -f "$(RAM_DIR)/provisioning-profile.mobileprovision" ] || { echo "vault '$(ENV)/apple' profile yielded no provisioning-profile.mobileprovision."; exit 1; }; \
		IOS_GID=$$(cat "$(RAM_DIR)/google-oauth-ios-client-id" 2>/dev/null || true); \
		PROF_NAME=$$(security cms -D -i "$(RAM_DIR)/provisioning-profile.mobileprovision" | plutil -extract Name raw -); \
		PROF_TEAM=$$(security cms -D -i "$(RAM_DIR)/provisioning-profile.mobileprovision" | plutil -extract TeamIdentifier.0 raw -); \
		PBX_BACKUP=$$(mktemp); cp ios/Runner.xcodeproj/project.pbxproj "$$PBX_BACKUP"; \
		$(BREW_BUNDLE) exec ruby tools/ios_store_signing.rb apply "$$PROF_TEAM" "$$PROF_NAME" && \
		grep -q "DEVELOPMENT_TEAM = $$PROF_TEAM" ios/Runner.xcodeproj/project.pbxproj || { echo "store signing patch did not stick (profile '$$PROF_NAME', team '$$PROF_TEAM')."; exit 1; }; \
		if [ -n "$$IOS_GID" ]; then PLIST_BACKUP=$$(tools/ios_google_oauth.sh apply "$$IOS_GID") || exit 1; fi; \
		flutter build ipa --release $(PUB_FLAG) --dart-define-from-file="$(PROD_DEFINES)" \
			$${IOS_GID:+--dart-define=GOOGLE_OAUTH_IOS_CLIENT_ID=$$IOS_GID} \
			--dart-define=APP_ENV=$(APP_ENV) --export-options-plist="$(EXPORT_OPTIONS)" && \
		echo "IPA: build/ios/ipa/*.ipa"; \
	else \
		flutter build apk --$(BUILD_MODE) --flavor $(ANDROID_FLAVOR) $(PUB_FLAG) $(ENV_DEFINES) && \
		echo "APK: $(APK)"; \
	fi

build: track-guard

dev: guard-local
	$(load-env)
	@if [ "$(TESTING)" = "true" ] && [ -z "$(TESTING_ANON_KEY)" ]; then \
		echo "No anon key in ../backend/supabase/.env."; exit 1; \
	fi
	@if [ "$(TESTING)" != "true" ] && [ ! -f .env ]; then \
		echo ".env not found (required for the standard backend)."; exit 1; \
	fi
	@UNAME=$$(uname); \
	if [ -n "$(RELEASE)" ]; then \
		case "$(TARGET)" in \
			simulator|android|waydroid) : ;; \
			*) echo "ENV=$(ENV) dev runs are supported for TARGET=simulator|android|waydroid."; \
			   echo "On-device iOS: make build ENV=$(ENV) TARGET=ios MODE=adhoc && make install TARGET=ios."; \
			   exit 1 ;; \
		esac; \
		[ -x "$(RELEASE_SECRETS)" ] || { echo "ENV=$(ENV) needs executable $(RELEASE_SECRETS) (vault fetch)."; exit 1; }; \
		$(RELEASE_SECRETS) fetch "$(if $(filter ios ios-adhoc simulator,$(TARGET)),apple,android)" $(ENV) || exit 1; \
	fi; \
	if [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, $(ANDROID_RUN) -d localhost:$(TUNNEL_ANDROID_PORT)); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, $(ANDROID_RUN) -d localhost:$(TUNNEL_WAYDROID_PORT)); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$($(call waydroid-preflight)); \
		adb connect "$$IP:5555"; \
		$(ANDROID_RUN) -d "$$IP:5555"; \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | grep -o 'emulator-[0-9]*' | head -1); \
		if [ -n "$$DEV" ]; then \
			$(ANDROID_RUN) -d "$$DEV"; \
		else \
			$(ANDROID_RUN); \
		fi; \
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
		flutter run $(PUB_FLAG) $(ENV_DEFINES) -d "$$DEV"; \
	elif [ "$(TARGET)" = "ios" ] || [ "$(TARGET)" = "ios-adhoc" ]; then \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then echo "No iOS device connected."; exit 1; fi; \
		make prepare; \
		make signing-restore; \
		trap 'make signing-restore 2>/dev/null' EXIT INT TERM HUP; \
		TEAM="$(IOS_DEVELOPMENT_TEAM)"; \
		if [ -z "$$TEAM" ] || [ "$$TEAM" = "XXXXXXXXXX" ]; then \
			echo "IOS_DEVELOPMENT_TEAM not set in .env.local."; \
			exit 1; \
		fi; \
		$(BREW_BUNDLE) exec ruby tools/ios_dev_signing.rb apply "$$TEAM"; \
		grep -q "DEVELOPMENT_TEAM = $$TEAM" ios/Runner.xcodeproj/project.pbxproj || { echo "signing patch did not stick; rerun."; exit 1; }; \
		echo "Attaching debugger on device: $$DEVICE"; \
		if [ "$(NO_XCODE_RESET)" != "1" ]; then \
			osascript -e 'tell application "Xcode" to quit' 2>/dev/null || true; \
			sleep 2; \
			killall Xcode 2>/dev/null || true; \
		fi; \
		if [ "$(CLEAN_INSTALL)" = "1" ]; then \
			xcrun devicectl device uninstall app --device "$$DEVICE" "$(APP_ID)" 2>/dev/null || true; \
		else \
			xcrun devicectl device process terminate --device "$$DEVICE" "$(APP_ID)" 2>/dev/null || true; \
		fi; \
		flutter run $(PUB_FLAG) -d "$$DEVICE" $(ENV_DEFINES); \
		RC=$$?; \
		if [ "$$RC" -ne 0 ]; then \
			echo "Known iOS/Xcode regression (flutter/flutter#181480); stale Xcode windows are auto-closed (NO_XCODE_RESET=1 disables)."; \
		fi; \
		exit $$RC; \
	elif [ -n "$(TARGET)" ]; then \
		flutter run $(PUB_FLAG) $(ENV_DEFINES) -d "$(TARGET)"; \
	else \
		flutter run $(PUB_FLAG) $(ENV_DEFINES); \
	fi

prepare:
	@DEVICE=$$(idevice_id -l | head -1); \
	if [ -z "$$DEVICE" ]; then echo "No iOS device connected."; exit 1; fi; \
	MODEL=$$(ideviceinfo -k ProductType); \
	VERSION=$$(ideviceinfo -k ProductVersion | sed 's/\.[0-9]*$$//'); \
	echo "Preparing device support for $$MODEL iOS $$VERSION..."; \
	xcodebuild -prepareDeviceSupport -platform iOS -osVersion "$$VERSION" -modelCode "$$MODEL" -quiet 2>&1; \
	echo "Device support ready"

install:
	@UNAME=$$(uname); \
	if [ "$(TARGET)" = "android" ] || [ "$(TARGET)" = "waydroid" ]; then \
		if [ ! -f "$(APK)" ]; then \
			echo "APK not found at $(APK) — run 'make build ENV=$(ENV) TARGET=android' first."; \
			exit 0; \
		fi; \
	fi; \
	if [ "$(TARGET)" = "all" ]; then \
		for t in android waydroid ios simulator; do \
			echo "install to $$t"; \
			make install TARGET=$$t ENV="$(ENV)" NO_PUB=$(NO_PUB) ALL_SIMS=1 || true; \
		done; \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, adb -s localhost:$(TUNNEL_ANDROID_PORT) install -r $(APK)); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, adb -s localhost:$(TUNNEL_WAYDROID_PORT) install -r $(APK)); \
	elif [ "$(TARGET)" = "ios" ]; then \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "no iOS device connected — skipped."; exit 0; \
		fi; \
		IPA="$(IPA_ADHOC)"; [ -f "$$IPA" ] || IPA="$(IPA_RELEASE)"; \
		if [ ! -f "$$IPA" ]; then echo "No IPA built — run 'make build ENV=$(ENV) TARGET=ios MODE=adhoc' first."; exit 0; fi; \
		xcrun devicectl device install app --device "$$DEVICE" "$$IPA" && \
		echo "Installed to device $$DEVICE"; \
	elif [ "$(TARGET)" = "simulator" ]; then \
		APP="build/ios/iphonesimulator/Runner.app"; \
		if [ ! -d "$$APP" ]; then \
			echo "Simulator app not found at $$APP."; \
			exit 1; \
		fi; \
		if [ "$(ALL_SIMS)" = "1" ]; then \
			DEVS=$$(xcrun simctl list devices booted | awk -F '[()]' '/Booted/ {print $$2}'); \
			if [ -z "$$DEVS" ]; then \
				DEV=$$(xcrun simctl list devices available | awk -F '[()]' '/iPhone/ {print $$2; exit}'); \
				xcrun simctl boot "$$DEV"; \
				open -a Simulator; \
				DEVS="$$DEV"; \
			fi; \
			for DEV in $$DEVS; do \
				xcrun simctl install "$$DEV" "$$APP" && echo "Installed to simulator $$DEV"; \
			done; \
		else \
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
			xcrun simctl install "$$DEV" "$$APP" && echo "Installed to simulator $$DEV"; \
		fi; \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$($(call waydroid-preflight)); \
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

clear:
	@UNAME=$$(uname); \
	if [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, adb -s localhost:$(TUNNEL_ANDROID_PORT) shell pm clear $(APP_ID)); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, adb -s localhost:$(TUNNEL_WAYDROID_PORT) shell pm clear $(APP_ID)); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$($(call waydroid-preflight)); \
		adb connect "$$IP:5555" && adb -s "$$IP:5555" shell pm clear $(APP_ID); \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | grep -o 'emulator-[0-9]*' | head -1); \
		if [ -n "$$DEV" ]; then \
			adb -s "$$DEV" shell pm clear $(APP_ID); \
		else \
			adb -d shell pm clear $(APP_ID); \
		fi; \
	else \
		adb shell pm clear $(APP_ID); \
	fi

build-install: guard-local
	@if [ -z "$(TARGET)" ]; then \
		echo "make build-install REQUIRES a target: TARGET=all|android|waydroid|ios|simulator"; \
		exit 1; \
	fi
	@make build TARGET=$(TARGET) ENV="$(ENV)" NO_PUB=$(NO_PUB) && \
		make install TARGET=$(TARGET) ENV="$(ENV)" NO_PUB=$(NO_PUB)

uninstall:
	@if [ -z "$(TARGET)" ]; then \
		echo "make uninstall REQUIRES a target: TARGET=all|android|waydroid|ios|simulator."; \
		exit 1; \
	fi
	@UNAME=$$(uname); \
	if [ "$(TARGET)" = "all" ]; then \
		for t in android waydroid ios simulator; do \
			echo "uninstall from $$t"; \
			make uninstall TARGET=$$t ENV="$(ENV)" || true; \
		done; \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, if adb -s localhost:$(TUNNEL_ANDROID_PORT) shell pm list packages $(APP_ID) 2>/dev/null | grep -q $(APP_ID); then adb -s localhost:$(TUNNEL_ANDROID_PORT) uninstall $(APP_ID); else echo "$(APP_ID) not installed on android."; fi); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, if adb -s localhost:$(TUNNEL_WAYDROID_PORT) shell pm list packages $(APP_ID) 2>/dev/null | grep -q $(APP_ID); then adb -s localhost:$(TUNNEL_WAYDROID_PORT) uninstall $(APP_ID); else echo "$(APP_ID) not installed on waydroid."; fi); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$($(call waydroid-preflight)); \
		if [ -z "$$IP" ]; then echo "waydroid not running — skipped."; else adb connect "$$IP:5555" && if adb -s "$$IP:5555" shell pm list packages $(APP_ID) 2>/dev/null | grep -q $(APP_ID); then adb -s "$$IP:5555" uninstall $(APP_ID); else echo "$(APP_ID) not installed on waydroid."; fi; fi; \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | awk 'NR>1 && $$2=="device" {print $$1; exit}'); \
		if [ -z "$$DEV" ]; then \
			echo "no Android device/emulator available — skipped."; \
		elif adb -s "$$DEV" shell pm list packages $(APP_ID) 2>/dev/null | grep -q $(APP_ID); then \
			adb -s "$$DEV" uninstall $(APP_ID); \
		else \
			echo "$(APP_ID) not installed on $$DEV."; \
		fi; \
	elif [ "$(TARGET)" = "ios" ]; then \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then \
			echo "no iOS device connected — skipped."; \
		else \
			xcrun devicectl device uninstall app --device "$$DEVICE" "$(APP_ID)" && \
			echo "Uninstalled $(APP_ID) from device $$DEVICE"; \
		fi; \
	elif [ "$(TARGET)" = "simulator" ]; then \
		DEVS=$$(xcrun simctl list devices booted | awk -F '[()]' '/Booted/ {print $$2}'); \
		if [ -z "$$DEVS" ]; then \
			echo "no booted simulator — skipped."; \
		else \
			if [ $$(echo "$$DEVS" | wc -l | tr -d ' ') -eq 1 ]; then DEV=$$DEVS; else \
				echo "$$DEVS" | gum choose --header "Pick a simulator:" > /tmp/_sim_pick && DEV=$$(cat /tmp/_sim_pick); \
			fi; \
			if ! xcrun simctl get_app_container "$$DEV" $(APP_ID) >/dev/null 2>&1; then \
				echo "$(APP_ID) not installed on simulator."; \
			else \
				xcrun simctl uninstall "$$DEV" $(APP_ID) && echo "Uninstalled $(APP_ID) from simulator $$DEV"; \
			fi; \
		fi; \
	else \
		echo "TARGET=$(TARGET) unknown for uninstall."; \
		exit 1; \
	fi

signing-restore:
	@git checkout HEAD -- ios/Runner.xcodeproj/project.pbxproj && \
		rm -f /tmp/hakuy-pbxproj.bak 2>/dev/null; \
		echo "ios signing restored from HEAD"

clean:
	flutter clean
	rm -rf build/ios/ipa

analyze:
	@out="$$(flutter analyze 2>&1)"; err="$$(printf '%s\n' "$$out" | grep -E '^\s*error' | grep -E '• (lib|test)/' | wc -l | tr -d ' ')"; \
	if [ "$$err" -gt 0 ]; then \
		printf '%s\n' "$$out" | grep -E '^\s*error' | grep -E '• (lib|test)/'; \
		echo "flutter analyze: $$err error-level issue(s) in lib/ or test/."; \
		exit 1; \
	fi; \
	echo "flutter analyze clean (lib/ + test/ error-free; baseline tolerated)"

secrets:
	@tools/check_secrets.sh

check: analyze secrets

hooks:
	@git config core.hooksPath tools/hooks
	@[ -x tools/hooks/pre-commit ] || { echo "tools/hooks/pre-commit missing or not executable"; exit 1; }
	@echo "core.hooksPath -> tools/hooks"

define _hakuy_integration
UNAME=$$(uname); \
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
	if [ -n "$$DEV" ]; then flutter test integration_test/ -d "$$DEV"; else flutter test integration_test/; fi; \
else \
	flutter test integration_test/; \
fi
endef

test:
	@case "$(filter integration all,$(MAKECMDGOALS))" in \
	  integration) $(call _hakuy_integration) ;; \
	  all) bash test/opt-008-makefile-static.sh && $(call _hakuy_integration) ;; \
	  *) bash test/opt-008-makefile-static.sh ;; \
	esac

integration all: ;

ios-beta: guard-local
	@set -a; . ./.env; set +a; \
	./bin/fastlane ios beta_testflight

ios-release: guard-local
	@set -a; . ./.env; set +a; \
	./bin/fastlane ios release_appstore

# Prod / open-testing releases are LOCAL-ONLY and vault-gated: run on the Mac
# with the vault profile materialized; never in CI.
guard-local:
	@if [ -n "$$CI" ] || [ -n "$$GITHUB_ACTIONS" ] || [ -n "$$GITEA_ACTIONS" ] || [ -n "$$ACT" ]; then \
		echo "release/open-testing targets are LOCAL-ONLY (vault-gated); refusing in CI."; exit 1; \
	fi

# Validate TRACK against the per-TARGET store-native vocabulary. Silent no-op
# when TRACK is empty and TRACK_REQUIRED is false; `deploy` sets the latter.
# No TRACK=all.
track-guard:
	@tracks="$(TRACK)"; \
	case ",$$tracks," in *,all,*) echo "TRACK=all is not allowed — list tracks explicitly (ios: $(IOS_TRACKS) · android: $(ANDROID_TRACKS))."; exit 1;; esac; \
	if [ -z "$$tracks" ]; then \
		if [ "$(TRACK_REQUIRED)" = "true" ]; then echo "TRACK is required (TARGET=$(TARGET) — ios: $(IOS_TRACKS) · android: $(ANDROID_TRACKS))."; exit 1; fi; \
		exit 0; \
	fi; \
	case "$(TARGET)" in \
		ios) allowed="$(IOS_TRACKS)";; \
		android) allowed="$(ANDROID_TRACKS)";; \
		all) allowed="$(IOS_TRACKS) $(ANDROID_TRACKS)";; \
		*) echo "TRACK requires TARGET=ios|android|all (got '$(TARGET)')."; exit 1;; \
	esac; \
	for t in $$(echo "$$tracks" | tr ',' ' '); do \
		case " $$allowed " in *" $$t "*) : ;; *) echo "unknown TRACK '$$t' for TARGET=$(TARGET) (allowed: $$allowed)."; exit 1;; esac; \
	done

# Android open testing (Google Play `open` track) / Firebase distribution.
android-alpha: guard-local
	@set -a; [ -f .env ] && . ./.env; set +a; \
	./bin/fastlane android alpha_firebase

android-release: guard-local
	@set -a; [ -f .env ] && . ./.env; set +a; \
	./bin/fastlane android release_play

# ── Track-aware build + deploy ───────────────────────────────────────────────
# build ENV=staging|prod TARGET=ios|android TRACK=<list>   → validated build only
# deploy TARGET=ios|android|all TRACK=<list>       → build every platform in
#   scope (vault-gated), then publish the built artifact to each requested
#   store track via fastlane. TRACK is required, store-native, comma-separated;
#   there is NO TRACK=all.
deploy: TRACK_REQUIRED=true
deploy: track-guard
	@set -e; \
	targets="$(TARGET)"; \
	case "$$targets" in ios|android) : ;; all) targets="ios android";; *) echo "deploy: TARGET must be ios|android|all"; exit 1;; esac; \
	for t in $$targets; do $(MAKE) --no-print-directory build TARGET=$$t ENV="$(ENV)" TRACK="$(TRACK)" NO_PUB=$(NO_PUB); done; \
	$(MAKE) --no-print-directory publish TARGET="$(TARGET)" ENV="$(ENV)" TRACK="$(TRACK)"

publish: TRACK_REQUIRED=true
publish: track-guard
	@set -e; \
	targets="$(TARGET)"; \
	case "$$targets" in ios|android) : ;; all) targets="ios android";; *) echo "publish: TARGET must be ios|android|all"; exit 1;; esac; \
	[ -x "$(RELEASE_SECRETS)" ] || { echo "publish: needs executable $(RELEASE_SECRETS) (vault fetch/wipe)."; exit 1; }; \
	pub_cleanup() { $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; true; }; \
	trap pub_cleanup EXIT INT TERM HUP; \
	for t in $$targets; do \
		case "$$t" in ios) profile=apple;; android) profile=android;; esac; \
		IOS_EXPORT_METHOD="$(IOS_EXPORT_METHOD)" $(RELEASE_SECRETS) fetch "$$profile" $(ENV); \
		eval "$$($(RELEASE_SECRETS) env "$$profile")"; \
		for track in $$(echo "$(TRACK)" | tr ',' ' '); do \
			[ -n "$$track" ] || continue; \
			case "$$t" in \
				ios) \
					case " $(IOS_TRACKS) " in *" $$track "*) ;; *) echo "publish: skip ios/$$track (not an iOS track)"; continue;; esac; \
					case "$$track" in internal) lane=track_internal;; external) lane=track_external;; prod) lane=track_prod;; esac; \
					TRACK="$$track" bundle exec fastlane ios "$$lane";; \
				android) \
					case " $(ANDROID_TRACKS) " in *" $$track "*) ;; *) echo "publish: skip android/$$track (not an Android track)"; continue;; esac; \
					ENV="$(ENV)" TRACK="$$track" bundle exec fastlane android track_play;; \
			esac; \
		done; \
		$(RELEASE_SECRETS) wipe; \
	done

bundle-install:
	@[ -f Gemfile ] || { echo "No Gemfile."; exit 1; }
	$(BREW_BUNDLE) install
