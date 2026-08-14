#!/bin/bash

set -e

ENVIRONMENT=${1:-dev}

echo "========================================="
echo "Terraform Outputs (${ENVIRONMENT})"
echo "========================================="

cd ../environments/${ENVIRONMENT}

terraform output
