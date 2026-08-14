terraform {
  backend "s3" {
    bucket       = "cloudpay-pro-terraform-state"
    key          = "cloudpay-pro/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}