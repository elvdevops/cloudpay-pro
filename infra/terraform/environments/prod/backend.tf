###############################################################
# Terraform Remote Backend
###############################################################

terraform {

  backend "s3" {

    bucket = "cloudpay-pro-terraform-state"

    key = "prod/terraform.tfstate"

    region = "us-east-1"

    dynamodb_table = "cloudpay-pro-terraform-locks"

    encrypt = true

  }

}
