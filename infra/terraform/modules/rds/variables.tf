###############################################################
# Project
###############################################################

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

###############################################################
# Networking
###############################################################

variable "subnet_ids" {
  type = list(string)
}

variable "security_group" {
  type = string
}

###############################################################
# Database
###############################################################

variable "database_name" {
  type    = string
  default = "generapay"
}

variable "master_username" {
  type = string
}

variable "master_password" {
  type      = string
  sensitive = true
}

variable "engine_version" {
  type    = string
  default = "16.4"
}

variable "parameter_group_family" {
  type    = string
  default = "postgres16"
}

variable "instance_class" {
  type    = string
  default = "db.t3.medium"
}

variable "allocated_storage" {
  type    = number
  default = 50
}

variable "max_allocated_storage" {
  type    = number
  default = 200
}

###############################################################
# High Availability
###############################################################

variable "multi_az" {
  type    = bool
  default = true
}

###############################################################
# Encryption
###############################################################

variable "kms_key_id" {
  type    = string
  default = null
}

###############################################################
# Backup
###############################################################

variable "backup_retention_period" {
  type    = number
  default = 30
}

variable "backup_window" {
  type    = string
  default = "02:00-03:00"
}

variable "maintenance_window" {
  type    = string
  default = "Sun:03:00-Sun:04:00"
}

###############################################################
# Monitoring
###############################################################

variable "performance_insights_enabled" {
  type    = bool
  default = true
}

variable "monitoring_interval" {
  type    = number
  default = 60
}

###############################################################
# Protection
###############################################################

variable "deletion_protection" {
  type    = bool
  default = true
}

###############################################################
# Tags
###############################################################

variable "tags" {
  type    = map(string)
  default = {}
}
