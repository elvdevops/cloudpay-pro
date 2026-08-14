###############################################################
# AWS Load Balancer Controller IRSA
###############################################################

data "aws_iam_policy_document" "alb_controller_assume_role" {

  count = var.create_irsa_roles ? 1 : 0

  statement {

    sid = "IRSAAssumeRole"

    effect = "Allow"

    actions = [
      "sts:AssumeRoleWithWebIdentity"
    ]

    principals {

      type = "Federated"

      identifiers = [
        var.oidc_provider_arn
      ]

    }

    condition {

      test = "StringEquals"

      variable = "${var.oidc_provider_url}:sub"

      values = [
        "system:serviceaccount:${var.alb_controller_namespace}:${var.alb_controller_service_account}"
      ]

    }

    condition {

      test = "StringEquals"

      variable = "${var.oidc_provider_url}:aud"

      values = [
        "sts.amazonaws.com"
      ]

    }

  }

}

resource "aws_iam_role" "alb_controller" {

  count = var.create_irsa_roles ? 1 : 0

  name = "${local.name_prefix}-alb-controller"

  description = "IRSA role for AWS Load Balancer Controller"

  assume_role_policy = data.aws_iam_policy_document.alb_controller_assume_role[0].json

  tags = merge(
    local.common_tags,
    {
      Name      = "${local.name_prefix}-alb-controller"
      Component = "alb-controller"
    }
  )

}

###############################################################
# ExternalDNS IRSA
###############################################################

data "aws_iam_policy_document" "external_dns_assume_role" {

  count = var.create_irsa_roles ? 1 : 0

  statement {

    sid = "IRSAAssumeRole"

    effect = "Allow"

    actions = [
      "sts:AssumeRoleWithWebIdentity"
    ]

    principals {

      type = "Federated"

      identifiers = [
        var.oidc_provider_arn
      ]

    }

    condition {

      test = "StringEquals"

      variable = "${var.oidc_provider_url}:sub"

      values = [
        "system:serviceaccount:${var.external_dns_namespace}:${var.external_dns_service_account}"
      ]

    }

    condition {

      test = "StringEquals"

      variable = "${var.oidc_provider_url}:aud"

      values = [
        "sts.amazonaws.com"
      ]

    }

  }

}

resource "aws_iam_role" "external_dns" {

  count = var.create_irsa_roles ? 1 : 0

  name = "${local.name_prefix}-external-dns"

  description = "IRSA role for ExternalDNS"

  assume_role_policy = data.aws_iam_policy_document.external_dns_assume_role[0].json

  tags = merge(
    local.common_tags,
    {
      Name      = "${local.name_prefix}-external-dns"
      Component = "external-dns"
    }
  )

}

###############################################################
# Cluster Autoscaler IRSA
###############################################################

data "aws_iam_policy_document" "cluster_autoscaler_assume_role" {

  count = var.create_irsa_roles ? 1 : 0

  statement {

    sid = "IRSAAssumeRole"

    effect = "Allow"

    actions = [
      "sts:AssumeRoleWithWebIdentity"
    ]

    principals {

      type = "Federated"

      identifiers = [
        var.oidc_provider_arn
      ]

    }

    ###########################################################
    # Service Account
    ###########################################################

    condition {

      test = "StringEquals"

      variable = "${var.oidc_provider_url}:sub"

      values = [
        "system:serviceaccount:${var.cluster_autoscaler_namespace}:${var.cluster_autoscaler_service_account}"
      ]

    }

    ###########################################################
    # Audience
    ###########################################################

    condition {

      test = "StringEquals"

      variable = "${var.oidc_provider_url}:aud"

      values = [
        "sts.amazonaws.com"
      ]

    }

  }

}

###############################################################
# Cluster Autoscaler Role
###############################################################

resource "aws_iam_role" "cluster_autoscaler" {

  count = var.create_irsa_roles ? 1 : 0

  name = "${local.name_prefix}-cluster-autoscaler"

  description = "IRSA role for Kubernetes Cluster Autoscaler"

  assume_role_policy = data.aws_iam_policy_document.cluster_autoscaler_assume_role[0].json

  tags = merge(
    local.common_tags,
    {
      Name      = "${local.name_prefix}-cluster-autoscaler"
      Component = "cluster-autoscaler"
    }
  )

}

###############################################################
# Amazon EBS CSI Driver IRSA
###############################################################

data "aws_iam_policy_document" "ebs_csi_assume_role" {

  count = var.create_irsa_roles ? 1 : 0

  statement {

    sid = "IRSAAssumeRole"

    effect = "Allow"

    actions = [
      "sts:AssumeRoleWithWebIdentity"
    ]

    principals {

      type = "Federated"

      identifiers = [
        var.oidc_provider_arn
      ]

    }

    ###########################################################
    # Service Account
    ###########################################################

    condition {

      test = "StringEquals"

      variable = "${var.oidc_provider_url}:sub"

      values = [
        "system:serviceaccount:${var.ebs_csi_namespace}:${var.ebs_csi_service_account}"
      ]

    }

    ###########################################################
    # Audience
    ###########################################################

    condition {

      test = "StringEquals"

      variable = "${var.oidc_provider_url}:aud"

      values = [
        "sts.amazonaws.com"
      ]

    }

  }

}

###############################################################
# Amazon EBS CSI Driver Role
###############################################################

resource "aws_iam_role" "ebs_csi" {

  count = var.create_irsa_roles ? 1 : 0

  name = "${local.name_prefix}-ebs-csi"

  description = "IRSA role for Amazon EBS CSI Driver"

  assume_role_policy = data.aws_iam_policy_document.ebs_csi_assume_role[0].json

  tags = merge(
    local.common_tags,
    {
      Name      = "${local.name_prefix}-ebs-csi"
      Component = "ebs-csi"
    }
  )

}