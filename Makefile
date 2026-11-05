# Hakuy frontend — Flutter app.
.PHONY: help init start build dev install build-install uninstall clear clean prepare \
        signing-restore env analyze check secrets hooks guard-local guard-env guard-release track-guard deploy publish \
        test integration all \
        ios-beta ios-release android-alpha android-release bundle-install

export PATH := /opt/homebrew/opt/openjdk@21/bin:/opt/homebrew/opt/ruby/bin:/Users/daerean/.local/share/gem/ruby/4.0.0/bin:$(PATH)
export JAVA_HOME := /opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
BREW_BUNDLE := /opt/homebrew/opt/ruby/bin/bundle

APP_NAME := hakuy
APK := build/app/outputs/flutter-apk/app-release.apk
AAB := build/app/outputs/bundle/release/app-release.aab
IPA_ADHOC := build/ios/ipa/hakuy-adhoc.ipa
IPA_RELEASE := build/ios/ipa/hakuy-release.ipa

# TEMPORARY (org-migration lock): ad-hoc IPA is built under the legacy id.
IOS_ADHOC_BUNDLE_ID ?= com.qallariy.juega
IOS_ADHOC_TEAM      ?= G4Z4T2RXP8

NO_PUB     ?= true
TARGET     ?=
SKIP_STRIP ?= false

# Single environment selector; ENV is explicit and has no default.
#   testing-local — local Docker stack (127.0.0.1:53386)
#   testing       — hosted testing API (API_TESTING_URL)
#   prod          — signed prod build (SUPABASE_URL from .env)
# staging is not available for Hakuy yet (no backend profile/vault).
ifneq ($(filter command line environment,$(origin PROD)),)
$(error PROD is not an input; use ENV=testing-local|testing|prod)
endif
ifneq ($(filter command line environment,$(origin TESTING)),)
$(error TESTING is not an input; use ENV=testing-local)
endif
RELEASE := $(filter staging prod,$(ENV))
PROD    := $(if $(RELEASE),true,false)
TESTING := $(if $(filter testing-local,$(ENV)),true,false)

# Qallariy tiles token (anti-hotlink guard; see .env.example). Read from
# .env or override with TILES_TOKEN=... ; passed as a dart-define.
TILES_TOKEN ?= $(shell sed -n 's/^TILES_TOKEN=//p' .env 2>/dev/null | head -1)

# Store-native release tracks (for `build ENV=prod` + `deploy`). TRACK is a
# comma-separated list; there is NO TRACK=all. Vocabularies are per-TARGET and
# are NOT interchangeable:
#   ios:     internal external prod
#   android: internal alpha beta production
TRACK ?=
IOS_TRACKS     := internal external prod
ANDROID_TRACKS := internal alpha beta production
TRACK_REQUIRED ?= false

# Backend selection: ENV drives everything; these are internal aliases.
TESTING_HOST      ?= 127.0.0.1
TESTING_KONG_PORT ?= 53386
TESTING_ANON_KEY    := $(shell sed -n 's/^SUPABASE_PUBLISHABLE_KEY=//p' .env 2>/dev/null | head -1)
TESTING_SUPABASE_URL := http://$(TESTING_HOST):$(TESTING_KONG_PORT)

