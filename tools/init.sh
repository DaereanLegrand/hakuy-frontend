#!/usr/bin/env bash
# Interactive local setup for the Hakuy app. gum-driven; back/quit on every menu.
# Writes/updates the single .env (backend pointer). Staging/prod release secrets
# are vault-gated and materialized into a RAM disk at release time
# (tools/release-secrets.sh). See docs/ENVIRONMENTS.md.
set -euo pipefail
cd "$(dirname "$0")/.."

APP="hakuy"
KONG_PORT="${KONG_PORT:-53386}"
TESTING_URL="hakuy-api-testing.qallariy.lat"
PROD_URL="hakuy-api.qallariy.lat"
STACK_ENV="../backend/supabase/.env"
ROOT_ENV=".env"

bold() { printf '\033[1m%s\033[0m\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }
[ -t 0 ] || { echo "make init requires an interactive terminal"; exit 1; }

# Upsert KEY=VALUE into $1, preserving all other lines.
upsert() { # upsert <file> <key> <value>
  local f="$1" k="$2" v="$3" tmp
  tmp="$(mktemp)"
  [ -f "$f" ] && grep -v "^${k}=" "$f" > "$tmp" || true
  printf '%s=%s\n' "$k" "$v" >> "$tmp"
  mv "$tmp" "$f"
}

clear
bold "== $APP app setup =="
echo
bold "Requirements"
ok=1
for t in flutter gum; do have "$t" && echo "  ok   $t" || { echo "  MISS $t (required)"; ok=0; }; done
echo
[ "$ok" -eq 1 ] || { echo "Install the required tools, then re-run 'make init'."; exit 1; }

anon="$(sed -n 's/^SUPABASE_ANON_KEY=//p' "$STACK_ENV" 2>/dev/null | head -1 | tr -d '"' || true)"

mode="" url=""
while :; do
  choice=$(gum choose --header "App backend (see docs/ENVIRONMENTS.md)" \
    "testing-local (local Docker stack, http://127.0.0.1:$KONG_PORT)" \
    "testing (hosted testing API — https://$TESTING_URL)" \
    "prod (https://$PROD_URL)" \
    "quit")
  case "$choice" in
    testing-local*) mode=testing-local; url="http://127.0.0.1:$KONG_PORT"; break ;;
    testing*)       mode=testing;       url="https://$TESTING_URL"; break ;;
    prod*)          mode=prod;          url="https://$PROD_URL"; break ;;
    *) echo "aborted"; exit 0 ;;
  esac
done

if [ -z "$anon" ]; then
  anon=$(gum input --placeholder "SUPABASE_ANON_KEY (public)" --prompt "anon key> ") || true
fi

umask 177
[ -f "$ROOT_ENV" ] || printf '# Hakuy frontend — single local env (see .env.example).\n' > "$ROOT_ENV"
upsert "$ROOT_ENV" SUPABASE_URL "$url"
[ -n "$anon" ] && upsert "$ROOT_ENV" SUPABASE_ANON_KEY "$anon"
upsert "$ROOT_ENV" API_TESTING_URL "https://$TESTING_URL"
upsert "$ROOT_ENV" API_PROD_URL "https://$PROD_URL"
chmod 600 "$ROOT_ENV"
echo
echo "wrote $ROOT_ENV (mode=$mode, url=$url)"
echo "next: make start ENV=testing-local   # run against the local stack"
echo "      make start ENV=testing         # hosted testing API"
echo "      make build ENV=staging|prod TARGET=…   # vault-gated release build"
