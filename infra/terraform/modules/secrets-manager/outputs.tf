###############################################################
# Secret Information
###############################################################

output "secret_arn" {

  description = "Secret ARN"

  value = aws_secretsmanager_secret.this.arn

}

output "secret_name" {

  description = "Secret Name"

  value = aws_secretsmanager_secret.this.name

}

output "secret_id" {

  description = "Secret ID"

  value = aws_secretsmanager_secret.this.id

}

output "secret_version_id" {

  description = "Current Secret Version ID"

  value = aws_secretsmanager_secret_version.this.version_id

}
