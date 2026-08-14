###############################################################
# Developers IAM Group
###############################################################

resource "aws_iam_group" "developers" {

  count = var.create_developers_group ? 1 : 0

  name = "${local.name_prefix}-developers"

  path = "/"

}

###############################################################
# Developers Group Policy
###############################################################

resource "aws_iam_group_policy_attachment" "developers_readonly" {

  count = var.create_developers_group ? 1 : 0

  group = aws_iam_group.developers[0].name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/ReadOnlyAccess"

}

###############################################################
# CI/CD IAM User
###############################################################

resource "aws_iam_user" "ci_cd" {

  count = var.create_ci_cd_user ? 1 : 0

  name = "${local.name_prefix}-cicd"

  path = "/system/"

  tags = merge(
    local.common_tags,
    {
      Name      = "${local.name_prefix}-cicd"
      Component = "ci-cd"
    }
  )

}

###############################################################
# CI/CD Policy
###############################################################

resource "aws_iam_user_policy_attachment" "ci_cd_poweruser" {

  count = var.create_ci_cd_user ? 1 : 0

  user = aws_iam_user.ci_cd[0].name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/PowerUserAccess"

}

###############################################################
# Optional Console Login
###############################################################

resource "aws_iam_user_login_profile" "ci_cd" {

  count = var.create_ci_cd_user ? 1 : 0

  user = aws_iam_user.ci_cd[0].name

  password_reset_required = true

  lifecycle {

    ignore_changes = [
      password_length,
      password_reset_required
    ]

  }

}

###############################################################
# Optional Access Keys
###############################################################

resource "aws_iam_access_key" "ci_cd" {

  count = var.create_ci_cd_user ? 1 : 0

  user = aws_iam_user.ci_cd[0].name

}

###############################################################
# Store Access Key in Secrets Manager
###############################################################

resource "aws_secretsmanager_secret" "ci_cd_credentials" {

  count = var.create_ci_cd_user ? 1 : 0

  name = "${local.name_prefix}-cicd-credentials"

  description = "CI/CD IAM User credentials"

  recovery_window_in_days = 7

  tags = local.common_tags

}

resource "aws_secretsmanager_secret_version" "ci_cd_credentials" {

  count = var.create_ci_cd_user ? 1 : 0

  secret_id = aws_secretsmanager_secret.ci_cd_credentials[0].id

  secret_string = jsonencode({

    access_key_id = aws_iam_access_key.ci_cd[0].id

    secret_access_key = aws_iam_access_key.ci_cd[0].secret

  })

}