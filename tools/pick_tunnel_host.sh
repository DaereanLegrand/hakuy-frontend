#!/usr/bin/env bash
# Resolve the SSH host used by the adb tunnels (Hakuy + the reference app share this).
#
# Policy: when the local-network laptop is reachable (192.168.0.200 by
# default), the tunnel MUST use it (laptop-local) — adb auth over the LAN.
# Otherwise fall back to the remote alias (laptop — e.g. Tailscale).
#
# Overrides (env): TUNNEL_LAN_IP, TUNNEL_LAN_HOST, TUNNEL_REMOTE_HOST.
set -euo pipefail

LAN_IP="${TUNNEL_LAN_IP:-192.168.0.200}"
LAN_HOST="${TUNNEL_LAN_HOST:-laptop-local}"
REMOTE_HOST="${TUNNEL_REMOTE_HOST:-laptop}"

case "$(uname)" in
  Darwin) PING_ARGS=(-c 1 -W 1000) ;;
  *)      PING_ARGS=(-c 1 -W 1) ;;
esac

if ping "${PING_ARGS[@]}" "$LAN_IP" >/dev/null 2>&1; then
  echo "$LAN_HOST"
else
  echo "$REMOTE_HOST"
fi
