#!/bin/bash

set -e

echo "========================================="
echo "Formatting Terraform"
echo "========================================="

cd ..

terraform fmt -recursive

echo ""
echo "Formatting completed."
