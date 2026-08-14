###############################################################
# Current AWS Account
###############################################################

data "aws_caller_identity" "current" {}

###############################################################
# AWS Region
###############################################################

data "aws_region" "current" {}

###############################################################
# AWS Partition
###############################################################

data "aws_partition" "current" {}

###############################################################
# Availability Zones
###############################################################

data "aws_availability_zones" "available" {

  state = "available"

}

###############################################################
# Current VPC
###############################################################

data "aws_vpc" "this" {

  id = var.vpc_id

}

###############################################################
# Private Subnets
###############################################################

data "aws_subnet" "private" {
  for_each = {
    for index, subnet_id in var.private_subnet_ids :
    index => subnet_id
  }

  id = each.value
}

###############################################################
# Latest Amazon Linux 2023 EKS AMI
###############################################################

data "aws_ssm_parameter" "eks_ami" {

  name = "/aws/service/eks/optimized-ami/${var.cluster_version}/amazon-linux-2023/x86_64/standard/recommended/image_id"

}

###############################################################
# EKS Cluster Authentication
#
# These data sources become available after the cluster
# has been created. They are primarily consumed by the
# Addons module through outputs.
###############################################################

data "aws_eks_cluster" "this" {

  name = aws_eks_cluster.this.name

  depends_on = [
    aws_eks_cluster.this
  ]

}

data "aws_eks_cluster_auth" "this" {

  name = aws_eks_cluster.this.name

  depends_on = [
    aws_eks_cluster.this
  ]

}

###############################################################
# TLS Certificate
#
# Used to create the IAM OIDC Provider.
###############################################################

data "tls_certificate" "eks" {

  url = data.aws_eks_cluster.this.identity[0].oidc[0].issuer

}
