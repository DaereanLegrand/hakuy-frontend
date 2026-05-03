.PHONY: install test build run clean dev supabase-start supabase-stop supabase-status supabase-reset build-local

# ── Configuration ─────────────────────────────────────────────────────────────

# Target device. Leave empty to let Flutter auto-detect (e.g., standard emulator).
# Run `make dev TARGET=waydroid` to automatically resolve and connect to Waydroid.
# Run `make dev TARGET=emulator-5554` to target a specific standard emulator.
TARGET ?=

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

## Run the app pointing at the local Supabase stack.
## Reads credentials from supabase/.env.local automatically.
dev:
	@if [ ! -f supabase/.env.local ]; then \
		echo "❌  supabase/.env.local not found. Copy from template and fill your anon key."; \
		exit 1; \
	fi
	@set -a; . ./supabase/.env.local; set +a; \
	if [ "$(TARGET)" = "waydroid" ]; then \
		IP=$$(waydroid status | awk '/IP address:/ {print $$3}'); \
		adb connect "$$IP:5555"; \
		flutter run -d "$$IP:5555" \
			--dart-define=LOCAL=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"; \
	elif [ -n "$(TARGET)" ]; then \
		flutter run -d "$(TARGET)" \
			--dart-define=LOCAL=true \
			--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
			--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"; \
	else \
		flutter run \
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

## Build a debug APK against local Supabase
build-local:
	@set -a; . ./supabase/.env.local; set +a; \
	flutter build apk --debug \
		--dart-define=LOCAL=true \
		--dart-define=SUPABASE_URL="$$SUPABASE_URL" \
		--dart-define=SUPABASE_ANON_KEY="$$SUPABASE_ANON_KEY"

## Build a release APK pointing at production Supabase.
## Requires PROD_ANON_KEY to be set in your shell environment.
build:
	flutter build apk --no-pub --release \
		--dart-define=SUPABASE_URL=https://juega-api.qallariy.lat \
		--dart-define=SUPABASE_ANON_KEY="$$PROD_ANON_KEY"

## Install APK via ADB (Agnostic: Works for Waydroid, Emulator, or Physical)
install:
	adb install -r build/app/outputs/flutter-apk/app-release.apk

## Launch via ADB (Agnostic: Works for Waydroid, Emulator, or Physical)
test:
	adb shell monkey -p com.juega.juega -c android.intent.category.LAUNCHER 1

## Clean build artifacts
clean:
	rm -rf ./build/app/outputs/flutter-apk/app-release.apk \
		./build/app/outputs/flutter-apk/app-debug.apk
