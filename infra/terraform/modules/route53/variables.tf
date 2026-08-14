###############################################################
# Project Configuration
###############################################################

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string
}

###############################################################
# Hosted Zone
###############################################################

variable "domain_name" {
  description = "Primary domain name"
  type        = string
}

variable "hosted_zone_id" {
  description = "Existing Route 53 hosted zone ID"
  type        = string
  default     = null
}

variable "create_hosted_zone" {
  description = "Whether to create a hosted zone"
  type        = bool
  default     = false
}

variable "private_zone" {
  description = "Whether this is a private hosted zone"
  type        = bool
  default     = false
}

variable "force_destroy" {
  description = "Allow destruction of hosted zone with records"
  type        = bool
  default     = false
}

###############################################################
# ALB Integration
###############################################################

variable "alb_dns_name" {
  description = "Application Load Balancer DNS name"
  type        = string
}

variable "alb_zone_id" {
  description = "Application Load Balancer hosted zone ID"
  type        = string
}

###############################################################
# DNS Record Toggles
###############################################################

variable "create_root_record" {
  description = "Create root domain alias record"
  type        = bool
  default     = true
}

variable "create_www_record" {
  description = "Create www alias record"
  type        = bool
  default     = true
}

variable "create_api_record" {
  description = "Create api alias record"
  type        = bool
  default     = true
}

variable "create_admin_record" {
  description = "Create admin alias record"
  type        = bool
  default     = true
}

variable "create_environment_record" {
  description = "Create environment alias record"
  type        = bool
  default     = false
}

variable "create_wildcard_record" {
  description = "Create wildcard alias record"
  type        = bool
  default     = false
}

###############################################################
# Tags
###############################################################

variable "tags" {
  description = "AWS resource tags"
  type        = map(string)
  default     = {}
}
