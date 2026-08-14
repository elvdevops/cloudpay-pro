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
# Kafka
###############################################################

variable "kafka_version" {
  type    = string
  default = "3.7.x"
}

variable "broker_nodes" {
  type    = number
  default = 3
}

variable "broker_instance_type" {
  type    = string
  default = "kafka.m5.large"
}

variable "volume_size" {
  type    = number
  default = 100
}

###############################################################
# Encryption
###############################################################

variable "kms_key_arn" {
  type    = string
  default = null
}

###############################################################
# Monitoring
###############################################################

variable "enhanced_monitoring" {
  type    = string
  default = "PER_TOPIC_PER_BROKER"
}

variable "log_retention_days" {
  type    = number
  default = 30
}

###############################################################
# Tags
###############################################################

variable "tags" {
  type    = map(string)
  default = {}
}
