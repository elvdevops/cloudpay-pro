###############################################################
# Project Configuration
###############################################################

variable "project_name" {
  description = "Name of the project."
  type        = string
  default     = "cloudpay-pro"
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)."
  type        = string
}

variable "aws_region" {
  description = "AWS region to deploy resources."
  type        = string
  default     = "us-east-1"
}

###############################################################
# Networking
###############################################################

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "availability_zones" {
  description = "Availability Zones for the VPC."
  type        = list(string)
}

variable "public_subnets" {
  description = "Public subnet CIDRs."
  type        = list(string)
}

variable "private_subnets" {
  description = "Private subnet CIDRs."
  type        = list(string)
}

variable "database_subnets" {
  description = "Database subnet CIDRs."
  type        = list(string)
}

###############################################################
# Kubernetes (EKS)
###############################################################

variable "cluster_name" {
  description = "Amazon EKS cluster name."
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version."
  type        = string
}

variable "node_disk_size" {
  description = "Worker node root disk size (GB)."
  type        = number
  default     = 50
}

###############################################################
# Domain / DNS
###############################################################

variable "domain_name" {
  description = "Primary domain name."
  type        = string
}

variable "create_hosted_zone" {
  description = "Whether Terraform should create the Route53 hosted zone."
  type        = bool
  default     = false
}

variable "hosted_zone_id" {
  description = "Existing Route53 hosted zone ID"
  type        = string
}

variable "private_zone" {
  description = "Whether the Route53 hosted zone is private."
  type        = bool
  default     = false
}

variable "force_destroy" {
  description = "Allow deletion of hosted zone containing records."
  type        = bool
  default     = false
}

###############################################################
# Route53 Records
###############################################################

variable "create_www_record" {
  description = "Create www record."
  type        = bool
  default     = true
}

variable "create_api_record" {
  description = "Create api record."
  type        = bool
  default     = true
}

variable "create_admin_record" {
  description = "Create admin record."
  type        = bool
  default     = true
}

variable "create_environment_record" {
  description = "Create environment DNS record."
  type        = bool
  default     = false
}

variable "create_wildcard_record" {
  description = "Create wildcard DNS record."
  type        = bool
  default     = false
}

###############################################################
# Application Load Balancer
###############################################################

variable "internal" {
  description = "Whether the ALB is internal."
  type        = bool
  default     = false
}

variable "enable_deletion_protection" {
  description = "Enable ALB deletion protection."
  type        = bool
  default     = false
}

variable "idle_timeout" {
  description = "ALB idle timeout."
  type        = number
  default     = 60
}

variable "enable_access_logs" {
  description = "Enable ALB access logging."
  type        = bool
  default     = false
}

variable "access_logs_bucket" {
  description = "S3 bucket for ALB access logs."
  type        = string
  default     = ""
}

###############################################################
# ACM
###############################################################

variable "ssl_policy" {
  description = "SSL policy for the HTTPS listener."
  type        = string
  default     = "ELBSecurityPolicy-TLS13-1-2-Res-2021-06"
}

variable "subject_alternative_names" {
  description = "Additional domain names for the ACM certificate"
  type        = list(string)
  default     = []
}

###############################################################
# WAF
###############################################################

variable "allowed_ip_addresses" {
  description = "Trusted IPv4 CIDR blocks."
  type        = list(string)
  default     = []
}

variable "blocked_ip_addresses" {
  description = "Blocked IPv4 CIDR blocks."
  type        = list(string)
  default     = []
}

variable "rate_limit" {
  description = "Maximum requests per IP in a 5-minute window."
  type        = number
  default     = 2000
}

variable "blocked_countries" {
  description = "ISO country codes to block."
  type        = list(string)
  default     = []
}

variable "bot_control_inspection_level" {
  description = "AWS Bot Control inspection level."
  type        = string
  default     = "COMMON"
}

variable "enable_logging" {
  description = "Enable WAF logging."
  type        = bool
  default     = true
}

variable "log_retention_days" {
  description = "CloudWatch log retention period."
  type        = number
  default     = 30
}

variable "enable_cloudwatch_alarm" {
  description = "Enable CloudWatch alarm for blocked WAF requests."
  type        = bool
  default     = true
}

variable "blocked_requests_threshold" {
  description = "Blocked request alarm threshold."
  type        = number
  default     = 100
}

###############################################################
# EKS Add-ons
###############################################################

variable "install_metrics_server" {
  description = "Install Kubernetes Metrics Server."
  type        = bool
  default     = true
}

variable "install_external_dns" {
  description = "Install ExternalDNS."
  type        = bool
  default     = true
}

variable "install_alb_controller" {
  description = "Install AWS Load Balancer Controller."
  type        = bool
  default     = true
}

###############################################################
# Global Tags
###############################################################

variable "tags" {
  description = "Common tags applied to all resources."
  type        = map(string)
  default     = {}
}

###############################################################
# RDS
###############################################################

variable "master_username" {
  description = "RDS master username"
  type        = string
  sensitive   = true
}

variable "master_password" {
  description = "RDS master password"
  type        = string
  sensitive   = true
}

###############################################################
# DynamoDB
###############################################################

variable "dynamodb_table_name" {
  description = "DynamoDB table name"
  type        = string
  default     = "cloudpay"
}

variable "dynamodb_hash_key" {
  description = "DynamoDB partition key attribute"
  type        = string
  default     = "id"
}

###############################################################
# Secrets Manager
###############################################################

variable "secret_name" {
  description = "AWS Secrets Manager secret name"
  type        = string
}

variable "secret_values" {
  description = "Secret values stored in AWS Secrets Manager"
  type        = map(string)
  sensitive   = true
}
###############################################################
# Monitoring
###############################################################

variable "grafana_admin_password" {
  description = "Grafana administrator password"
  type        = string
  sensitive   = true
}