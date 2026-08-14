output "terraform_state_bucket" {
  description = "Terraform remote state S3 bucket"

  value = aws_s3_bucket.terraform_state.bucket
}

output "terraform_lock_table" {
  description = "Terraform state lock DynamoDB table"

  value = aws_dynamodb_table.terraform_locks.name
}

output "aws_region" {
  description = "AWS region"

  value = "us-east-1"
}
