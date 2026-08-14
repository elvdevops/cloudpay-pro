###############################################################
# AWS Secrets Manager Secret
###############################################################

resource "aws_secretsmanager_secret" "this" {

  name = "${var.project_name}/${var.environment}/${var.secret_name}"

  description = var.description

  kms_key_id = var.kms_key_id

  recovery_window_in_days = var.recovery_window_in_days

  tags = merge(

    var.tags,

    {

      Name = "${var.project_name}-${var.environment}-${var.secret_name}"

    }

  )

}

###############################################################
# Initial Secret Version
###############################################################

resource "aws_secretsmanager_secret_version" "this" {

  secret_id = aws_secretsmanager_secret.this.id

  secret_string = jsonencode(var.secret_values)

}

###############################################################
# Optional Automatic Rotation
###############################################################

resource "aws_secretsmanager_secret_rotation" "this" {

  count = var.enable_rotation ? 1 : 0

  secret_id = aws_secretsmanager_secret.this.id

  rotation_lambda_arn = var.rotation_lambda_arn

  rotation_rules {

    automatically_after_days = var.rotation_days

  }

}
