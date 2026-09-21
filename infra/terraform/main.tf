####################################################
# Networking
####################################################

module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  environment  = var.environment

  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones

  public_subnets   = var.public_subnets
  private_subnets  = var.private_subnets
  database_subnets = var.database_subnets

  tags = local.common_tags
}

####################################################
# Security Groups
####################################################

module "security_groups" {
  source = "./modules/security-groups"

  project_name = var.project_name
  environment  = var.environment

  vpc_id = module.vpc.vpc_id

  tags = local.common_tags
}

####################################################
# IAM
####################################################

module "iam" {
  source = "./modules/iam"

  project_name = var.project_name
  environment  = var.environment
  cluster_name = var.cluster_name

  tags = local.common_tags
}

####################################################
# ECR
####################################################

module "ecr" {

  source = "./modules/ecr"

  repositories = [

    "frontend",

    "admin-portal",

    "gateway",

    "auth-service",

    "user-service",

    "payment-service",

    "transaction-service",

    "ledger-service",

    "notification-service",

    "reporting-service",

    "fraud-detection",

    "audit-service"

  ]

  tags = local.common_tags

}

####################################################
# EKS
####################################################

module "eks" {
  source = "./modules/eks"

  project_name = var.project_name
  environment  = var.environment

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  vpc_id             = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids

  cluster_security_group_id = module.security_groups.eks_cluster_sg
  node_security_group_id    = module.security_groups.eks_nodes_sg

  cluster_role_arn = module.iam.eks_cluster_role_arn
  node_role_arn    = module.iam.eks_node_role_arn

  tags = local.common_tags
}

####################################################
# IRSA
####################################################

module "irsa" {
  source = "./modules/irsa"

  project_name = var.project_name
  environment  = var.environment
  cluster_name = module.eks.cluster_name

  oidc_provider_arn = module.eks.oidc_provider_arn
  oidc_provider_url = module.eks.oidc_provider_url

  create_irsa_roles = true

  tags = local.common_tags
}

####################################################
# ALB
####################################################

module "alb" {
  source = "./modules/alb"

  project_name = var.project_name
  environment  = var.environment

  vpc_id = module.vpc.vpc_id

  public_subnets = module.vpc.public_subnet_ids

  alb_security_group = module.security_groups.alb_sg

  certificate_arn = module.acm.certificate_arn

  tags = local.common_tags

  # other variables...
}

####################################################
# ACM
####################################################

module "acm" {

  source = "./modules/acm"

  project_name = var.project_name
  domain_name  = var.domain_name

  hosted_zone_id            = var.hosted_zone_id
  subject_alternative_names = var.subject_alternative_names

  tags = local.common_tags

}

####################################################
# Route53
####################################################

module "route53" {

  source = "./modules/route53"

  project_name = var.project_name

  domain_name = var.domain_name
  environment = var.environment

  alb_dns_name = module.alb.alb_dns_name
  alb_zone_id  = module.alb.alb_zone_id

  hosted_zone_id     = var.hosted_zone_id
  create_hosted_zone = false

  tags = local.common_tags

}

####################################################
# WAF
####################################################

module "waf" {

  source = "./modules/waf"

  project_name = var.project_name

  environment = var.environment

  alb_arn = module.alb.alb_arn

  tags = local.common_tags

}

####################################################
# RDS
####################################################

module "rds" {

  source = "./modules/rds"

  project_name = var.project_name

  environment = var.environment

  subnet_ids = module.vpc.database_subnet_ids

  security_group = module.security_groups.rds_sg

  master_username = var.master_username

  master_password = var.master_password

  tags = local.common_tags

}

####################################################
# DynamoDB
####################################################

module "dynamodb" {
  source = "./modules/dynamodb"

  project_name = var.project_name
  environment  = var.environment

  table_name = var.dynamodb_table_name
  hash_key   = var.dynamodb_hash_key

  tags = local.common_tags
}

####################################################
# Redis
####################################################

module "redis" {

  source = "./modules/redis"

  project_name = var.project_name

  environment = var.environment

  subnet_ids = module.vpc.private_subnet_ids

  security_group = module.security_groups.redis_sg

  tags = local.common_tags

}

####################################################
# MSK
####################################################

module "msk" {

  source = "./modules/msk"

  project_name = var.project_name

  environment = var.environment

  subnet_ids = module.vpc.private_subnet_ids

  security_group = module.security_groups.msk_sg

  tags = local.common_tags

}

####################################################
# CloudWatch
####################################################

module "cloudwatch" {
  source = "./modules/cloudwatch"

  project_name = var.project_name
  environment  = var.environment

  aws_region   = var.aws_region
  cluster_name = var.cluster_name
  alb_name     = module.alb.alb_name

  tags = local.common_tags
}

####################################################
# Secrets Manager
####################################################

module "secrets_manager" {
  source = "./modules/secrets-manager"

  project_name = var.project_name
  environment  = var.environment

  secret_name   = var.secret_name
  secret_values = var.secret_values

  tags = local.common_tags
}

####################################################
# Backup
####################################################

module "backup" {
  source = "./modules/backup"

  project_name = var.project_name
  environment  = var.environment

  backup_role_arn = module.iam.backup_role_arn

  resource_arns = [
    module.rds.arn
  ]

  tags = local.common_tags
}

####################################################
# Monitoring
####################################################

module "monitoring" {
  source = "./modules/monitoring"

  cluster_name = module.eks.cluster_name

  grafana_admin_password = var.grafana_admin_password

  providers = {
    kubernetes = kubernetes
    helm       = helm
  }
}


####################################################
# Addons
####################################################

module "addons" {

  source = "./modules/addons"

  project_name = var.project_name
  environment  = var.environment

  providers = {
    aws        = aws
    kubernetes = kubernetes
    helm       = helm
  }

  cluster_name                       = module.eks.cluster_name
  cluster_endpoint                   = module.eks.cluster_endpoint
  cluster_certificate_authority_data = module.eks.cluster_certificate_authority_data

  aws_region = var.aws_region
  vpc_id     = module.vpc.vpc_id

  alb_controller_role_arn     = module.irsa.alb_controller_role_arn
  external_dns_role_arn       = module.irsa.external_dns_role_arn
  cluster_autoscaler_role_arn = module.irsa.cluster_autoscaler_role_arn
  ebs_csi_role_arn            = module.irsa.ebs_csi_role_arn

  route53_zone_id = module.route53.hosted_zone_id
  domain_name     = var.domain_name

  tags = local.common_tags
}