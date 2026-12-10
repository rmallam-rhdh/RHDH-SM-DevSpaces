#!/usr/bin/env bash
# Delegates customer-name and domain checks to the external client-sanitization-guard skill
# so zero blocked customer identifiers ever live inside this repository.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
AUDIT="${HOME}/.gemini/config/skills/client-sanitization-guard/scripts/audit_repo.py"

if [ ! -f "$AUDIT" ]; then
  echo "SKIP external audit script not installed at $AUDIT"
  exit 0
fi

python3 "$AUDIT" "$ROOT" --history
