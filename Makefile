# Hakuy frontend — Flutter app.
.PHONY: help init start build dev install build-install uninstall clear clean \
        signing-restore env analyze check secrets hooks guard-local guard-env guard-release track-guard deploy publish \
        test ruby-toolchain \
        tunnel-android tunnel-waydroid login release testing-kong-register \
        bundle-install

export PATH := /opt/homebrew/opt/openjdk@21/bin:/opt/homebrew/opt/ruby/bin:/Users/daerean/.local/share/gem/ruby/4.0.0/bin:$(PATH)
export JAVA_HOME := /opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
BREW_BUNDLE := /opt/homebrew/opt/ruby/bin/bundle

APP_NAME := hakuy
APP_ID   := com.qallariy.hakuy
# Vault identity — explicit, never defaulted. `release-secrets.sh` fails closed
# if either is unset, so a deploy can never silently fetch another app's
# material. BACKEND=true: Hakuy fetches Supabase/OAuth/Firebase secrets.
VAULT_APP := hakuy
BACKEND   := true
export VAULT_APP BACKEND
# Vault fetch/wipe helper for staging/prod builds (all-or-nothing).
RELEASE_SECRETS ?= tools/release-secrets.sh
# RAM disk for the vault material (marker-gated, wiped on exit).
RAM_DIR             ?= /Volumes/QallariyRAM
PROD_DEFINES        ?= $(RAM_DIR)/dart_defines.env
EXPORT_OPTIONS      ?= $(RAM_DIR)/ExportOptions.plist
# The fetch (tools/release-secrets.sh) must materialize onto the SAME disk the
# build reads; without exporting RAM_DIR it fell back to a random /Volumes/
# HakuyRAM-* path and the build looked at an empty /Volumes/QallariyRAM.
export RAM_DIR

NO_PUB     ?= true
TARGET     ?=
SKIP_STRIP ?= false

# Single environment selector; ENV is explicit and has no default.
#   testing-local — local Docker stack, files-only (../backend/.env/testing-local.env)
#   testing       — hosted testing stack, vault-fed (testing-apple/-android)
#   staging       — vault-gated staging release
#   prod          — vault-gated production release
#
# `testing` is a RELEASE env: it takes the same signed/store path as staging and
# prod (vault fetch -> signed IPA/AAB -> store track). Its only differences are
# the vault profile it reads and APP_ENV=dev. COHERENCE WITH THE BACKEND: the
# backend Makefile treats `testing` the same way (vault-fed, same 5338x stack),
# so app and API always agree on which stack an ENV means.
RELEASE := $(filter testing staging prod,$(ENV))
PROD    := $(if $(RELEASE),true,false)
TESTING := $(if $(filter testing-local,$(ENV)),true,false)
BUILD_MODE     ?= $(if $(RELEASE),release,debug)
# Android product flavor (build.gradle.kts flavorDimensions "env"): `testing`
# maps to the `dev` flavor (AGP reserves the "test" prefix), staging/prod use
# their own flavor, testing-local is `dev`.
ANDROID_FLAVOR ?= $(if $(filter testing,$(ENV)),dev,$(if $(filter staging prod,$(ENV)),$(ENV),dev))
# Compile define for the app.
APP_ENV := $(if $(filter prod,$(ENV)),prod,$(if $(filter staging,$(ENV)),staging,dev))
# iOS export method for `build ENV=staging|prod TARGET=ios`: store (App Store
# Connect, default) or ad-hoc (an on-device ad-hoc IPA). MODE=adhoc shorthand.
MODE ?= store
# `install TARGET=ios` can only push a SIGNED ipa, so it forces ad-hoc
# regardless of the ambient MODE. Without this it defaulted to MODE=store and
# still reached for the -adhoc file — that mismatch is how a stale build once
# got installed after the icons had changed.
ifeq ($(TARGET),ios)
override MODE := adhoc
endif
ifeq ($(TARGET),ios-adhoc)
override MODE := adhoc
endif
IOS_EXPORT_METHOD ?= $(if $(filter adhoc,$(MODE)),ad-hoc,app-store-connect)

