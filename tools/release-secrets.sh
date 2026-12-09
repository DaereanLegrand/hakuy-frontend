#!/usr/bin/env bash
# Hakuy — fetch a vault profile into a RAM disk, or wipe it.
# Runs on the Mac (local builds) or inside the ephemeral build VM; never on the
# vault host.
set -euo pipefail

# Vault host is DNS/tailnet-name + LAN-IP of the SAME machine; pick whichever
# route is up (the vault account has a forced command, so a remote `true` is
# denied — resolve the alias locally and TCP-check port 22 instead). Order:
# LAN first (`laptop-local`), tailnet fallback. Override with VAULT_HOST
# (single) or VAULT_HOSTS.
VAULT_HOSTS="${VAULT_HOSTS:-${VAULT_HOST:-vault@laptop-local vault@laptop}}"
RAM_DIR_DEFAULT="/Volumes/HakuyRAM-$$-$(od -An -N2 -tu2 /dev/urandom | tr -d ' ')"
RAM_DIR="${RAM_DIR:-$RAM_DIR_DEFAULT}"
RAM_NAME="${RAM_NAME:-$(basename "$RAM_DIR")}"
RAM_MB="${RAM_MB:-4096}"
# Marker proving the mount is OUR volatile RAM disk (never persistent storage),
# and that a pre-existing mount is not a stale leftover from a prior run.
RAM_MARKER=".qallariy-ram"
KEYCHAIN="${RAM_DIR}/build.keychain-db"
KC_PASS_FILE="${RAM_DIR}/.kcpass"

select_vault_host() {
  local h host
  for h in $VAULT_HOSTS; do
    host="$(ssh -G "$h" 2>/dev/null | awk '/^hostname /{print $2; exit}')"
    [ -n "$host" ] || host="${h#*@}"
    if nc -z -G 3 "$host" 22 >/dev/null 2>&1; then printf '%s\n' "$h"; return 0; fi
  done
  return 1
}

mount_ram() {
  if [ -d "$RAM_DIR" ]; then
    # Fail closed: never reuse a stale RAM disk (old secrets could persist and
    # would be silently augmented). Eject it and start clean.
    [ -f "$RAM_DIR/$RAM_MARKER" ] || {
      echo "release-secrets: $RAM_DIR exists without the $RAM_MARKER marker — refusing to reuse a stale RAM disk." >&2
      echo "                 Eject it first: diskutil eject \"$RAM_DIR\"" >&2
      exit 1
    }
    return 0
  fi
  local dev
  dev="$(hdiutil attach -nomount "ram://$((RAM_MB * 2048))" | tr -d '[:space:]')"
  [ -n "$dev" ] || { echo "release-secrets: could not create a RAM device" >&2; exit 1; }
  diskutil eraseVolume APFS "$RAM_NAME" "$dev" >/dev/null
  [ -d "$RAM_DIR" ] || { echo "release-secrets: RAM disk $RAM_NAME did not mount at $RAM_DIR" >&2; exit 1; }
  echo "release-secrets: RAM disk $RAM_NAME mounted at $RAM_DIR"
  : > "$RAM_DIR/$RAM_MARKER"; chmod 600 "$RAM_DIR/$RAM_MARKER"
}

# Remove EVERYTHING on the RAM disk, then eject it (detaching frees the memory).
# If the eject fails the contents are already gone; warn so it is never silently
# left mounted.
wipe() {
  gpgconf --kill gpg-agent >/dev/null 2>&1 || true
  if [ -d "$RAM_DIR" ]; then
    find "$RAM_DIR" -mindepth 1 -maxdepth 1 -exec rm -rf {} + 2>/dev/null || true
    diskutil eject "$RAM_DIR" >/dev/null 2>&1 \
      || echo "release-secrets: WARN: could not eject $RAM_DIR (contents wiped) — eject it manually." >&2
  fi
}

