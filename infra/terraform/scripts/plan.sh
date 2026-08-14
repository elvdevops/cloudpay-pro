#!/bin/bash

set -e

ENVIRONMENT=${1:-dev}

echo "========================================="
echo "Planning (${ENVIRONMENT})"
echo "========================================="

cd ../environments/${ENVIRONMENT}

terraform plan \
-var-file=terraform.tfvars \
-out=tfplan

echo ""
echo "Execution plan saved to tfplan"