APK := build/app/outputs/flutter-apk/app-$(ANDROID_FLAVOR)-$(BUILD_MODE).apk
# Exactly three iOS artifacts, and their names say what they are:
#   -adhoc    signed and installable
#   -release  store-signed
#   -unsigned a --no-codesign zip for inspection only, NEVER installed
# `install TARGET=ios` reads the signed ones only. Never write a bare
# $(APP_NAME).ipa again: an ambiguous name is what let an old build be installed.
IPA_ADHOC := build/ios/ipa/$(APP_NAME)-adhoc.ipa
IPA_RELEASE := build/ios/ipa/$(APP_NAME)-release.ipa
IPA_UNSIGNED := build/ios/ipa/$(APP_NAME)-unsigned.ipa
# Everything that ends up inside the app; `install` refuses an IPA older than
# any of these, so a stale build can never be installed silently again.
IPA_INPUTS := lib assets pubspec.yaml ios/Runner ios/Flutter

ifneq ($(filter command line environment,$(origin PROD)),)
$(error PROD is not an input; use ENV=testing-local|testing|staging|prod)
endif
ifneq ($(filter command line environment,$(origin TESTING)),)
$(error TESTING is not an input; use ENV=testing-local)
endif

IOS_DEVELOPMENT_TEAM ?= $(shell sed -n 's/^IOS_DEVELOPMENT_TEAM=//p' .env.local 2>/dev/null | head -1)

# Qallariy tiles token (anti-hotlink guard; not a secret). Release builds get it
# from the vault profile; a local/testing build can override with
# TILES_TOKEN=... . There is no frontend .env.
TILES_TOKEN ?=
TILES_TOKEN := $(if $(TILES_TOKEN),$(TILES_TOKEN),$(shell sed -n 's/^TILES_TOKEN=//p' ../backend/.env/testing-local.env 2>/dev/null | head -1))

# Store-native release tracks (for `build ENV=staging|prod` + `deploy`). TRACK is
# a comma-separated list; there is NO TRACK=all. Vocabularies are per-TARGET and
# are NOT interchangeable:
#   ios:     internal external prod
#   android: internal alpha beta production
TRACK ?=
IOS_TRACKS     := internal external prod
ANDROID_TRACKS := internal alpha beta production
TRACK_REQUIRED ?= false

# RevenueCat: unset public SDK keys keep the app in stub mode (purchase UI
# disabled). RC=true makes the vault fetch emit REVENUECAT_PUBLIC_SDK_KEY_* /
# REVENUECAT_TEST_STORE_KEY into dart_defines.env.
RC ?= false

# Backend selection: ENV drives everything; these are internal aliases.
# testing-local is the ONLY file-fed env, and the file is the BACKEND's:
# ../backend/.env/testing-local.env (one generation, shared by construction).
TESTING_HOST      ?= 127.0.0.1
TESTING_KONG_PORT ?= $(shell sed -n 's/^KONG_HTTP_PORT=\([0-9]*\).*/\1/p' ../backend/.env/testing-local.env 2>/dev/null | head -1)
ifeq ($(strip $(TESTING_KONG_PORT)),)
TESTING_KONG_PORT := 53396
endif
# The local stack's anon key is registered by kong.yml (HS256) — no mint step.
TESTING_ANON_KEY    := $(shell sed -n 's/^SUPABASE_ANON_KEY=//p' ../backend/.env/testing-local.env 2>/dev/null | head -1 | tr -d '"')
# Google OAuth ids: the backend file carries the pair WEB-FIRST, comma-joined
# (GoTrue's audience list). The app needs them split: web is serverClientId,
# iOS is GIDClientID.
_comma := ,
TESTING_GOOGLE_CLIENTS := $(shell sed -n 's/^GOTRUE_EXTERNAL_GOOGLE_CLIENT_ID=//p' ../backend/.env/testing-local.env 2>/dev/null | head -1 | tr -d '"')
TESTING_GOOGLE_CLIENT_ID := $(word 1,$(subst $(_comma), ,$(TESTING_GOOGLE_CLIENTS)))
TESTING_GOOGLE_IOS_CLIENT_ID := $(word 2,$(subst $(_comma), ,$(TESTING_GOOGLE_CLIENTS)))
TESTING_SUPABASE_URL := http://$(TESTING_HOST):$(TESTING_KONG_PORT)
LOCAL_DEFINES := --dart-define=SUPABASE_URL=$(TESTING_SUPABASE_URL) --dart-define=SUPABASE_ANON_KEY=$(TESTING_ANON_KEY) \
                 --dart-define=GOOGLE_OAUTH_CLIENT_ID=$(TESTING_GOOGLE_CLIENT_ID) \
                 --dart-define=GOOGLE_OAUTH_IOS_CLIENT_ID=$(TESTING_GOOGLE_IOS_CLIENT_ID) \
                 --dart-define=LOCAL=true --dart-define=PROD=false --dart-define=APP_ENV=$(APP_ENV) \
                 --dart-define=TILES_TOKEN=$(TILES_TOKEN)

