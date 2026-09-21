###############################################################
# Terraform State Backend
#
# NOTE: The S3 bucket and DynamoDB lock table referenced here
# are provisioned by infra/bootstrap/.
# Run `cd infra/bootstrap && terraform apply` FIRST before
# initializing this workspace.
###############################################################

terraform {
  backend "s3" {
    bucket         = "cloudpay-pro-terraform-state"
    key            = "cloudpay-pro/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "cloudpay-pro-terraform-locks"
  }
}