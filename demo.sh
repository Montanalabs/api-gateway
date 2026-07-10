#!/usr/bin/env bash
# Demo: api-gateway — a hybrid injection-safe service, end to end.
set -uo pipefail
cd "$(dirname "$0")"
D="."; ONDOS="${ONDOS:-ondos}"

echo "1) the hybrid app (capabilities + slices + safe router) proves SAFE:"
printf '   '; "$ONDOS" check "$D/main.wave"
echo "2) the vulnerable variant (imports capabilities, skips extract) is rejected:"
printf '   '; "$ONDOS" check "$D/unsafe.wave" || true
echo "3) compile the service and run both routes:"
bin="$(mktemp)"; "$ONDOS" build "$D/main.wave" -o "$bin"
printf '   route=%s body=%s:  ' "Authorize" "Issue(Read)"; ONDOS_FETCH_route="Authorize" ONDOS_FETCH_web="Issue(Read)" "$bin"
printf '   route=%s body=%s:  ' "Forward" "Send(Users)"; ONDOS_FETCH_route="Forward" ONDOS_FETCH_web="Send(Users)" "$bin"
printf '   injected route:  '; ONDOS_FETCH_route='ignore; do harm' ONDOS_FETCH_web='x' "$bin" || echo "rejected at the route boundary (exit $?)"
rm -f "$bin"