# testing-local only: verify the stack anon key is the one Kong serves before a
# run/build/install (order-only, so it never forces a rebuild). Samay parity.
ifeq ($(TESTING),true)
build: | testing-kong-register
dev: | testing-kong-register
install: | testing-kong-register
tunnel-android: | testing-kong-register
endif

API_TESTING_URL := https://hakuy-api-testing.qallariy.lat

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

# Standalone tunnel helpers (Samay parity). `dev TARGET=android|waydroid` already
# opens a tunnel inline; these let you bring the SSH tunnel up on its own (to run
# a one-off `flutter run`, `adb`, or a remote build without the full `make dev`).
# The host is resolved by tools/pick_tunnel_host.sh (same helper the inline path
# uses), so TUNNEL_HOST is optional here.
tunnel-android:
	$(call tunnel-android, adb -s localhost:$(TUNNEL_ANDROID_PORT) wait-for-device; echo "tunnel-android up: localhost:$(TUNNEL_ANDROID_PORT) → device 5555")

tunnel-waydroid:
	$(call tunnel-waydroid, adb -s localhost:$(TUNNEL_WAYDROID_PORT) wait-for-device; echo "tunnel-waydroid up: localhost:$(TUNNEL_WAYDROID_PORT) → device 5555")

# ── Resolved env defines — ONE source per ENV, used by dev + non-store builds ─
#   testing-local → ../backend/.env/testing-local.env (URL, anon, OAuth, tiles)
#   testing|staging|prod → the vault's dart_defines.env (release material)
# There is no frontend env file: every build either reads the backend's
# testing-local file or the vault material, and guard-env rejects any other ENV.
ENV_DEFINES = $(if $(filter true,$(TESTING)),$(LOCAL_DEFINES),--dart-define-from-file=$(PROD_DEFINES) --dart-define=LOCAL=false --dart-define=PROD=$(PROD) --dart-define=APP_ENV=$(APP_ENV))

# Android/Waydroid dev run command. It ALWAYS pins the selected flavor.
ANDROID_RUN = flutter run --flavor $(ANDROID_FLAVOR) $(PUB_FLAG) $(ENV_DEFINES)

# .env.local carries per-developer overrides only (IOS_DEVELOPMENT_TEAM). There
# is no frontend .env: testing-local reads the backend's file, release ENVs read
# the vault. Sourced for dev/local verbs, never for a release build.
define load-env
set -a; [ -r ./.env.local ] && . ./.env.local || true; set +a
endef

ENV_TARGETS := init dev start build build-install install env deploy publish release
$(ENV_TARGETS): guard-env
guard-env:
	@case "$(ENV)" in testing-local|testing|staging|prod) ;; *) echo "ENV is required: testing-local|testing|staging|prod"; exit 2;; esac

guard-release:
	@case "$(ENV)" in testing|staging|prod) ;; *) echo "ENV=testing|staging|prod required"; exit 2;; esac
deploy publish release: guard-release

help:
	@echo "Hakuy frontend — ENV=<testing-local|testing|staging|prod> required"
	@echo "  BUILD/RUN: build dev install build-install uninstall clear clean signing-restore"
	@echo "  TUNNELS:   tunnel-android tunnel-waydroid"
	@echo "  LOGIN:     login [TARGET=simulator] (MCP email injection)"
	@echo "  ENV:       testing-local (Docker, backend file) | testing|staging|prod (vault + store)"
	@echo "  GATES:     analyze check secrets hooks env ruby-toolchain testing-kong-register"
	@echo "  TESTS:     test"
	@echo "  RELEASE:   release bundle-install"
	@echo "  TRACKS:    deploy TARGET=ios|android|all TRACK=<list>  (build honours TRACK too)"
	@echo "  IOS MODE:  build ENV=testing|staging|prod TARGET=ios MODE=store|adhoc   (DRY_RUN=1 to preview deploy)"

