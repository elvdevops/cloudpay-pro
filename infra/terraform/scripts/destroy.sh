#!/bin/bash

set -e

ENVIRONMENT=${1:-dev}

echo "========================================="
echo "Destroying ${ENVIRONMENT}"
echo "========================================="

cd ../environments/${ENVIRONMENT}

terraform destroy \
-var-file=terraform.tfvars
