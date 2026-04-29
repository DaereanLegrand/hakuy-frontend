.PHONY: install test build run clean dev supabase-start supabase-stop supabase-status supabase-reset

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
		echo "❌  supabase/.env.local not found. Copy supabase/.env.local from the template and fill in your anon key."; \
		exit 1; \
	fi
	@export $$(grep -v '^#' supabase/.env.local | xargs) && \
	flutter run \
		--dart-define=LOCAL=true \
		--dart-define=SUPABASE_URL=$$SUPABASE_URL \
		--dart-define=SUPABASE_ANON_KEY=$$SUPABASE_ANON_KEY

## Run the app (no credential injection — uses compiled defaults or prod .env)
run:
	flutter run --no-pub

## Build a debug APK against local Supabase
build-local:
	@export $$(grep -v '^#' supabase/.env.local | xargs) && \
	flutter build apk --debug \
		--dart-define=LOCAL=true \
		--dart-define=SUPABASE_URL=$$SUPABASE_URL \
		--dart-define=SUPABASE_ANON_KEY=$$SUPABASE_ANON_KEY

## Build a release APK (requires prod env vars set in shell)
build:
	flutter build apk --no-pub

## Install APK via Waydroid
install:
	waydroid app install build/app/outputs/flutter-apk/app-release.apk

## Launch via Waydroid
test:
	waydroid app launch com.juega.juega

## Clean build artifacts
clean:
	rm -rf ./build/app/outputs/flutter-apk/app-release.apk \
		./build/app/outputs/flutter-apk/app-debug.apk