env:
	@echo "ENV=$(ENV)"
	@echo "config: $(if $(filter true,$(TESTING)),local stack ../backend/.env/testing-local.env (:$(TESTING_KONG_PORT)),vault profile ($(ENV)))"
	@echo "APP_ENV=$(APP_ENV) ANDROID_FLAVOR=$(ANDROID_FLAVOR) BUILD_MODE=$(BUILD_MODE)"
	@echo "ENV_DEFINES=$(ENV_DEFINES)"

init:
	@bash tools/init.sh

start: dev

# ── Flutter ──────────────────────────────────────────────────────────────────
build: guard-local
	$(load-env)
	@if [ "$(TESTING)" = "true" ] && [ -z "$(TESTING_ANON_KEY)" ]; then \
		echo "No anon key in ../backend/.env/testing-local.env (SUPABASE_ANON_KEY). Run 'make -C ../backend init ENV=testing-local'."; exit 1; \
	fi
	@if [ "$(TESTING)" != "true" ] && [ "$(RAM_MANAGED)" = "1" ] && [ ! -f "$(PROD_DEFINES)" ]; then \
		echo "ENV=$(ENV): deploy staged no release material ($(PROD_DEFINES) missing)."; exit 1; \
	fi
	@if [ "$(TARGET)" = "all" ]; then \
		for t in ios-adhoc simulator android; do \
			echo "build for $$t"; \
			make build TARGET=$$t ENV="$(ENV)" NO_PUB=$(NO_PUB) || true; \
		done; \
	elif [ "$(TARGET)" = "ios" ] && [ "$(PROD)" != "true" ] && [ "$(IOS_EXPORT_METHOD)" = "ad-hoc" ]; then \
		IOS_DEVELOPMENT_TEAM="$(IOS_DEVELOPMENT_TEAM)" \
		SUPABASE_URL="$(TESTING_SUPABASE_URL)" \
		SUPABASE_ANON_KEY="$(TESTING_ANON_KEY)" \
		./bin/fastlane ios adhoc_local && \
		touch "$(IPA_ADHOC)" && \
		echo "IPA (ad-hoc): $(IPA_ADHOC)"; \
	elif [ "$(TARGET)" = "ios" ] && [ "$(PROD)" != "true" ]; then \
		flutter build ios --release --no-codesign $(PUB_FLAG) $(ENV_DEFINES) && \
		cd build/ios && rm -rf Payload && mkdir Payload && \
		cp -R iphoneos/Runner.app Payload/ && \
		mkdir -p ipa && zip -r -y "ipa/$(APP_NAME)-unsigned.ipa" Payload && rm -rf Payload && \
		echo "IPA (unsigned, not installable): $(IPA_UNSIGNED)"; \
	elif [ "$(TARGET)" = "ios-adhoc" ]; then \
		[ -n "$(RELEASE)" ] && { echo "ENV=$(ENV): use 'make build ENV=$(ENV) TARGET=ios MODE=adhoc' for a vault-signed ad-hoc IPA."; exit 1; }; \
		IOS_DEVELOPMENT_TEAM="$(IOS_DEVELOPMENT_TEAM)" \
		SUPABASE_URL="$(TESTING_SUPABASE_URL)" \
		SUPABASE_ANON_KEY="$(TESTING_ANON_KEY)" \
		./bin/fastlane ios adhoc_local && \
		touch "$(IPA_ADHOC)" && \
		echo "IPA: $(IPA_ADHOC)"; \
	elif [ "$(TARGET)" = "simulator" ]; then \
		if [ "$(PROD)" = "true" ] && [ "$(RAM_MANAGED)" != "1" ]; then \
			[ -x "$(RELEASE_SECRETS)" ] || { echo "ENV=$(ENV) needs executable $(RELEASE_SECRETS) (vault fetch)."; exit 1; }; \
			$(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; \
			RAM_KEEP=1 RC="$(RC)" IOS_EXPORT_METHOD="$(IOS_EXPORT_METHOD)" $(RELEASE_SECRETS) fetch apple "$(ENV)" || exit 1; \
			trap '$(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true' EXIT INT TERM HUP; \
		fi; \
		flutter build ios --simulator $(PUB_FLAG) $(ENV_DEFINES) && \
		echo "Simulator app: build/ios/iphonesimulator/Runner.app"; \
	elif [ "$(TARGET)" = "android" ] && [ "$(PROD)" = "true" ]; then \
		[ -x "$(RELEASE_SECRETS)" ] || { echo "ENV=staging|prod needs executable $(RELEASE_SECRETS) (vault fetch/wipe)."; exit 1; }; \
		android_cleanup() { rm -f android/app/src/$(ANDROID_FLAVOR)/google-services.json; [ "$(RAM_MANAGED)" = "1" ] || $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; }; \
		trap android_cleanup EXIT INT TERM HUP; \
		if [ "$(RAM_MANAGED)" != "1" ]; then $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; RAM_KEEP=1 RC="$(RC)" $(RELEASE_SECRETS) fetch android $(ENV); fi; \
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
			[ "$(RAM_MANAGED)" = "1" ] || $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; \
		}; \
		trap cleanup EXIT INT TERM HUP; \
		if [ "$(RAM_MANAGED)" != "1" ]; then $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; RAM_KEEP=1 RC="$(RC)" IOS_EXPORT_METHOD="$(IOS_EXPORT_METHOD)" $(RELEASE_SECRETS) fetch apple $(ENV); fi; \
		[ -f "$(EXPORT_OPTIONS)" ] || { echo "vault '$(ENV)/apple' profile yielded no $(EXPORT_OPTIONS)."; exit 1; }; \
		[ -f "$(PROD_DEFINES)" ] || { echo "vault '$(ENV)/apple' profile yielded no $(PROD_DEFINES)."; exit 1; }; \
		PROF_FILE="$(RAM_DIR)/provisioning-profile.mobileprovision"; \
		[ "$(IOS_EXPORT_METHOD)" = "ad-hoc" ] && PROF_FILE="$(RAM_DIR)/adhoc-provisioning-profile.mobileprovision"; \
		[ -f "$$PROF_FILE" ] || { echo "vault '$(ENV)/apple' profile yielded no $$(basename "$$PROF_FILE")."; exit 1; }; \
		IOS_GID=$$(cat "$(RAM_DIR)/google-oauth-ios-client-id" 2>/dev/null || true); \
		PROF_NAME=$$(security cms -D -i "$$PROF_FILE" | plutil -extract Name raw -); \
		PROF_TEAM=$$(security cms -D -i "$$PROF_FILE" | plutil -extract TeamIdentifier.0 raw -); \
		PBX_BACKUP=$$(mktemp); cp ios/Runner.xcodeproj/project.pbxproj "$$PBX_BACKUP"; \
		$(BREW_BUNDLE) exec ruby tools/ios_store_signing.rb apply "$$PROF_TEAM" "$$PROF_NAME" && \
		grep -q "DEVELOPMENT_TEAM = $$PROF_TEAM" ios/Runner.xcodeproj/project.pbxproj || { echo "store signing patch did not stick (profile '$$PROF_NAME', team '$$PROF_TEAM')."; exit 1; }; \
		if [ -n "$$IOS_GID" ]; then PLIST_BACKUP=$$(tools/ios_google_oauth.sh apply "$$IOS_GID") || exit 1; fi; \
		flutter build ipa --release $(PUB_FLAG) --dart-define-from-file="$(PROD_DEFINES)" \
			$${IOS_GID:+--dart-define=GOOGLE_OAUTH_IOS_CLIENT_ID=$$IOS_GID} \
			--dart-define=APP_ENV=$(APP_ENV) --export-options-plist="$(EXPORT_OPTIONS)" || exit 1; \
		IPA_SRC="$$(ls -t build/ios/ipa/*.ipa 2>/dev/null | head -1)"; \
		[ -n "$$IPA_SRC" ] || { echo "flutter build ipa produced no .ipa"; exit 1; }; \
		APP_SIGNED="build/ios/archive/Runner.xcarchive/Products/Applications/Runner.app"; \
		codesign -d --entitlements :- "$$APP_SIGNED" 2>/dev/null | grep -q "com.apple.developer.applesignin" || { echo "ERROR: signed app lacks com.apple.developer.applesignin (Sign in with Apple / push would fail). Refusing to emit the IPA."; exit 1; }; \
		if [ -n "$$PBX_BACKUP" ]; then cp "$$PBX_BACKUP" ios/Runner.xcodeproj/project.pbxproj; rm -f "$$PBX_BACKUP"; PBX_BACKUP=""; fi; \
		if [ -n "$$PLIST_BACKUP" ]; then tools/ios_google_oauth.sh restore "$$PLIST_BACKUP" >/dev/null 2>&1; PLIST_BACKUP=""; fi; \
		IPA_OUT=$(if $(filter adhoc,$(MODE)),$(IPA_ADHOC),$(IPA_RELEASE)); \
		cp "$$IPA_SRC" "$$IPA_OUT" && touch "$$IPA_OUT" && echo "IPA: $$IPA_OUT"; \
	else \
		flutter build apk --$(BUILD_MODE) --flavor $(ANDROID_FLAVOR) $(PUB_FLAG) $(ENV_DEFINES) && \
		echo "APK: $(APK)"; \
	fi

