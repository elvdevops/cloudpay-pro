###############################################################
# CloudWatch Log Group
###############################################################

resource "aws_cloudwatch_log_group" "eks" {

  name = "/aws/eks/${var.cluster_name}/cluster"

  retention_in_days = var.log_retention_days

  kms_key_id = aws_kms_key.eks.arn

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-eks-logs"
    }
  )

}

###############################################################
# Amazon EKS Cluster
###############################################################

resource "aws_eks_cluster" "this" {

  name = var.cluster_name

  version = var.cluster_version

  role_arn = var.cluster_role_arn

  #############################################################
  # API Access
  #############################################################

  access_config {

    authentication_mode = "API_AND_CONFIG_MAP"

    bootstrap_cluster_creator_admin_permissions = true

  }

  #############################################################
  # Networking
  #############################################################

  vpc_config {

    subnet_ids = var.private_subnet_ids

    security_group_ids = [
      var.cluster_security_group_id
    ]

    endpoint_private_access = var.cluster_private_access

    endpoint_public_access = var.cluster_public_access

    public_access_cidrs = var.cluster_public_access_cidrs

  }

  #############################################################
  # Logging
  #############################################################

  enabled_cluster_log_types = var.enabled_log_types

  #############################################################
  # Encryption
  #############################################################

  encryption_config {

    provider {

      key_arn = aws_kms_key.eks.arn

    }

    resources = [
      "secrets"
    ]

  }

  #############################################################
  # Kubernetes Networking
  #############################################################

  kubernetes_network_config {

    ip_family = "ipv4"

  }

  #############################################################
  # Upgrade Policy
  #############################################################

  upgrade_policy {

    support_type = "STANDARD"

  }

  #############################################################
  # Dependencies
  #############################################################

  depends_on = [

    aws_cloudwatch_log_group.eks,

    aws_kms_key.eks

  ]

  #############################################################
  # Tags
  #############################################################

  tags = merge(

    local.common_tags,

    {

      Name = var.cluster_name

      "kubernetes.io/cluster/${var.cluster_name}" = "owned"

    }

  )

}
