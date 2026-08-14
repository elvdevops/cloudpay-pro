###############################################################
# Project Configuration
###############################################################

variable "project_name" {
  description = "Name of the project."

  type = string
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)."

  type = string
}

###############################################################
# ALB Configuration
###############################################################

variable "alb_arn" {
  description = "ARN of the Application Load Balancer to associate with the Web ACL."

  type = string
}

###############################################################
# CloudWatch Alarm
###############################################################

variable "enable_cloudwatch_alarm" {
  description = "Enable CloudWatch alarm for blocked WAF requests."

  type = bool

  default = true
}

variable "blocked_requests_threshold" {
  description = "Number of blocked requests before triggering the CloudWatch alarm."

  type = number

  default = 100
}

###############################################################
# Tags
###############################################################

variable "tags" {
  description = "Tags applied to all WAF resources."

  type = map(string)

  default = {}
}

###############################################################
# IP Allow List
###############################################################

variable "allowed_ip_addresses" {

  description = "Trusted IPv4 CIDR blocks."

  type = list(string)

  default = []

}

###############################################################
# IP Block List
###############################################################

variable "blocked_ip_addresses" {

  description = "Blocked IPv4 CIDR blocks."

  type = list(string)

  default = []

}

###############################################################
# Bot Control
###############################################################

variable "bot_control_inspection_level" {

  description = "AWS Bot Control inspection level."

  type = string

  default = "COMMON"

}

###############################################################
# Rate Limiting
###############################################################

variable "rate_limit" {

  description = "Maximum requests from a single IP within a 5-minute period."

  type = number

  default = 2000

}

###############################################################
# Geo Blocking
###############################################################

variable "blocked_countries" {

  description = "ISO country codes to block."

  type = list(string)

  default = []

}

###############################################################
# Logging
###############################################################

variable "enable_logging" {

  description = "Enable AWS WAF logging."

  type = bool

  default = true

}

variable "log_retention_days" {

  description = "CloudWatch log retention period."

  type = number

  default = 30

}

###############################################################
# KMS Encryption
###############################################################

variable "kms_key_arn" {

  description = "Optional KMS Key ARN for CloudWatch log encryption."

  type = string

  default = ""

}

