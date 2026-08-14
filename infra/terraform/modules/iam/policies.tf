###############################################################
# AWS Load Balancer Controller Policy
###############################################################

data "aws_iam_policy_document" "alb_controller" {

  statement {

    sid = "ElasticLoadBalancing"

    effect = "Allow"

    actions = [
      "elasticloadbalancing:*"
    ]

    resources = ["*"]

  }

  statement {

    sid = "EC2Networking"

    effect = "Allow"

    actions = [
      "ec2:Describe*",
      "ec2:CreateSecurityGroup",
      "ec2:DeleteSecurityGroup",
      "ec2:AuthorizeSecurityGroupIngress",
      "ec2:RevokeSecurityGroupIngress",
      "ec2:CreateTags",
      "ec2:DeleteTags"
    ]

    resources = ["*"]

  }

  statement {

    sid = "IAM"

    effect = "Allow"

    actions = [
      "iam:CreateServiceLinkedRole"
    ]

    resources = ["*"]

  }

  statement {

    sid = "WAFShield"

    effect = "Allow"

    actions = [
      "wafv2:*",
      "shield:*",
      "acm:DescribeCertificate",
      "acm:ListCertificates"
    ]

    resources = ["*"]

  }

}

resource "aws_iam_policy" "alb_controller" {

  name = "${local.name_prefix}-alb-controller"

  description = "AWS Load Balancer Controller"

  policy = data.aws_iam_policy_document.alb_controller.json

  tags = local.common_tags

}

###############################################################
# ExternalDNS Policy
###############################################################

data "aws_iam_policy_document" "external_dns" {

  statement {

    effect = "Allow"

    actions = [
      "route53:ChangeResourceRecordSets"
    ]

    resources = [
      "arn:${data.aws_partition.current.partition}:route53:::hostedzone/*"
    ]

  }

  statement {

    effect = "Allow"

    actions = [
      "route53:ListHostedZones",
      "route53:ListHostedZonesByName",
      "route53:ListResourceRecordSets",
      "route53:GetHostedZone"
    ]

    resources = ["*"]

  }

}

resource "aws_iam_policy" "external_dns" {

  name = "${local.name_prefix}-external-dns"

  description = "ExternalDNS"

  policy = data.aws_iam_policy_document.external_dns.json

  tags = local.common_tags

}

###############################################################
# Cluster Autoscaler Policy
###############################################################

data "aws_iam_policy_document" "cluster_autoscaler" {

  statement {

    effect = "Allow"

    actions = [
      "autoscaling:SetDesiredCapacity",
      "autoscaling:TerminateInstanceInAutoScalingGroup"
    ]

    resources = ["*"]

  }

  statement {

    effect = "Allow"

    actions = [
      "autoscaling:Describe*",
      "ec2:DescribeLaunchTemplateVersions",
      "ec2:DescribeInstanceTypes"
    ]

    resources = ["*"]

  }

}

resource "aws_iam_policy" "cluster_autoscaler" {

  name = "${local.name_prefix}-cluster-autoscaler"

  description = "Cluster Autoscaler"

  policy = data.aws_iam_policy_document.cluster_autoscaler.json

  tags = local.common_tags

}

###############################################################
# Amazon EBS CSI Driver Policy
###############################################################

data "aws_iam_policy_document" "ebs_csi" {

  statement {

    effect = "Allow"

    actions = [
      "ec2:CreateVolume",
      "ec2:DeleteVolume",
      "ec2:AttachVolume",
      "ec2:DetachVolume",
      "ec2:ModifyVolume",
      "ec2:DescribeVolumes",
      "ec2:DescribeSnapshots",
      "ec2:DescribeInstances",
      "ec2:DescribeAvailabilityZones",
      "ec2:CreateSnapshot",
      "ec2:DeleteSnapshot",
      "ec2:CreateTags",
      "ec2:DeleteTags"
    ]

    resources = ["*"]

  }

}

resource "aws_iam_policy" "ebs_csi" {

  name = "${local.name_prefix}-ebs-csi"

  description = "Amazon EBS CSI Driver"

  policy = data.aws_iam_policy_document.ebs_csi.json

  tags = local.common_tags

}