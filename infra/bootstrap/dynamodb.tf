resource "aws_dynamodb_table" "terraform_locks" {
  name         = "cloudpay-pro-terraform-locks"
  billing_mode = "PAY_PER_REQUEST"

  hash_key = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  point_in_time_recovery {
    enabled = true
  }

  tags = {
    Name        = "cloudpay-pro-terraform-locks"
    Environment = "bootstrap"
  }
}