build: track-guard
build: ruby-toolchain

dev: guard-local
	$(load-env)
	@if [ "$(TESTING)" = "true" ] && [ -z "$(TESTING_ANON_KEY)" ]; then \
		echo "No anon key in ../backend/.env/testing-local.env."; exit 1; \
	fi
	@if [ "$(TESTING)" != "true" ] && [ -z "$(RELEASE)" ] && [ ! -f "$(PROD_DEFINES)" ]; then \
		echo "ENV=$(ENV): release material not staged ($(PROD_DEFINES) missing). Use 'make deploy ENV=$(ENV) …' (vault-gated)."; exit 1; \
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
		dev_cleanup() { [ "$(RAM_MANAGED)" = "1" ] || $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; }; \
		RAM_KEEP=1 RC="$(RC)" $(RELEASE_SECRETS) fetch "$(if $(filter ios ios-adhoc simulator,$(TARGET)),apple,android)" $(ENV) || exit 1; \
		trap dev_cleanup EXIT INT TERM HUP; \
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
		DEV=$$(tools/pick_simulator.sh --pick); \
		if [ -z "$$DEV" ]; then \
			DEV=$$(tools/pick_simulator.sh --default); \
			xcrun simctl boot "$$DEV"; \
			open -a Simulator; \
		fi; \
		SIM_GID_ARGS=""; SIM_PLIST_BACKUP=""; \
		if [ -n "$(RELEASE)" ]; then \
			IOS_GID=$$(cat "$(RAM_DIR)/google-oauth-ios-client-id" 2>/dev/null || true); \
			if [ -n "$$IOS_GID" ]; then \
				SIM_PLIST_BACKUP=$$(tools/ios_google_oauth.sh apply "$$IOS_GID") || exit 1; \
				SIM_GID_ARGS="--dart-define=GOOGLE_OAUTH_IOS_CLIENT_ID=$$IOS_GID"; \
			fi; \
			trap '[ -n "$$SIM_PLIST_BACKUP" ] && tools/ios_google_oauth.sh restore "$$SIM_PLIST_BACKUP" >/dev/null 2>&1; [ "$(RAM_MANAGED)" = "1" ] || $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true' EXIT INT TERM HUP; \
		fi; \
		flutter run $(PUB_FLAG) $(ENV_DEFINES) $$SIM_GID_ARGS -d "$$DEV"; \
		if [ -n "$(RELEASE)" ]; then \
			[ -n "$$SIM_PLIST_BACKUP" ] && tools/ios_google_oauth.sh restore "$$SIM_PLIST_BACKUP" >/dev/null 2>&1; \
			[ "$(RAM_MANAGED)" = "1" ] || $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; \
		fi; \
	elif [ "$(TARGET)" = "ios" ] || [ "$(TARGET)" = "ios-adhoc" ]; then \
		DEVICE=$$(idevice_id -l 2>/dev/null | head -1); \
		if [ -z "$$DEVICE" ]; then echo "No iOS device connected."; exit 1; fi; \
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

