###############################################################
# Project Configuration
###############################################################

variable "project_name" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string
}

###############################################################
# EKS
###############################################################

variable "cluster_name" {
  description = "Amazon EKS cluster name."
  type        = string
}

###############################################################
# IRSA
###############################################################

variable "create_irsa_roles" {
  description = "Create IAM Roles for Service Accounts."
  type        = bool
  default     = true
}

variable "alb_controller_namespace" {
  type    = string
  default = "kube-system"
}

variable "alb_controller_service_account" {
  type    = string
  default = "aws-load-balancer-controller"
}

variable "external_dns_namespace" {
  type    = string
  default = "kube-system"
}

variable "external_dns_service_account" {
  type    = string
  default = "external-dns"
}

variable "cluster_autoscaler_namespace" {
  type    = string
  default = "kube-system"
}

variable "cluster_autoscaler_service_account" {
  type    = string
  default = "cluster-autoscaler"
}

variable "ebs_csi_namespace" {
  type    = string
  default = "kube-system"
}

variable "ebs_csi_service_account" {
  type    = string
  default = "ebs-csi-controller-sa"
}

###############################################################
# Optional Resources
###############################################################

variable "create_bastion_role" {
  type    = bool
  default = true
}

variable "create_cloudwatch_role" {
  type    = bool
  default = true
}

variable "create_ci_cd_user" {
  type    = bool
  default = false
}

variable "create_developers_group" {
  type    = bool
  default = false
}

###############################################################
# Tags
###############################################################

variable "tags" {
  description = "Additional tags."
  type        = map(string)
  default     = {}
}