API_TESTING_URL := $(shell sed -n 's/^API_TESTING_URL=//p' .env 2>/dev/null | head -1)
API_TESTING_URL := $(if $(API_TESTING_URL),$(API_TESTING_URL),https://hakuy-api-testing.qallariy.lat)
BACKEND_URL = $(shell sed -n 's/^SUPABASE_URL=//p' .env 2>/dev/null | head -1)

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
               --dart-define=SUPABASE_ANON_KEY="$(TESTING_ANON_KEY)" \
               --dart-define=TILES_TOKEN="$(TILES_TOKEN)"
else ifeq ($(PROD),true)
DART_DEFINES = --dart-define=LOCAL=false \
               --dart-define=PROD=true \
               --dart-define=SUPABASE_URL="$(BACKEND_URL)" \
               --dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY" \
               --dart-define=TILES_TOKEN="$(TILES_TOKEN)"
else
# ENV=testing -> hosted testing API (API_TESTING_URL from .env).
DART_DEFINES = --dart-define=LOCAL=false \
               --dart-define=PROD=false \
               --dart-define=SUPABASE_URL="$(API_TESTING_URL)" \
               --dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY" \
               --dart-define=TILES_TOKEN="$(TILES_TOKEN)"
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

ENV_TARGETS := build dev start install build-install env deploy publish
$(ENV_TARGETS): guard-env
guard-env:
	@case "$(ENV)" in \
	  testing-local|testing|prod) ;; \
	  staging) echo "Hakuy has no staging target yet (no backend profile/vault)"; exit 2 ;; \
	  *) echo "ENV is required: testing-local|testing|prod"; exit 2 ;; \
	esac

guard-release:
	@case "$(ENV)" in staging|prod) ;; *) echo "ENV=staging|prod required"; exit 2;; esac
deploy publish: guard-release

help:
	@echo "Hakuy frontend — ENV=<testing-local|testing|prod> required"
	@echo "  BUILD/RUN: build dev install build-install uninstall clear clean prepare signing-restore"
	@echo "  ENV:       testing-local (Docker :53386) | testing (API_TESTING_URL) | prod (signed, .env)"
	@echo "  GATES:     analyze check secrets hooks env"
	@echo "  TESTS:     test   test integration   test all"
	@echo "  RELEASE:   ios-beta ios-release android-alpha android-release bundle-install"

build:
	@if [ "$(TESTING)" = "true" ] && [ -z "$(TESTING_ANON_KEY)" ]; then \
		echo "No testing anon key in .env (SUPABASE_PUBLISHABLE_KEY)."; \
		exit 1; \
	fi
	@if [ "$(TESTING)" != "true" ] && [ ! -f .env ]; then \
		echo ".env not found (required for the standard backend)."; \
		exit 1; \
	fi
	@set -a; [ -f ./.env ] && . ./.env; set +a; \
	if [ "$(TARGET)" = "all" ]; then \
		for t in ios-adhoc android; do \
			echo "build for $$t"; \
			make build TARGET=$$t || true; \
		done; \
	elif [ "$(TARGET)" = "ios-adhoc" ]; then \
		echo "iOS ad-hoc builds under the LEGACY identity (org-migration lock)."; \
		set -a; . ./.env; set +a; \
		export SUPABASE_URL="$(API_TESTING_URL)"; \
		trap '$(BREW_BUNDLE) exec ruby tools/ios_adhoc_signing.rb restore 2>/dev/null' EXIT INT TERM HUP; \
		UUID=$$($(BREW_BUNDLE) exec ruby tools/ios_adhoc_signing.rb apply) || exit 1; \
		IOS_ADHOC_PROFILE_UUID="$${UUID}" ./bin/fastlane ios adhoc_local && \
		echo "IPA: $(IPA_ADHOC)"; \
	elif [ "$(TARGET)" = "ios-adhoc-tf" ]; then \
		set -a; . ./.env; set +a; \
		export SUPABASE_URL="$(API_TESTING_URL)"; \
		./bin/fastlane ios adhoc_testflight && \
		echo "IPA: $(IPA_ADHOC)"; \
	elif [ "$(TARGET)" = "ios-release" ]; then \
		set -a; . ./.env; set +a; \
		./bin/fastlane ios release_local && \
		echo "IPA: $(IPA_RELEASE)"; \
	elif [ "$(TARGET)" = "ios-release-asc" ]; then \
		set -a; . ./.env; set +a; \
		./bin/fastlane ios release_appstore && \
		echo "IPA: $(IPA_RELEASE)"; \
	elif [ "$(PROD)" = "true" ]; then \
		KEY_PROPS="android/key.properties"; \
		if [ ! -f "$$KEY_PROPS" ]; then \
			echo "$$KEY_PROPS not found. Set storeFile/keyAlias and: pass insert hakuy/android/keystore-password"; \
			exit 1; \
		fi; \
		STORE_FILE=$$(grep '^storeFile=' "$$KEY_PROPS" | cut -d= -f2); \
		KEY_ALIAS=$$(grep '^keyAlias=' "$$KEY_PROPS" | cut -d= -f2); \
		[ -n "$$STORE_FILE" ] || { echo "Missing storeFile in $$KEY_PROPS"; exit 1; }; \
		[ -n "$$KEY_ALIAS" ] || { echo "Missing keyAlias in $$KEY_PROPS"; exit 1; }; \
		[ -f "android/app/$$STORE_FILE" ] || { echo "Keystore not found at android/app/$$STORE_FILE"; exit 1; }; \
		if ! pass show hakuy/android/keystore-password > /dev/null 2>&1; then \
			echo "Keystore password not found: pass insert hakuy/android/keystore-password"; \
			exit 1; \
		fi; \
		flutter build appbundle $(PUB_FLAG) \
			--dart-define=PROD=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY" \
			--dart-define=TILES_TOKEN="$$TILES_TOKEN"; \
		rc=$$?; \
		if [ "$(SKIP_STRIP)" = "true" ] && [ $$rc -ne 0 ] && [ -f "$(AAB)" ]; then \
			echo "Strip validation skipped (known Flutter 3.44 bug). AAB is valid: $(AAB)"; \
		elif [ $$rc -eq 0 ]; then \
			echo "AAB: $(AAB)"; \
		else \
			exit $$rc; \
		fi; \
	else \
		flutter build apk $(PUB_FLAG) $(DART_DEFINES) && \
		echo "APK: $(APK)"; \
	fi