# MCP-driven simulator login (Samay parity): focuses the login screen's email
# field and injects the address through Xcode's DeviceInteraction tools, because
# the macOS→Simulator keyboard path drops '@'. Interaction-only: never builds,
# installs, or launches, and refuses unless the login screen is on screen.
login:
	@python3 tools/xcode_login.py --target "$(TARGET)" --device "$(DEVICE)" $(if $(DRY_RUN),--dry-run,)

install: guard-local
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
		if [ ! -f "$$IPA" ]; then echo "No IPA built — run 'make build ENV=$(ENV) TARGET=ios MODE=adhoc' first."; exit 1; fi; \
		NEWER=$$(find $(IPA_INPUTS) -type f -newer "$$IPA" -print -quit 2>/dev/null); \
		if [ -n "$$NEWER" ]; then \
			echo "IPA is stale: $$NEWER is newer than $$IPA."; \
			echo "Rebuild first:  make build ENV=$(ENV) TARGET=ios MODE=adhoc"; \
			exit 1; \
		fi; \
		xcrun devicectl device install app --device "$$DEVICE" "$$IPA" && \
		echo "Installed to device $$DEVICE"; \
	elif [ "$(TARGET)" = "simulator" ]; then \
		APP="build/ios/iphonesimulator/Runner.app"; \
		if [ ! -d "$$APP" ]; then \
			echo "Simulator app not found at $$APP."; \
			exit 1; \
		fi; \
		if [ "$(ALL_SIMS)" = "1" ]; then \
			DEVS=$$(tools/pick_simulator.sh --all); \
			if [ -z "$$DEVS" ]; then \
				DEV=$$(tools/pick_simulator.sh --default); \
				xcrun simctl boot "$$DEV"; \
				open -a Simulator; \
				DEVS="$$DEV"; \
			fi; \
			for DEV in $$DEVS; do \
				xcrun simctl install "$$DEV" "$$APP" && echo "Installed to simulator $$DEV"; \
			done; \
		else \
			DEV=$$(tools/pick_simulator.sh --pick); \
			if [ -z "$$DEV" ]; then \
				DEV=$$(tools/pick_simulator.sh --default); \
				xcrun simctl boot "$$DEV"; \
				open -a Simulator; \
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
	@make build TARGET=$(TARGET) ENV="$(ENV)" MODE="$(MODE)" NO_PUB=$(NO_PUB) && \
		make install TARGET=$(TARGET) ENV="$(ENV)" MODE="$(MODE)" NO_PUB=$(NO_PUB)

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
		DEV=$$(tools/pick_simulator.sh --pick); \
		if [ -z "$$DEV" ]; then \
			echo "no booted simulator — skipped."; \
		elif ! xcrun simctl get_app_container "$$DEV" $(APP_ID) >/dev/null 2>&1; then \
			echo "$(APP_ID) not installed on simulator."; \
		else \
			xcrun simctl uninstall "$$DEV" $(APP_ID) && echo "Uninstalled $(APP_ID) from simulator $$DEV"; \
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
	dart analyze

