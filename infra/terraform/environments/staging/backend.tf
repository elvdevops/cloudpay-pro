###############################################################
# Terraform Remote State
###############################################################

terraform {

  backend "s3" {

    bucket = "cloudpay-pro-terraform-state"

    key = "staging/terraform.tfstate"

    region = "us-east-1"

    dynamodb_table = "cloudpay-pro-terraform-locks"

    encrypt = true

  }

}