setup_keychain() {
  security delete-keychain "$KEYCHAIN" >/dev/null 2>&1 || true
  local p
  p="$(openssl rand -hex 24)"
  printf '%s' "$p" > "$KC_PASS_FILE"; chmod 600 "$KC_PASS_FILE"
  security create-keychain -p "$p" "$KEYCHAIN"
  security set-keychain-settings -lut 3600 "$KEYCHAIN"
  security unlock-keychain -p "$p" "$KEYCHAIN"
  security list-keychains -d user -s "$KEYCHAIN" login.keychain-db
}

case "${1:-}" in
  fetch)
    profile="${2:?usage: release-secrets.sh fetch <android|apple> [env]}"
    # Environment: prod (default) uses the flat broker profiles (android|apple);
    # staging/testing use the env-scoped app-build profiles (staging-android /
    # staging-apple, testing-android / testing-apple).
    ENV="${3:-${ENV:-prod}}"
    case "$ENV" in
      prod)    BROKER_PROFILE="$profile" ;;
      staging|testing) BROKER_PROFILE="${ENV}-${profile}" ;;
      *) echo "release-secrets: unknown env '$ENV' (use prod|staging|testing)" >&2; exit 2 ;;
    esac
    # iOS export method: store (app-store-connect, default) or ad-hoc.
    EXPORT_METHOD="${IOS_EXPORT_METHOD:-app-store-connect}"
    vault_host="$(select_vault_host)" || { echo "release-secrets: no vault host reachable (tried: $VAULT_HOSTS)" >&2; exit 1; }
    echo "release-secrets: vault host $vault_host (env=$ENV, profile=$BROKER_PROFILE)"
    mount_ram; umask 077; setup_keychain
    # Atomic (caller action): if the fetch fails, wipe immediately (never leave
    # a half-materialized RAM disk). On success the material is handed to the
    # build/publish step, which owns the wipe (see the Makefile traps).
    trap 'rc=$?; { [ "${rc:-0}" -ne 0 ] && wipe; } || true' EXIT
    trap 'wipe; exit 130' INT TERM HUP
    # The broker needs TWO verbs: a TTY `unlock` (one GPG prompt) then a
    # non-TTY `fetch` (clean base64 — a TTY would mix the pinentry UI into the
    # payload). The app travels ON THE WIRE (`unlock hakuy`, `fetch hakuy <p>`)
    # so one operator key (router entrypoint) serves every app; a pinned hakuy
    # key accepts the same form (it strips the matching app). The action is
    # still atomic: any failure wipes the RAM disk.
    #
    # FAIL CLOSED: the app and whether it has a backend are per-Makefile facts.
    # There is deliberately NO default — a caller that forgets either one must
    # abort rather than silently fetch another app's material or invent one.
    : "${VAULT_APP:?VAULT_APP must be set explicitly by the app Makefile (e.g. samay|hakuy|ruway)}"
    case "${BACKEND:-}" in
      true|false) : ;;
      *) echo "release-secrets: BACKEND must be explicitly 'true' or 'false' (got '${BACKEND:-<unset>}')." >&2; exit 2 ;;
    esac
    ssh -t "$vault_host" "unlock $VAULT_APP"
    ssh -T "$vault_host" "fetch $VAULT_APP $BROKER_PROFILE" | base64 -D | tar -xf - -C "$RAM_DIR"
    chmod 600 "$RAM_DIR"/* 2>/dev/null || true
    # App config for the release build, kept in RAM. `make build ENV=staging|prod`
    # consumes it via --dart-define-from-file. All-or-nothing: a profile missing
    # any of these required entries aborts the fetch (no fallback to .env).
    if [ "$BACKEND" = "true" ]; then
      for entry in supabase-url supabase-anon-key; do
        [ -s "$RAM_DIR/$entry" ] || {
          echo "release-secrets: vault profile '$profile' missing required entry: $entry" >&2
          exit 1
        }
      done
      {
        printf 'SUPABASE_URL=%s\n' "$(cat "$RAM_DIR/supabase-url")"
        printf 'SUPABASE_ANON_KEY=%s\n' "$(cat "$RAM_DIR/supabase-anon-key")"
      } > "$RAM_DIR/dart_defines.env"
      # Shared tiles token -> the app's `--dart-define=TILES_TOKEN` (the gated
      # Caddy gateway in front of Martin). Required: the release build takes the
      # token ONLY from this vault material, so a profile without it must not
      # produce a signed build that 401s every tile.
      if [ -s "$RAM_DIR/tiles-token" ]; then
        printf 'TILES_TOKEN=%s\n' "$(cat "$RAM_DIR/tiles-token")" >> "$RAM_DIR/dart_defines.env"
      else
        echo "release-secrets: vault profile '$BROKER_PROFILE' has no tiles-token — refusing (maps would 401)" >&2
        exit 1
      fi
      # Google OAuth client ids -> the native sign-in defines. The Web client is
      # the Android `serverClientId`; the iOS client is added to the app-build
      # profile on iOS. Both are public; absent means the button is hidden.
      if [ -s "$RAM_DIR/google-oauth-client-id" ]; then
        printf 'GOOGLE_OAUTH_CLIENT_ID=%s\n' "$(cat "$RAM_DIR/google-oauth-client-id")" >> "$RAM_DIR/dart_defines.env"
      else
        echo "release-secrets: WARN vault profile '$profile' has no google-oauth-client-id (Google sign-in hidden)" >&2
      fi
    else
      # Backend-less app (BACKEND=false): no Supabase/OAuth/Firebase material
      # exists and none must be invented. Still materialize the file the build
      # passes to `--dart-define-from-file`, empty.
      : > "$RAM_DIR/dart_defines.env"
    fi
    # RevenueCat public SDK keys — OPT-IN: only when the caller passes RC=true
    # (the app-build profile emits them via emit_opt). At least one key must be
    # present, else RC=true is a hard failure.
    if [ "${RC:-false}" = "true" ]; then
      rc_any=0
      for pair in \
        "revenuecat-public-sdk-key-apple:REVENUECAT_PUBLIC_SDK_KEY_APPLE" \
        "revenuecat-public-sdk-key-google:REVENUECAT_PUBLIC_SDK_KEY_GOOGLE" \
        "revenuecat-test-store-key:REVENUECAT_TEST_STORE_KEY"; do
        file="${pair%%:*}"; var="${pair##*:}"
        if [ -s "$RAM_DIR/$file" ]; then
          printf '%s=%s\n' "$var" "$(cat "$RAM_DIR/$file")" >> "$RAM_DIR/dart_defines.env"
          rc_any=1
        fi
      done
      [ "$rc_any" = "1" ] || {
        echo "release-secrets: RC=true but profile '$BROKER_PROFILE' has no RevenueCat public key" >&2
        exit 1
      }
    fi
    chmod 600 "$RAM_DIR/dart_defines.env"
    if [ "$profile" = "apple" ]; then
      # Import the distribution identity into the throwaway keychain, install the
      # provisioning profile, and emit ExportOptions.plist for `flutter build ipa`.
      # Ad-hoc builds (IOS_EXPORT_METHOD=ad-hoc) use the Ad Hoc profile; store
      # builds (default) use the App Store profile. Both carry the distribution
      # certificate.
      case "$EXPORT_METHOD" in
        ad-hoc) PI="$RAM_DIR/adhoc-provisioning-profile.mobileprovision" ;;
        *)      PI="$RAM_DIR/provisioning-profile.mobileprovision" ;;
      esac
      [ -s "$PI" ] || { echo "release-secrets: profile '$BROKER_PROFILE' has no $(basename "$PI") for export method '$EXPORT_METHOD'." >&2; exit 1; }
      security import "$RAM_DIR/distribution-cert.p12" -k "$KEYCHAIN" \
        -P "$(cat "$RAM_DIR/distribution-cert-password")" \
        -T /usr/bin/codesign -T /usr/bin/security
      security set-key-partition-list -S apple-tool:,apple:,codesign: -s \
        -k "$(cat "$KC_PASS_FILE")" "$KEYCHAIN" >/dev/null
      # Install into BOTH profile locations: the legacy path (pre-Xcode-16) and
      # the Xcode 16+ path (Xcode 26/27 hosts).
      mkdir -p "$HOME/Library/MobileDevice/Provisioning Profiles" \
               "$HOME/Library/Developer/Xcode/UserData/Provisioning Profiles"
      cp "$PI" "$HOME/Library/MobileDevice/Provisioning Profiles/$VAULT_APP.mobileprovision"
      cp "$PI" "$HOME/Library/Developer/Xcode/UserData/Provisioning Profiles/$VAULT_APP.mobileprovision"
      PROF_NAME="$(security cms -D -i "$PI" | plutil -extract Name raw -)"
      PROF_TEAM="$(security cms -D -i "$PI" | plutil -extract TeamIdentifier.0 raw -)"
      BUNDLE_ID="$(cat "$RAM_DIR/apple-bundle-id")"
      cat > "$RAM_DIR/ExportOptions.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>method</key><string>$EXPORT_METHOD</string>
  <key>teamID</key><string>$PROF_TEAM</string>
  <key>signingStyle</key><string>manual</string>
  <key>provisioningProfiles</key><dict>
    <key>$BUNDLE_ID</key><string>$PROF_NAME</string>
  </dict>
  <key>destination</key><string>export</string>
</dict></plist>
PLIST
      chmod 600 "$RAM_DIR/ExportOptions.plist"
      echo "apple signing staged (profile: $PROF_NAME, team: $PROF_TEAM, method: $EXPORT_METHOD)"
    fi
    echo "vault profile '$BROKER_PROFILE' materialized in $RAM_DIR"
    # RAM_KEEP=1: the outer target consumes the material and owns the wipe
    # (single-passphrase deploy/build/publish). Disarm the failure-wipe trap so
    # a still-successful fetch does not eject the disk before it is used.
    if [ "${RAM_KEEP:-0}" = "1" ]; then
      trap - EXIT INT TERM HUP
    fi
    ;;
  wipe) wipe ;;
  env)
    profile="${2:?usage: release-secrets.sh env <android|apple>}"
    [ -d "$RAM_DIR" ] || { echo "release-secrets: $RAM_DIR not mounted — run 'fetch $profile' first." >&2; exit 1; }
    case "$profile" in
      apple)
        # Multi-line secrets land as files; the ASC key is base64 in the vault.
        ASC_B64="$RAM_DIR/asc-api-key.p8.b64"
        if [ -s "$ASC_B64" ]; then
          base64 -D < "$ASC_B64" > "$RAM_DIR/asc-api-key.p8"
          chmod 600 "$RAM_DIR/asc-api-key.p8"
        fi
        printf 'export APP_STORE_CONNECT_API_KEY_ID=%s\n' "$(cat "$RAM_DIR/asc-key-id" 2>/dev/null)"
        printf 'export APP_STORE_CONNECT_API_ISSUER_ID=%s\n' "$(cat "$RAM_DIR/asc-issuer-id" "$RAM_DIR/issuer-id" 2>/dev/null | head -1)"
        printf 'export APP_STORE_CONNECT_API_KEY=%s\n' "$RAM_DIR/asc-api-key.p8"
        ;;
      android)
        printf 'export PLAY_SERVICE_ACCOUNT_JSON=%s\n' "$RAM_DIR/play-upload-service-account.json"
        ;;
      *) echo "release-secrets: env supports apple|android (got '$profile')." >&2; exit 2 ;;
    esac
    ;;
  *) echo "usage: $0 fetch <android|apple> [prod|staging|testing] | env <apple|android> | wipe  (IOS_EXPORT_METHOD=ad-hoc for an ad-hoc IPA)" >&2; exit 2 ;;
esac