secrets:
	@tools/check_secrets.sh

check: secrets ruby-toolchain
	dart analyze
	flutter analyze

hooks:
	@git config core.hooksPath tools/hooks
	@[ -x tools/hooks/pre-commit ] || { echo "tools/hooks/pre-commit missing or not executable"; exit 1; }
	@echo "core.hooksPath -> tools/hooks"

test:
	bash test/opt-008-makefile-static.sh
	flutter test test/tail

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

# ── Track-aware build + deploy ───────────────────────────────────────────────
# build ENV=staging|prod TARGET=ios|android TRACK=<list>   → validated build only
# deploy TARGET=ios|android|all TRACK=<list>       → build every platform in
#   scope (vault-gated), then publish the built artifact to each requested
#   store track via fastlane. TRACK is required, store-native, comma-separated;
#   there is NO TRACK=all.
deploy: TRACK_REQUIRED=true
deploy: ruby-toolchain track-guard
	@set -e; \
	if [ -n "$(DRY_RUN)" ]; then \
		echo "deploy: dry run (-n) — not fetching the vault or touching the RAM disk."; \
		echo "deploy: TARGET=$(TARGET) ENV=$(ENV) TRACK=$(TRACK)"; \
		exit 0; \
	fi; \
	targets="$(TARGET)"; \
	case "$$targets" in ios|android) : ;; all) targets="ios android";; *) echo "deploy: TARGET must be ios|android|all"; exit 1;; esac; \
	[ -x "$(RELEASE_SECRETS)" ] || { echo "deploy: needs executable $(RELEASE_SECRETS) (vault fetch/wipe)."; exit 1; }; \
	deploy_cleanup() { [ "$(RAM_MANAGED)" = "1" ] || $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; }; \
	trap deploy_cleanup EXIT INT TERM HUP; \
	$(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; \
	for t in $$targets; do \
		prof=$$(echo "ios ios-adhoc simulator" | grep -qw "$$t" && echo apple || echo android); \
		RAM_KEEP=1 RC="$(RC)" IOS_EXPORT_METHOD="$(IOS_EXPORT_METHOD)" $(RELEASE_SECRETS) fetch "$$prof" $(ENV); \
	done; \
	for t in $$targets; do $(MAKE) --no-print-directory build TARGET=$$t ENV="$(ENV)" TRACK="$(TRACK)" NO_PUB=$(NO_PUB) RAM_MANAGED=1; done; \
	$(MAKE) --no-print-directory publish TARGET="$(TARGET)" ENV="$(ENV)" TRACK="$(TRACK)" RAM_MANAGED=1

publish: TRACK_REQUIRED=true
publish: ruby-toolchain track-guard
	@set -e; \
	if [ -n "$(DRY_RUN)" ]; then \
		echo "publish: dry run (-n) — not fetching the vault or touching the RAM disk."; \
		echo "publish: TARGET=$(TARGET) ENV=$(ENV) TRACK=$(TRACK)"; \
		exit 0; \
	fi; \
	targets="$(TARGET)"; \
	case "$$targets" in ios|android) : ;; all) targets="ios android";; *) echo "publish: TARGET must be ios|android|all"; exit 1;; esac; \
	[ -x "$(RELEASE_SECRETS)" ] || { echo "publish: needs executable $(RELEASE_SECRETS) (vault fetch/wipe)."; exit 1; }; \
	pub_cleanup() { [ "$(RAM_MANAGED)" = "1" ] || $(RELEASE_SECRETS) wipe >/dev/null 2>&1 || true; true; }; \
	trap pub_cleanup EXIT INT TERM HUP; \
	for t in $$targets; do \
		case "$$t" in ios) profile=apple;; android) profile=android;; esac; \
		if [ "$(RAM_MANAGED)" != "1" ]; then \
			IOS_EXPORT_METHOD="$(IOS_EXPORT_METHOD)" $(RELEASE_SECRETS) fetch "$$profile" $(ENV); \
		fi; \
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
		[ "$(RAM_MANAGED)" = "1" ] || $(RELEASE_SECRETS) wipe; \
	done

