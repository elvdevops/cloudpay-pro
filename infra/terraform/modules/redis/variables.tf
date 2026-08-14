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
# Redis
###############################################################

variable "engine_version" {
  type    = string
  default = "7.1"
}

variable "parameter_group_family" {
  type    = string
  default = "redis7"
}

variable "node_type" {
  type    = string
  default = "cache.t4g.small"
}

variable "num_cache_nodes" {
  type    = number
  default = 2
}

###############################################################
# High Availability
###############################################################

variable "automatic_failover" {
  type    = bool
  default = true
}

variable "multi_az" {
  type    = bool
  default = true
}

###############################################################
# Authentication
###############################################################

variable "auth_token" {
  type      = string
  sensitive = true
  default   = null
}

###############################################################
# Backups
###############################################################

variable "snapshot_retention_days" {
  type    = number
  default = 7
}

variable "snapshot_window" {
  type    = string
  default = "04:00-05:00"
}

###############################################################
# Maintenance
###############################################################

variable "maintenance_window" {
  type    = string
  default = "Sun:05:00-Sun:06:00"
}

###############################################################
# Tags
###############################################################

variable "tags" {
  type    = map(string)
  default = {}
}
