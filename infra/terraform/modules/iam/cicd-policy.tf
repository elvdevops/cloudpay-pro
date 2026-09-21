###############################################################
# Scoped CI/CD IAM Policy
# Replaces PowerUserAccess with least-privilege permissions
###############################################################

data "aws_caller_identity" "current" {}

resource "aws_iam_policy" "ci_cd_scoped" {

  count = var.create_ci_cd_user ? 1 : 0

  name        = "${local.name_prefix}-cicd-scoped-policy"
  description = "Least-privilege policy for GeneraPay CI/CD pipeline"
  path        = "/system/"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [

      # ECR — push and pull images
      {
        Sid    = "ECRAuth"
        Effect = "Allow"
        Action = ["ecr:GetAuthorizationToken"]
        Resource = ["*"]
      },
      {
        Sid    = "ECROperations"
        Effect = "Allow"
        Action = [
          "ecr:BatchCheckLayerAvailability",
          "ecr:CompleteLayerUpload",
          "ecr:DescribeImages",
          "ecr:DescribeRepositories",
          "ecr:GetDownloadUrlForLayer",
          "ecr:InitiateLayerUpload",
          "ecr:ListImages",
          "ecr:PutImage",
          "ecr:UploadLayerPart",
          "ecr:BatchGetImage",
        ]
        Resource = [
          "arn:aws:ecr:*:${data.aws_caller_identity.current.account_id}:repository/generapay-*"
        ]
      },

      # EKS — describe cluster to generate kubeconfig
      {
        Sid    = "EKSDescribe"
        Effect = "Allow"
        Action = [
          "eks:DescribeCluster",
          "eks:ListClusters",
        ]
        Resource = ["*"]
      },

      # Secrets Manager — read runtime secrets during deploy
      {
        Sid    = "SecretsRead"
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret",
        ]
        Resource = [
          "arn:aws:secretsmanager:*:${data.aws_caller_identity.current.account_id}:secret:generapay-*"
        ]
      },

      # S3 — Terraform state read/write for plan artifacts
      {
        Sid    = "TerraformState"
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket",
          "s3:GetBucketVersioning",
        ]
        Resource = [
          "arn:aws:s3:::cloudpay-pro-terraform-state",
          "arn:aws:s3:::cloudpay-pro-terraform-state/*"
        ]
      },

      # DynamoDB — Terraform state locking
      {
        Sid    = "TerraformLock"
        Effect = "Allow"
        Action = [
          "dynamodb:GetItem",
          "dynamodb:PutItem",
          "dynamodb:DeleteItem",
          "dynamodb:DescribeTable",
        ]
        Resource = [
          "arn:aws:dynamodb:*:${data.aws_caller_identity.current.account_id}:table/cloudpay-pro-terraform-locks"
        ]
      },
    ]
  })

  tags = local.common_tags
}

resource "aws_iam_user_policy_attachment" "ci_cd_scoped" {

  count = var.create_ci_cd_user ? 1 : 0

  user       = aws_iam_user.ci_cd[0].name
  policy_arn = aws_iam_policy.ci_cd_scoped[0].arn
}
