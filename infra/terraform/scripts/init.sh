#!/bin/bash

set -e

ENVIRONMENT=${1:-dev}

echo "========================================="
echo "Initializing Terraform (${ENVIRONMENT})"
echo "========================================="

cd ../environments/${ENVIRONMENT}

terraform init

echo ""
echo "Initialization completed."