# `build` validates TRACK when supplied; only `deploy` requires it.
build: track-guard

prepare:
	@DEVICE=$$(idevice_id -l | head -1); \
	if [ -z "$$DEVICE" ]; then echo "No iOS device connected."; exit 1; fi; \
	MODEL=$$(ideviceinfo -k ProductType); \
	VERSION=$$(ideviceinfo -k ProductVersion | sed 's/\.[0-9]*$$//'); \
	echo "Preparing device support for $$MODEL iOS $$VERSION..."; \
	xcodebuild -prepareDeviceSupport -platform iOS -osVersion "$$VERSION" -modelCode "$$MODEL" -quiet 2>&1; \
	echo "Device support ready"

# `dev` uses the selected ENV (testing -> API_TESTING_URL; prod -> SUPABASE_URL).
dev:
	@if [ "$(TESTING)" = "true" ] && [ -z "$(TESTING_ANON_KEY)" ]; then \
		echo "No testing anon key in .env."; exit 1; \
	fi
	@if [ "$(TESTING)" != "true" ] && [ ! -f .env ]; then \
		echo ".env not found (required for the standard backend)."; exit 1; \
	fi
	@set -a; [ -f ./.env ] && . ./.env; set +a; \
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
		if [ -z "$$DEVICE" ]; then echo "No iOS device connected."; exit 1; fi; \
		make prepare; \
		make signing-restore; \
		trap 'make signing-restore 2>/dev/null' EXIT INT TERM HUP; \
		if [ "$(TARGET)" = "ios-adhoc" ]; then \
			BID="$(IOS_ADHOC_BUNDLE_ID)"; TEAM="$(IOS_ADHOC_TEAM)"; \
		else \
			BID=com.qallariy.hakuy; TEAM=$$(grep -m1 'DEVELOPMENT_TEAM = ' ios/Runner.xcodeproj/project.pbxproj | awk '{print $$3}'); \
		fi; \
		$(BREW_BUNDLE) exec ruby tools/ios_dev_signing.rb apply "$$TEAM" "$$BID"; \
		grep -q "DEVELOPMENT_TEAM = $$TEAM" ios/Runner.xcodeproj/project.pbxproj || { echo "signing patch did not stick; rerun."; exit 1; }; \
		echo "Attaching debugger on device: $$DEVICE ($$BID)"; \
		if [ "$(NO_XCODE_RESET)" != "1" ]; then \
			osascript -e 'tell application "Xcode" to quit' 2>/dev/null || true; \
			sleep 2; \
			killall Xcode 2>/dev/null || true; \
		fi; \
		if [ "$(CLEAN_INSTALL)" = "1" ]; then \
			xcrun devicectl device uninstall app --device "$$DEVICE" "$$BID" 2>/dev/null || true; \
		else \
			xcrun devicectl device process terminate --device "$$DEVICE" "$$BID" 2>/dev/null || true; \
		fi; \
		flutter run $(PUB_FLAG) -d "$$DEVICE" $(DART_DEFINES); \
		RC=$$?; \
		if [ "$$RC" -ne 0 ]; then \
			echo "Known iOS/Xcode regression (flutter/flutter#181480); stale Xcode windows are auto-closed (NO_XCODE_RESET=1 disables)."; \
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
		flutter run $(PUB_FLAG) -d "$$DEV" $(DART_DEFINES); \
	elif [ -n "$(TARGET)" ]; then \
		flutter run $(PUB_FLAG) -d "$(TARGET)" $(DART_DEFINES); \
	else \
		flutter run $(PUB_FLAG) $(DART_DEFINES); \
	fi

