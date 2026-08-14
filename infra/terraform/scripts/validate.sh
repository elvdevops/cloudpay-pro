#!/bin/bash

set -e

ENVIRONMENT=${1:-dev}

echo "========================================="
echo "Validating Terraform (${ENVIRONMENT})"
echo "========================================="

cd ../environments/${ENVIRONMENT}

terraform validate

echo ""
echo "Validation successful."
