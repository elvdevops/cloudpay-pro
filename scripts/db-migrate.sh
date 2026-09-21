#!/usr/bin/env bash
# GeneraPay database migration helper
# Applies SQL init files in order
# Usage: bash scripts/db-migrate.sh [DATABASE_URL]

set -euo pipefail

DB_URL=${1:-${DATABASE_URL:-}}

if [ -z "$DB_URL" ]; then
  echo "ERROR: DATABASE_URL not set and no argument provided" >&2
  exit 1
fi

echo "=== GeneraPay DB Migration ==="
echo "Target: $(echo "$DB_URL" | sed 's|:[^@]*@|:***@|')"  # mask password

for file in data/init/*.sql; do
  echo "Applying: $file"
  psql "$DB_URL" -f "$file"
  echo "  ✅ Done"
done

echo "=== Migration complete ==="
