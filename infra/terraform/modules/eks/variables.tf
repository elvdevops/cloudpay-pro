###############################################################
# Project Configuration
###############################################################

variable "project_name" {

  description = "Project name."

  type = string

}

variable "environment" {

  description = "Deployment environment."

  type = string

}

###############################################################
# Cluster
###############################################################

variable "cluster_name" {

  description = "Amazon EKS Cluster Name."

  type = string

}

variable "cluster_version" {

  description = "Kubernetes Version."

  type = string

  default = "1.31"

}

###############################################################
# Networking
###############################################################

variable "vpc_id" {

  description = "VPC ID."

  type = string

}

variable "private_subnet_ids" {

  description = "Private Subnet IDs."

  type = list(string)

}

variable "cluster_security_group_id" {

  description = "Cluster Security Group."

  type = string

}

variable "node_security_group_id" {

  description = "Worker Node Security Group."

  type = string

}

variable "cluster_public_access" {

  description = "Enable public API endpoint."

  type = bool

  default = true

}

variable "cluster_private_access" {

  description = "Enable private API endpoint."

  type = bool

  default = true

}

variable "cluster_public_access_cidrs" {

  description = "Allowed CIDRs."

  type = list(string)

  default = [
    "0.0.0.0/0"
  ]

}

###############################################################
# IAM
###############################################################

variable "cluster_role_arn" {

  description = "EKS Cluster IAM Role."

  type = string

}

variable "node_role_arn" {

  description = "Worker Node IAM Role."

  type = string

}

###############################################################
# CloudWatch
###############################################################

variable "log_retention_days" {

  description = "CloudWatch Log Retention."

  type = number

  default = 30

}

variable "enabled_log_types" {

  description = "Control plane logs."

  type = list(string)

  default = [

    "api",

    "audit",

    "authenticator",

    "controllerManager",

    "scheduler"

  ]

}

###############################################################
# Worker Nodes
###############################################################

variable "capacity_type" {

  description = "ON_DEMAND or SPOT."

  type = string

  default = "ON_DEMAND"

}

variable "instance_types" {

  description = "Worker Instance Types."

  type = list(string)

  default = [

    "t3.medium"

  ]

}

variable "ami_type" {

  description = "Amazon Linux 2023."

  type = string

  default = "AL2023_x86_64_STANDARD"

}

variable "node_disk_size" {

  description = "Root Volume."

  type = number

  default = 50

}

variable "desired_size" {

  type = number

  default = 2

}

variable "min_size" {

  type = number

  default = 2

}

variable "max_size" {

  type = number

  default = 5

}

###############################################################
# Launch Template
###############################################################

variable "enable_detailed_monitoring" {

  description = "Enable EC2 detailed monitoring."

  type = bool

  default = true

}

variable "metadata_http_tokens" {

  description = "IMDSv2 requirement."

  type = string

  default = "required"

}

###############################################################
# Encryption
###############################################################

variable "kms_key_deletion_window" {

  description = "KMS deletion window."

  type = number

  default = 30

}

variable "enable_key_rotation" {

  description = "Rotate KMS Key."

  type = bool

  default = true

}

###############################################################
# Tags
###############################################################

variable "tags" {

  description = "Additional tags."

  type = map(string)

  default = {}

}

###############################################################
# Node Taints
###############################################################

variable "node_taints" {

  description = "Optional Kubernetes node taints."

  type = list(object({

    key = string

    value = string

    effect = string

  }))

  default = []

}