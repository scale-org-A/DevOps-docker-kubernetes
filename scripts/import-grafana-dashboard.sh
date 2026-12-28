#!/usr/bin/env bash
set -euo pipefail
: "${GRAFANA_URL?Need GRAFANA_URL}":
: "${GRAFANA_API_KEY?Need GRAFANA_API_KEY}":
FILE="${1:-k8s/observability/grafana-dashboard-pedidos.json}"
if [ ! -f "$FILE" ]; then
  echo "File not found: $FILE" >&2
  exit 2
fi

# Prefer the Python helper (bundled) for reliable JSON wrapping
if command -v python3 >/dev/null 2>&1; then
  python3 scripts/import-grafana-dashboard.py "$FILE"
  exit $?
fi

# Fallback: use curl with manual wrapping (requires jq)
if ! command -v jq >/dev/null 2>&1; then
  echo "jq not found and python3 not available; please install jq or python3" >&2
  exit 3
fi

PAYLOAD=$(jq -n --slurpfile d "$FILE" '{dashboard: $d[0], overwrite: true}')
curl -S -H "Authorization: Bearer $GRAFANA_API_KEY" -H "Content-Type: application/json" \
  -X POST "$GRAFANA_URL/api/dashboards/db" -d "$PAYLOAD"
