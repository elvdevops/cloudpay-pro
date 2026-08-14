###############################################################
# Terraform automatically loads every *.tf file in this module.
#
# This file contains only shared data sources and common
# configuration used across the IAM resources.
###############################################################

###############################################################
# AWS Identity
###############################################################

data "aws_caller_identity" "current" {}

data "aws_partition" "current" {}

data "aws_region" "current" {}