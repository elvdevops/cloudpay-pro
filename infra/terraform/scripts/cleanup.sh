#!/bin/bash

set -e

echo "========================================="
echo "Cleaning Terraform Artifacts"
echo "========================================="

find .. -type d -name ".terraform" -exec rm -rf {} +

find .. -type f -name ".terraform.lock.hcl" -delete

find .. -type f -name "*.tfplan" -delete

find .. -type f -name "terraform.tfstate*" -delete

echo ""
echo "Cleanup completed."
