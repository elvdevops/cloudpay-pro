###############################################################
# AWS Load Balancer Controller
###############################################################

output "alb_controller_role_arn" {
  description = "ARN of the AWS Load Balancer Controller IRSA role."

  value = try(
    aws_iam_role.alb_controller[0].arn,
    null
  )
}

###############################################################
# ExternalDNS
###############################################################

output "external_dns_role_arn" {
  description = "ARN of the ExternalDNS IRSA role."

  value = try(
    aws_iam_role.external_dns[0].arn,
    null
  )
}

###############################################################
# Cluster Autoscaler
###############################################################

output "cluster_autoscaler_role_arn" {
  description = "ARN of the Cluster Autoscaler IRSA role."

  value = try(
    aws_iam_role.cluster_autoscaler[0].arn,
    null
  )
}

###############################################################
# EBS CSI Driver
###############################################################

output "ebs_csi_role_arn" {
  description = "ARN of the EBS CSI Driver IRSA role."

  value = try(
    aws_iam_role.ebs_csi[0].arn,
    null
  )
}
