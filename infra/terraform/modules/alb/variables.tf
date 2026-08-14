###############################################################
# Project Configuration
###############################################################

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

###############################################################
# Networking
###############################################################

variable "vpc_id" {
  description = "VPC ID where the ALB will be deployed"
  type        = string
}

variable "public_subnets" {
  description = "Public subnet IDs for the ALB"
  type        = list(string)
}

variable "alb_security_group" {
  description = "Security Group attached to the ALB"
  type        = string
}

variable "internal" {
  description = "Deploy an internal ALB"
  type        = bool
  default     = false
}

###############################################################
# SSL / TLS
###############################################################

variable "certificate_arn" {
  description = "ACM Certificate ARN"
  type        = string
}

variable "ssl_policy" {
  description = "TLS Security Policy"

  type = string

  default = "ELBSecurityPolicy-TLS13-1-2-Res-2021-06"
}

###############################################################
# Access Logs
###############################################################

variable "enable_access_logs" {
  description = "Enable ALB access logging"

  type = bool

  default = false
}

variable "access_logs_bucket" {
  description = "S3 bucket for ALB access logs"

  type = string

  default = ""
}

###############################################################
# ALB Settings
###############################################################

variable "idle_timeout" {
  description = "Idle timeout (seconds)"

  type = number

  default = 60
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection"

  type = bool

  default = false
}

###############################################################
# Tags
###############################################################

variable "tags" {
  description = "Common AWS tags"

  type = map(string)

  default = {}
}

