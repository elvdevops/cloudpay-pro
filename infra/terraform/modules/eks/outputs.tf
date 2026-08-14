###############################################################
# Cluster
###############################################################

output "cluster_id" {

  description = "Amazon EKS Cluster ID."

  value = aws_eks_cluster.this.id

}

output "cluster_name" {

  description = "Amazon EKS Cluster Name."

  value = aws_eks_cluster.this.name

}

output "cluster_arn" {

  description = "Amazon EKS Cluster ARN."

  value = aws_eks_cluster.this.arn

}

output "cluster_version" {

  description = "Kubernetes Version."

  value = aws_eks_cluster.this.version

}

###############################################################
# Kubernetes API
###############################################################

output "cluster_endpoint" {

  description = "Kubernetes API Server Endpoint."

  value = aws_eks_cluster.this.endpoint

}

output "cluster_certificate_authority_data" {

  description = "Cluster Certificate Authority."

  value = aws_eks_cluster.this.certificate_authority[0].data

  sensitive = true

}

###############################################################
# Authentication
###############################################################

output "cluster_auth_token" {

  description = "Temporary authentication token."

  value = data.aws_eks_cluster_auth.this.token

  sensitive = true

}

###############################################################
# Networking
###############################################################

output "cluster_security_group_id" {

  description = "Cluster Security Group."

  value = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id

}

output "cluster_primary_security_group_id" {

  description = "Primary Cluster Security Group."

  value = aws_eks_cluster.this.vpc_config[0].cluster_security_group_id

}

###############################################################
# OIDC
###############################################################

output "oidc_provider_arn" {

  description = "EKS OIDC Provider ARN."

  value = aws_iam_openid_connect_provider.this.arn

}

output "oidc_provider_url" {

  description = "OIDC Provider URL (without https://)."

  value = replace(
    aws_iam_openid_connect_provider.this.url,
    "https://",
    ""
  )

}

output "oidc_issuer_url" {

  description = "OIDC Issuer URL."

  value = aws_iam_openid_connect_provider.this.url

}

###############################################################
# KMS
###############################################################

output "kms_key_id" {

  description = "KMS Key ID."

  value = aws_kms_key.eks.key_id

}

output "kms_key_arn" {

  description = "KMS Key ARN."

  value = aws_kms_key.eks.arn

}

output "kms_alias" {

  description = "KMS Alias."

  value = aws_kms_alias.eks.name

}

###############################################################
# Launch Template
###############################################################

output "launch_template_id" {

  description = "Launch Template ID."

  value = aws_launch_template.eks.id

}

output "launch_template_latest_version" {

  description = "Latest Launch Template Version."

  value = aws_launch_template.eks.latest_version

}

###############################################################
# Node Group
###############################################################

output "node_group_name" {

  description = "Managed Node Group."

  value = aws_eks_node_group.default.node_group_name

}

output "node_group_arn" {

  description = "Managed Node Group ARN."

  value = aws_eks_node_group.default.arn

}

output "node_group_status" {

  description = "Managed Node Group Status."

  value = aws_eks_node_group.default.status

}

###############################################################
# OpenID Connect
###############################################################

output "openid_connect_provider_arn" {

  description = "OIDC Provider ARN."

  value = aws_iam_openid_connect_provider.this.arn

}

###############################################################
# Useful for Helm Provider
###############################################################

output "helm" {

  description = "Helm provider configuration."

  value = {

    host = aws_eks_cluster.this.endpoint

    cluster_ca_certificate = aws_eks_cluster.this.certificate_authority[0].data

    token = data.aws_eks_cluster_auth.this.token

  }

  sensitive = true

}

###############################################################
# Useful for Kubernetes Provider
###############################################################

output "kubernetes" {

  description = "Kubernetes provider configuration."

  value = {

    host = aws_eks_cluster.this.endpoint

    cluster_ca_certificate = aws_eks_cluster.this.certificate_authority[0].data

    token = data.aws_eks_cluster_auth.this.token

  }

  sensitive = true

}