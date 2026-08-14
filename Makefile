##################################################
# CloudPay Pro Makefile
##################################################

TF_DIR=infrastructure/terraform

.PHONY: help

help:
	@echo "CloudPay Pro Commands"
	@echo "====================="
	@echo "make init"
	@echo "make fmt"
	@echo "make validate"
	@echo "make plan"
	@echo "make apply"
	@echo "make destroy"
	@echo "make docker-build"
	@echo "make docker-up"
	@echo "make docker-down"
	@echo "make lint"
	@echo "make clean"

##################################################
# Terraform
##################################################

init:
	cd $(TF_DIR) && terraform init

fmt:
	cd $(TF_DIR) && terraform fmt -recursive

validate:
	cd $(TF_DIR) && terraform validate

plan:
	cd $(TF_DIR) && terraform plan

apply:
	cd $(TF_DIR) && terraform apply

destroy:
	cd $(TF_DIR) && terraform destroy

##################################################
# Docker
##################################################

docker-build:
	docker compose build

docker-up:
	docker compose up -d

docker-down:
	docker compose down

##################################################
# Utilities
##################################################

lint:
	pre-commit run --all-files

clean:
	find . -name ".terraform" -type d -exec rm -rf {} +
	find . -name ".terraform.lock.hcl" -delete
	find . -name "*.tfstate*" -delete
	find . -name "__pycache__" -type d -exec rm -rf {} +

##################################################
# Project Setup
##################################################

setup:
	make init
	make fmt
	make validate
