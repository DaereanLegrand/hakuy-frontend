.PHONY: install test build run clean dev supabase-start supabase-stop supabase-status supabase-reset build-local ipa-local ipa ios-install

# ── Configuration ─────────────────────────────────────────────────────────────

# Target device. Leave empty to let Flutter auto-detect (e.g., standard emulator).
# Run `make dev TARGET=waydroid` to automatically resolve and connect to Waydroid.
# Run `make dev TARGET=emulator-5554` to target a specific standard emulator.
# Run `make dev TARGET=ios` to build an unsigned .ipa for AltStore sideloading.
TARGET ?=

# Number of commits to go back when building/installing.
# Empty = current HEAD.  Set PREVIOUS=3 to build/install HEAD~3.
PREVIOUS ?=

# ── Supabase ──────────────────────────────────────────────────────────────────

## Start the local Supabase Docker stack.
## After first run, copy the printed anon key into supabase/.env.local
supabase-start:
	supabase start

## Stop the local Supabase Docker stack (keeps data).
supabase-stop:
	supabase stop

## Show running service URLs and keys.
supabase-status:
	supabase status

## Reset local DB and re-apply all migrations + seeds.
supabase-reset:
	supabase db reset

# ── Flutter ───────────────────────────────────────────────────────────────────

## Run/build the app pointing at the local Supabase stack.
## Reads credentials from supabase/.env.local automatically.
## TARGET=ios  → build unsigned .ipa for AltStore
## TARGET=waydroid → run on Waydroid
## TARGET=<device> → run on specific Android device
dev:
	@if [ ! -f supabase/.env.local ]; then \
		echo "❌  supabase/.env.local not found. Copy from template and fill your anon key."; \
		exit 1; \
	fi
	@set -a; . ./supabase/.env.local; set +a; \
	if [ "$(TARGET)" = "ios" ]; then \
		flutter build ios --no-pub --release --no-codesign \
			--dart-define=LOCAL=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY" && \
		cd build/ios && rm -rf Payload && mkdir Payload && \
		cp -R iphoneos/Runner.app Payload/ && \
		zip -r -y ipa/juega.ipa Payload && rm -rf Payload && \
		echo "✅  IPA built: build/ios/ipa/juega.ipa"; \
	elif [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		adb connect "$$IP:5555"; \
		flutter run --no-pub -d "$$IP:5555" \
			--dart-define=LOCAL=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"; \
	elif [ -n "$(TARGET)" ]; then \
		flutter run --no-pub -d "$(TARGET)" \
			--dart-define=LOCAL=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"; \
	else \
		flutter run --no-pub \
			--dart-define=LOCAL=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"; \
	fi

## Run the app pointing at production Supabase.
## Requires PROD_ANON_KEY to be set in your shell environment.
prod:
	flutter run --no-pub \
		--dart-define=SUPABASE_URL=https://juega-api.qallariy.lat \
		--dart-define=SUPABASE_ANON_KEY="$$PROD_ANON_KEY"

## Run the app (no credential injection — uses compiled defaults or prod .env)
run:
	flutter run --no-pub

## Build against local Supabase.
## PREVIOUS=X  → checkout HEAD~X, build, restore to HEAD
## TARGET=ios  → unsigned .ipa   (AltStore)
## (default)   → debug APK       (Android)
build-local:
	@_REF=$$(git rev-parse --abbrev-ref HEAD); \
	git stash push -m "build_save" 2>/dev/null; \
	if [ -n "$(PREVIOUS)" ]; then \
		if ! git checkout HEAD~$(PREVIOUS) --quiet; then \
			echo "❌  HEAD~$(PREVIOUS) does not exist"; \
			git checkout $$_REF --quiet; \
			git stash pop 2>/dev/null; \
			exit 1; \
		fi; \
	else \
		git pull; \
	fi; \
	set -a; . ./supabase/.env.local; set +a; \
	if [ "$(TARGET)" = "ios" ]; then \
		flutter build ios --release --no-codesign \
			--dart-define=LOCAL=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY" && \
		cd build/ios && rm -rf Payload && mkdir Payload && \
		cp -R iphoneos/Runner.app Payload/ && \
		zip -r -y ipa/juega.ipa Payload && rm -rf Payload && \
		echo "✅  IPA built: build/ios/ipa/juega.ipa"; \
	else \
		flutter build apk --debug \
			--dart-define=LOCAL=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"; \
	fi; \
	git checkout $$_REF --quiet; \
	git stash pop 2>/dev/null; \
	true