install:
	@UNAME=$$(uname); \
	if [ "$(TARGET)" = "android" ] || [ "$(TARGET)" = "waydroid" ]; then \
		if [ ! -f "$(APK)" ]; then \
			echo "APK not found at $(APK) — run 'make build TARGET=android' first."; \
			exit 0; \
		fi; \
	fi; \
	if [ "$(TARGET)" = "all" ]; then \
		for t in android waydroid ios-adhoc simulator; do \
			echo "install to $$t"; \
			make install TARGET=$$t || true; \
		done; \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, adb -s localhost:$(TUNNEL_ANDROID_PORT) install -r $(APK)); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, adb -s localhost:$(TUNNEL_WAYDROID_PORT) install -r $(APK)); \
	elif [ "$(TARGET)" = "ios-adhoc" ] || [ "$(TARGET)" = "ios-adhoc-tf" ]; then \
		if [ ! -f "$(IPA_ADHOC)" ]; then echo "IPA not found at $(IPA_ADHOC)."; exit 0; fi; \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then echo "no iOS device connected — skipped."; exit 0; fi; \
		ideviceinstaller -u "$$DEVICE" install "$(IPA_ADHOC)" && echo "Installed to device"; \
	elif [ "$(TARGET)" = "ios-release" ] || [ "$(TARGET)" = "ios-release-asc" ]; then \
		if [ ! -f "$(IPA_RELEASE)" ]; then echo "IPA not found at $(IPA_RELEASE)."; exit 0; fi; \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then echo "no iOS device connected — skipped."; exit 0; fi; \
		ideviceinstaller -u "$$DEVICE" install "$(IPA_RELEASE)" && echo "Installed to device"; \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		adb connect "$$IP:5555" && adb -s "$$IP:5555" install -r $(APK); \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | grep -o 'emulator-[0-9]*' | head -1); \
		if [ -n "$$DEV" ]; then adb -s "$$DEV" install -r $(APK); else adb -d install -r $(APK); fi; \
	else \
		adb install -r $(APK); \
	fi

clear:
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
		if [ -n "$$DEV" ]; then adb -s "$$DEV" shell pm clear com.qallariy.hakuy; else adb -d shell pm clear com.qallariy.hakuy; fi; \
	else \
		adb shell pm clear com.qallariy.hakuy; \
	fi

