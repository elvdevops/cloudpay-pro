###############################################################
# Cluster Role
###############################################################

output "eks_cluster_role_arn" {
  description = "EKS Cluster Role ARN."
  value       = aws_iam_role.eks_cluster.arn
}

output "eks_cluster_role_name" {
  value = aws_iam_role.eks_cluster.name
}

###############################################################
# Node Role
###############################################################

output "eks_node_role_arn" {
  description = "Worker Node Role ARN."
  value       = aws_iam_role.eks_node.arn
}

output "eks_node_role_name" {
  value = aws_iam_role.eks_node.name
}

###############################################################
# Bastion
###############################################################

output "bastion_role_arn" {
  value = try(aws_iam_role.bastion[0].arn, null)
}

output "bastion_instance_profile" {
  value = try(aws_iam_instance_profile.bastion[0].name, null)
}

###############################################################
# CloudWatch
###############################################################

output "cloudwatch_agent_role_arn" {
  value = try(aws_iam_role.cloudwatch_agent[0].arn, null)
}

###############################################################
# CI/CD
###############################################################

output "ci_cd_user_name" {
  value = try(aws_iam_user.ci_cd[0].name, null)
}

output "ci_cd_user_arn" {
  value = try(aws_iam_user.ci_cd[0].arn, null)
}

###############################################################
# Developers
###############################################################

output "developers_group_name" {
  value = try(aws_iam_group.developers[0].name, null)
}

###############################################################
# AWS Backup
###############################################################

output "backup_role_arn" {
  description = "AWS Backup IAM Role ARN"
  value       = aws_iam_role.backup.arn
}