#!/usr/bin/env bash
# Script: update.sh
# Description: Workspace root Source update entrypoint delegating to tyyoj-infra/scripts/update_prod.sh.
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
if [[ -n "${TYYOJ_ROOT:-}" && -f "$TYYOJ_ROOT/tyyoj-infra/scripts/update_prod.sh" ]]; then
  RESOLVED_ROOT="$(cd -- "$TYYOJ_ROOT" && pwd)"
elif [[ -f "$SCRIPT_DIR/tyyoj-infra/scripts/update_prod.sh" ]]; then
  RESOLVED_ROOT="$SCRIPT_DIR"
elif [[ -f "$SCRIPT_DIR/../tyyoj-infra/scripts/update_prod.sh" ]]; then
  RESOLVED_ROOT="$(cd -- "$SCRIPT_DIR/.." && pwd)"
else
  echo "ERROR: Cannot locate tyyoj-infra/scripts/update_prod.sh from $SCRIPT_DIR." >&2
  exit 1
fi

export TYYOJ_ROOT="$RESOLVED_ROOT"
exec "$RESOLVED_ROOT/tyyoj-infra/scripts/update_prod.sh" "$@"
