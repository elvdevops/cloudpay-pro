#!/usr/bin/env bash
# GeneraPay smoke test
# Usage: bash scripts/smoke-test.sh [BASE_URL]
# Default: http://localhost:3000

set -euo pipefail

BASE=${1:-http://localhost:3000}
PASS=0
FAIL=0

check() {
  local name="$1" url="$2" expected="$3"
  local status
  status=$(curl -s -o /dev/null -w "%{http_code}" "$url" 2>/dev/null || echo 000)
  if [ "$status" = "$expected" ]; then
    echo "  ✅ $name → HTTP $status"
    ((PASS++))
  else
    echo "  ❌ $name → HTTP $status (expected $expected)"
    ((FAIL++))
  fi
}

echo "=== GeneraPay Smoke Test ==="
echo "Target: $BASE"
echo ""

echo "--- Gateway ---"
check "Gateway health"    "$BASE/health"                     200

echo "--- Auth service (via gateway) ---"
check "Auth health"       "$BASE/api/v1/auth/health"         200

echo "--- Protected routes (expect 401 without token) ---"
check "Users 401"         "$BASE/api/v1/users"               401
check "Payments 401"      "$BASE/api/v1/payments"            401
check "Transactions 401"  "$BASE/api/v1/transactions"        401
check "Ledger 401"        "$BASE/api/v1/ledger"              401
check "Reports 401"       "$BASE/api/v1/reports"             401
check "Fraud 401"         "$BASE/api/v1/fraud"               401
check "Audit 401"         "$BASE/api/v1/audit"               401

echo ""
echo "=== Results: $PASS passed, $FAIL failed ==="

[ "$FAIL" -eq 0 ] || exit 1