build-install:
	@if [ -z "$(TARGET)" ]; then \
		echo "make build-install REQUIRES a target: TARGET=all|android|waydroid|ios|ios-adhoc|simulator"; \
		exit 1; \
	fi
	@make build TARGET=$(TARGET) && make install TARGET=$(TARGET)

uninstall:
	@if [ -z "$(TARGET)" ]; then \
		echo "make uninstall REQUIRES a target: TARGET=all|android|waydroid|ios|ios-adhoc|simulator."; \
		exit 1; \
	fi
	@UNAME=$$(uname); \
	if [ "$(TARGET)" = "all" ]; then \
		for t in android waydroid ios-adhoc simulator; do \
			echo "uninstall from $$t"; \
			make uninstall TARGET=$$t || true; \
		done; \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "android" ]; then \
		$(call tunnel-android, if adb -s localhost:$(TUNNEL_ANDROID_PORT) shell pm list packages com.qallariy.hakuy 2>/dev/null | grep -q com.qallariy.hakuy; then adb -s localhost:$(TUNNEL_ANDROID_PORT) uninstall com.qallariy.hakuy; else echo "not installed on android."; fi); \
	elif [ "$$UNAME" = "Darwin" ] && [ "$(TARGET)" = "waydroid" ]; then \
		$(call tunnel-waydroid, if adb -s localhost:$(TUNNEL_WAYDROID_PORT) shell pm list packages com.qallariy.hakuy 2>/dev/null | grep -q com.qallariy.hakuy; then adb -s localhost:$(TUNNEL_WAYDROID_PORT) uninstall com.qallariy.hakuy; else echo "not installed on waydroid."; fi); \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		if [ -z "$$IP" ]; then echo "waydroid not running — skipped."; else adb connect "$$IP:5555" && if adb -s "$$IP:5555" shell pm list packages com.qallariy.hakuy 2>/dev/null | grep -q com.qallariy.hakuy; then adb -s "$$IP:5555" uninstall com.qallariy.hakuy; else echo "not installed on waydroid."; fi; fi; \
	elif [ "$(TARGET)" = "android" ]; then \
		DEV=$$(adb devices | awk 'NR>1 && $$2=="device" {print $$1; exit}'); \
		if [ -z "$$DEV" ]; then \
			echo "no Android device/emulator available — skipped."; \
		elif adb -s "$$DEV" shell pm list packages com.qallariy.hakuy 2>/dev/null | grep -q com.qallariy.hakuy; then \
			adb -s "$$DEV" uninstall com.qallariy.hakuy; \
		else \
			echo "not installed on $$DEV."; \
		fi; \
	elif [ "$(TARGET)" = "ios" ] || [ "$(TARGET)" = "ios-adhoc" ]; then \
		BID=com.qallariy.hakuy; [ "$(TARGET)" = "ios-adhoc" ] && BID="$(IOS_ADHOC_BUNDLE_ID)"; \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then echo "no iOS device connected — skipped."; else \
			ideviceinstaller -u "$$DEVICE" uninstall "$$BID" && echo "Uninstalled $$BID"; \
		fi; \
	elif [ "$(TARGET)" = "simulator" ]; then \
		DEVS=$$(xcrun simctl list devices booted | awk -F '[()]' '/Booted/ {print $$2}'); \
		if [ -z "$$DEVS" ]; then echo "no booted simulator — skipped."; else \
			if [ $$(echo "$$DEVS" | wc -l | tr -d ' ') -eq 1 ]; then DEV=$$DEVS; else \
				echo "$$DEVS" | gum choose --header "Pick a simulator:" > /tmp/_sim_pick && DEV=$$(cat /tmp/_sim_pick); \
			fi; \
			if ! xcrun simctl get_app_container "$$DEV" com.qallariy.hakuy >/dev/null 2>&1; then \
				echo "not installed on simulator."; \
			else \
				xcrun simctl uninstall "$$DEV" com.qallariy.hakuy && echo "Uninstalled from simulator $$DEV"; \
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

