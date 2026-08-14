###############################################################
# Networking
###############################################################

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

###############################################################
# Amazon EKS
###############################################################

output "eks_cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "EKS API endpoint"
  value       = module.eks.cluster_endpoint
}

###############################################################
# Elastic Container Registry
###############################################################

output "ecr_repositories" {
  description = "ECR repositories"
  value       = module.ecr.repositories
}

###############################################################
# Application Load Balancer
###############################################################

output "alb_arn" {
  description = "ALB ARN"
  value       = module.alb.alb_arn
}

output "alb_dns_name" {
  description = "ALB DNS name"
  value       = module.alb.alb_dns_name
}

output "alb_zone_id" {
  description = "ALB Hosted Zone ID"
  value       = module.alb.alb_zone_id
}

###############################################################
# ACM
###############################################################

output "certificate_arn" {
  description = "ACM Certificate ARN"
  value       = module.acm.certificate_arn
}

###############################################################
# Route53
###############################################################

output "hosted_zone_id" {
  description = "Hosted Zone ID"
  value       = module.route53.hosted_zone_id
}

output "hosted_zone_name" {
  description = "Hosted Zone Name"
  value       = module.route53.hosted_zone_name
}

###############################################################
# WAF
###############################################################

output "web_acl_arn" {
  description = "AWS WAF Web ACL ARN"
  value       = module.waf.web_acl_arn
}

###############################################################
# Database
###############################################################

output "rds_endpoint" {
  description = "RDS endpoint"
  value       = module.rds.endpoint
}

output "redis_endpoint" {
  description = "Primary Redis endpoint"
  value       = module.redis.primary_endpoint
}

output "redis_reader_endpoint" {
  description = "Redis reader endpoint"
  value       = module.redis.reader_endpoint
}