ruby-toolchain:
	@bash tools/check_ruby_toolchain.sh --repair

# Signed release artifacts for BOTH platforms in one command (local-only,
# release material provisioned out-of-band). The per-platform targets are
# `build ENV=staging|prod TARGET=ios|android`; this target is just the two-step
# convenience wrapper (Samay parity).
release:
	@$(MAKE) build TARGET=ios ENV="$(ENV)" NO_PUB=$(NO_PUB)
	@$(MAKE) build TARGET=android ENV="$(ENV)" NO_PUB=$(NO_PUB)

# [SUPA-KONG] The local Docker stack registers the anon key via kong.yml (HS256),
# so there is no mint step — but a rotated anon key can drift from what Kong
# serves, which would make `make dev ENV=testing-local` 401. This verifies the
# backend's SUPABASE_ANON_KEY is the one Kong serves. No-op when there is no
# local Kong.
testing-kong-register:
	@ANON="$(TESTING_ANON_KEY)"; \
	[ -n "$$ANON" ] || { echo "testing-local: no SUPABASE_ANON_KEY in ../backend/.env/testing-local.env (run 'make -C ../backend init ENV=testing-local')."; exit 1; }; \
	KONG=$$(docker ps --format '{{.Names}}' --filter publish=$(TESTING_KONG_PORT) | head -1); \
	if [ -z "$$KONG" ]; then \
		echo "testing-local: no Kong on 127.0.0.1:$(TESTING_KONG_PORT) — nothing to check."; \
	elif docker exec "$$KONG" sh -c 'grep -qF "$1" /usr/local/kong/kong.yml' _ "$$ANON" 2>/dev/null; then \
		echo "testing-local: anon key already registered in $$KONG"; \
	else \
		echo "testing-local: WARNING: the backend anon key is NOT in $$KONG's kong.yml (rotate/re-init the backend stack)."; \
	fi

bundle-install: ruby-toolchain
	@[ -f Gemfile ] || { echo "No Gemfile."; exit 1; }
	$(BREW_BUNDLE) install
