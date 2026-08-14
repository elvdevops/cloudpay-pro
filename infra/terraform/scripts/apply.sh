#!/bin/bash

set -e

ENVIRONMENT=${1:-dev}

echo "========================================="
echo "Applying (${ENVIRONMENT})"
echo "========================================="

cd ../environments/${ENVIRONMENT}

terraform apply tfplan
