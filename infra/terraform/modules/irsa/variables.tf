###############################################################
# Project
###############################################################

variable "project_name" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name."
  type        = string
}

###############################################################
# EKS OIDC Provider
###############################################################

variable "oidc_provider_arn" {
  description = "ARN of the EKS OIDC provider."
  type        = string
}

variable "oidc_provider_url" {
  description = "URL of the EKS OIDC provider."
  type        = string
}

###############################################################
# IRSA Feature Flag
###############################################################

variable "create_irsa_roles" {
  description = "Whether to create the IRSA roles."
  type        = bool
  default     = true
}

###############################################################
# Kubernetes Service Accounts
###############################################################

variable "alb_controller_namespace" {
  description = "Kubernetes namespace for AWS Load Balancer Controller."
  type        = string
  default     = "kube-system"
}

variable "alb_controller_service_account" {
  description = "Kubernetes service account for AWS Load Balancer Controller."
  type        = string
  default     = "aws-load-balancer-controller"
}

variable "external_dns_namespace" {
  description = "Kubernetes namespace for ExternalDNS."
  type        = string
  default     = "kube-system"
}

variable "external_dns_service_account" {
  description = "Kubernetes service account for ExternalDNS."
  type        = string
  default     = "external-dns"
}

variable "cluster_autoscaler_namespace" {
  description = "Kubernetes namespace for Cluster Autoscaler."
  type        = string
  default     = "kube-system"
}

variable "cluster_autoscaler_service_account" {
  description = "Kubernetes service account for Cluster Autoscaler."
  type        = string
  default     = "cluster-autoscaler"
}

variable "ebs_csi_namespace" {
  description = "Kubernetes namespace for EBS CSI Driver."
  type        = string
  default     = "kube-system"
}

variable "ebs_csi_service_account" {
  description = "Kubernetes service account for EBS CSI Driver."
  type        = string
  default     = "ebs-csi-controller-sa"
}

###############################################################
# Tags
###############################################################

variable "tags" {
  description = "Common resource tags."
  type        = map(string)
  default     = {}
}