## Build unsigned .ipa with local Supabase (shorthand)
ipa-local:
	@$(MAKE) build-local TARGET=ios

# ── iOS Device Install ───────────────────────────────────────────────────────

## Build .ipa on macvm, pull it back, and sideload via AltServer.
## Requires: ssh macvm, scp, altserver, and Anisette server running locally.
## Override defaults via env or make vars:
##   IOS_UDID, APPLE_ID, APPLE_PASSWORD
IOS_UDID      ?= 00008110-000254960A79401E
APPLE_ID      ?= burner.dom@icloud.com
APPLE_PASSWORD ?=

ios-install:
	ssh macvm "zsh -c 'source ~/.zprofile; source ~/.zshrc 2>/dev/null; export PATH; cd /Users/daerean/Codes/juega-app-2 && \
		_REF=\$$(git rev-parse --abbrev-ref HEAD); \
		git stash push -m \"build_save\" 2>/dev/null; \
		if [ -n \"$(PREVIOUS)\" ]; then \
			if ! git checkout HEAD~$(PREVIOUS) --quiet; then \
				echo \"❌  HEAD~$(PREVIOUS) does not exist\"; \
				git checkout \$$_REF --quiet; \
				git stash pop 2>/dev/null; \
				exit 1; \
			fi; \
		else \
			git pull; \
		fi && \
		make SHELL=/bin/zsh build-local TARGET=ios && \
		git checkout \$$_REF --quiet; \
		git stash pop 2>/dev/null; \
		true'"
	mkdir -p ./build/ios/ipa
	scp macvm:/Users/daerean/Codes/juega-app-2/build/ios/ipa/juega.ipa ./build/ios/ipa/
	@if [ -z "$(APPLE_PASSWORD)" ]; then \
		echo "❌  APPLE_PASSWORD is not set. Export it or pass it via make:  make ios-install APPLE_PASSWORD=..."; \
		exit 1; \
	fi
	ALTSERVER_ANISETTE_SERVER="http://127.0.0.1:6969" \
	altserver -u $(IOS_UDID) -a $(APPLE_ID) -p $(APPLE_PASSWORD) ./build/ios/ipa/juega.ipa

## Install APK via ADB.
## PREVIOUS=X  → checkout HEAD~X, install pre-built APK, restore to HEAD
install:
	@_REF=$$(git rev-parse --abbrev-ref HEAD); \
	git stash push -m "install_save" 2>/dev/null; \
	if [ -n "$(PREVIOUS)" ]; then \
		if ! git checkout HEAD~$(PREVIOUS) --quiet; then \
			git checkout $$_REF --quiet; \
			git stash pop 2>/dev/null; \
			exit 1; \
		fi; \
	fi; \
	adb install -r build/app/outputs/flutter-apk/app-release.apk; \
	git checkout $$_REF --quiet; \
	git stash pop 2>/dev/null; \
	true

## Launch via ADB (Agnostic: Works for Waydroid, Emulator, or Physical)
test:
	adb shell monkey -p com.juega.juega -c android.intent.category.LAUNCHER 1

## Clean build artifacts
clean:
	rm -rf ./build/app/outputs/flutter-apk/app-release.apk \
		./build/app/outputs/flutter-apk/app-debug.apk \
		./build/ios/ipa

# ── Debugging ──────────────────────────────────────────────────────────────────

## Stream Android logs filtered to Flutter + crashes.
android-logs:
	adb logcat -v time -s flutter,AndroidRuntime

## Stream iOS device system logs (requires connected iPhone + libimobiledevice).
ios-logs:
	idevicesyslog

## Run on Android with debug mode and DevTools.
android-debug:
	@set -a; . ./supabase/.env.local; set +a; \
	flutter run --debug \
		--dart-define=LOCAL=true \
		--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
		--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"