env:
	@echo "ENV=$(ENV)"
	@set -a; [ -f .env ] && . ./.env; set +a; \
	if [ "$(TESTING)" = "true" ]; then \
		echo "  testing-local -> Docker stack (:53386)"; \
		echo "  SUPABASE_URL=$(TESTING_SUPABASE_URL)"; \
		echo "  SUPABASE_ANON_KEY=$(TESTING_ANON_KEY)"; \
	elif [ "$(PROD)" = "true" ]; then \
		echo "  prod -> signed build"; \
		echo "  SUPABASE_URL=$(BACKEND_URL)"; \
		echo "  SUPABASE_ANON_KEY=$${SUPABASE_ANON_KEY:-<unset — create .env>}"; \
	else \
		echo "  testing -> hosted testing API"; \
		echo "  SUPABASE_URL=$(API_TESTING_URL)"; \
		echo "  SUPABASE_ANON_KEY=$${SUPABASE_ANON_KEY:-<unset — create .env>}"; \
	fi
	@echo "  DART_DEFINES=$(DART_DEFINES)"

analyze:
	@out="$$(flutter analyze 2>&1)"; err="$$(printf '%s\n' "$$out" | grep -E '^\s*error' | grep -E '• (lib|test)/' | wc -l | tr -d ' ')"; \
	if [ "$$err" -gt 0 ]; then \
		printf '%s\n' "$$out" | grep -E '^\s*error' | grep -E '• (lib|test)/'; \
		echo "flutter analyze: $$err error-level issue(s) in lib/ or test/."; \
		exit 1; \
	fi; \
	echo "flutter analyze clean (lib/ + test/ error-free; baseline tolerated)"

init:
	@bash tools/init.sh

start: dev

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
# Credentials (keystore + Play service account + FCM) come from the vault
# `hakuy/android` profile (TODO: vault entry not created yet).
android-alpha: guard-local
	@set -a; [ -f .env ] && . ./.env; set +a; \
	./bin/fastlane android alpha_firebase

android-release: guard-local
	@set -a; [ -f .env ] && . ./.env; set +a; \
	./bin/fastlane android release_play

# ── Track-aware deploy ───────────────────────────────────────────────────────
# build ENV=prod TARGET=ios|android TRACK=<list>  → validated build only
# deploy TARGET=ios|android|all TRACK=<list>       → publish to each requested
#   store track via fastlane. TRACK is required, store-native, comma-separated;
#   there is NO TRACK=all.
#   ios: internal external prod · android: internal alpha beta production
deploy: TRACK_REQUIRED=true
deploy: track-guard
	@$(MAKE) --no-print-directory publish TARGET="$(TARGET)" TRACK="$(TRACK)"

publish: TRACK_REQUIRED=true
publish: track-guard
	@set -e; \
	targets="$(TARGET)"; \
	case "$$targets" in ios|android) : ;; all) targets="ios android";; *) echo "publish: TARGET must be ios|android|all"; exit 1;; esac; \
	set -a; [ -f .env ] && . ./.env; set +a; \
	for t in $$targets; do \
		for track in $$(echo "$(TRACK)" | tr ',' ' '); do \
			[ -n "$$track" ] || continue; \
			case "$$t" in \
				ios) \
					case " $(IOS_TRACKS) " in *" $$track "*) ;; *) echo "publish: skip ios/$$track (not an iOS track)"; continue;; esac; \
					case "$$track" in internal) lane=track_internal;; external) lane=track_external;; prod) lane=release_appstore;; esac; \
					TRACK="$$track" ./bin/fastlane ios "$$lane";; \
				android) \
					case " $(ANDROID_TRACKS) " in *" $$track "*) ;; *) echo "publish: skip android/$$track (not an Android track)"; continue;; esac; \
					TRACK="$$track" ./bin/fastlane android track_play;; \
			esac; \
		done; \
	done

bundle-install:
	@[ -f Gemfile ] || { echo "No Gemfile."; exit 1; }
	$(BREW_BUNDLE) install
