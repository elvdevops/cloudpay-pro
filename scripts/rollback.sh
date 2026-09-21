#!/usr/bin/env bash
# GeneraPay Helm rollback helper
# Usage: bash scripts/rollback.sh <environment> [revision]
# Example: bash scripts/rollback.sh dev
#          bash scripts/rollback.sh prod 5

set -euo pipefail

ENV=${1:-}
REVISION=${2:-0}  # 0 = one revision back

if [ -z "$ENV" ]; then
  echo "Usage: bash scripts/rollback.sh <dev|staging|prod> [revision]" >&2
  exit 1
fi

case "$ENV" in
  dev)     CLUSTER=generapay-dev;     NAMESPACE=generapay-dev ;;
  staging) CLUSTER=generapay-staging; NAMESPACE=generapay-staging ;;
  prod)    CLUSTER=generapay-prod;    NAMESPACE=generapay-prod ;;
  *) echo "Unknown environment: $ENV" >&2; exit 1 ;;
esac

echo "=== GeneraPay Rollback ==="
echo "Environment : $ENV"
echo "Cluster     : $CLUSTER"
echo "Namespace   : $NAMESPACE"
echo "Revision    : $( [ "$REVISION" = "0" ] && echo 'previous' || echo "$REVISION" )"
echo ""

# Update kubeconfig
aws eks update-kubeconfig --name "$CLUSTER" --region us-east-1

# Show current history
echo "Current Helm history:"
helm history generapay --namespace "$NAMESPACE" --max 5

# Confirm for production
if [ "$ENV" = "prod" ]; then
  read -rp "CONFIRM production rollback? [yes/no]: " confirm
  [ "$confirm" = "yes" ] || { echo "Aborted."; exit 0; }
fi

# Execute rollback
helm rollback generapay "$REVISION" --namespace "$NAMESPACE" --wait --timeout 5m

# Verify
echo ""
echo "Post-rollback status:"
helm status generapay --namespace "$NAMESPACE"
bash scripts/smoke-test.sh

echo "=== Rollback complete ==="
