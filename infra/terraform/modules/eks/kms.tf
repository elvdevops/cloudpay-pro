###############################################################
# EKS KMS Key Policy
###############################################################

data "aws_iam_policy_document" "eks_kms" {

  statement {

    sid = "EnableRootPermissions"

    effect = "Allow"

    principals {

      type = "AWS"

      identifiers = [
        "arn:${data.aws_partition.current.partition}:iam::${data.aws_caller_identity.current.account_id}:root"
      ]

    }

    actions = [
      "kms:*"
    ]

    resources = [
      "*"
    ]

  }

}

###############################################################
# Customer Managed KMS Key
###############################################################

resource "aws_kms_key" "eks" {

  description = "Customer managed KMS key for Amazon EKS cluster ${var.cluster_name}"

  deletion_window_in_days = var.kms_key_deletion_window

  enable_key_rotation = var.enable_key_rotation

  policy = data.aws_iam_policy_document.eks_kms.json

  tags = merge(

    local.common_tags,

    {

      Name = "${local.name_prefix}-eks-kms"

      Component = "kms"

    }

  )

}

###############################################################
# KMS Alias
###############################################################

resource "aws_kms_alias" "eks" {

  name = "alias/${local.name_prefix}-eks"

  target_key_id = aws_kms_key.eks.key_id

}

###############################################################
# KMS Grant for EKS
###############################################################

resource "aws_kms_grant" "eks" {

  name = "${local.name_prefix}-eks-grant"

  key_id = aws_kms_key.eks.key_id

  grantee_principal = var.cluster_role_arn

  operations = [

    "Encrypt",

    "Decrypt",

    "GenerateDataKey",

    "GenerateDataKeyWithoutPlaintext",

    "DescribeKey",

    "ReEncryptFrom",

    "ReEncryptTo"

  ]

}