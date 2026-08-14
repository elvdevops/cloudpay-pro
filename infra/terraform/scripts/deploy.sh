#!/bin/bash

set -e

ENVIRONMENT=${1:-dev}

echo "========================================="
echo "CloudPay Pro Deployment"
echo "Environment: ${ENVIRONMENT}"
echo "========================================="

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

"${SCRIPT_DIR}/init.sh" "${ENVIRONMENT}"
"${SCRIPT_DIR}/validate.sh" "${ENVIRONMENT}"
"${SCRIPT_DIR}/format.sh"
"${SCRIPT_DIR}/plan.sh" "${ENVIRONMENT}"
"${SCRIPT_DIR}/apply.sh" "${ENVIRONMENT}"

echo ""
echo "Deployment completed successfully."
