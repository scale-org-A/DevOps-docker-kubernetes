#!/usr/bin/env bash
set -euo pipefail
python3 -m pip install --user yamllint >/dev/null
export PATH="$HOME/.local/bin:$PATH"
# target directories/files
FILES=(k8s k8s/observability k8s/kustomize docker-compose.yml)
for f in "${FILES[@]}"; do
  if [ -e "$f" ]; then
    yamllint -c .yamllint.yaml "$f" || true
  fi
done
