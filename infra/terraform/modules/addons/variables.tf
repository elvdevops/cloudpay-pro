###############################################################
# Project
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
# EKS Cluster
###############################################################

variable "cluster_name" {

  description = "Amazon EKS Cluster Name."

  type = string

}

variable "cluster_endpoint" {

  description = "Kubernetes API endpoint."

  type = string

}

variable "cluster_certificate_authority_data" {

  description = "Cluster CA."

  type = string

  sensitive = true

}

###############################################################
# IRSA Roles
###############################################################

variable "alb_controller_role_arn" {

  description = "AWS Load Balancer Controller IRSA Role."

  type = string

}

variable "external_dns_role_arn" {

  description = "ExternalDNS IRSA Role."

  type = string

}

variable "cluster_autoscaler_role_arn" {

  description = "Cluster Autoscaler IRSA Role."

  type = string

}

variable "ebs_csi_role_arn" {

  description = "Amazon EBS CSI Driver IRSA Role."

  type = string

}

###############################################################
# Route53
###############################################################

variable "route53_zone_id" {

  description = "Hosted Zone ID."

  type = string

}

variable "domain_name" {

  description = "DNS Domain."

  type = string

}

###############################################################
# Helm Chart Versions
###############################################################

variable "metrics_server_chart_version" {

  type = string

  default = "3.12.2"

}

variable "aws_load_balancer_controller_chart_version" {

  type = string

  default = "1.11.0"

}

variable "external_dns_chart_version" {

  type = string

  default = "1.16.1"

}

variable "cluster_autoscaler_chart_version" {

  type = string

  default = "9.46.6"

}

###############################################################
# AWS Managed Addons
###############################################################

variable "vpc_cni_version" {

  type = string

  default = null

}

variable "coredns_version" {

  type = string

  default = null

}

variable "kube_proxy_version" {

  type = string

  default = null

}

variable "ebs_csi_version" {

  type = string

  default = null

}

###############################################################
# Feature Flags
###############################################################

variable "install_metrics_server" {

  type = bool

  default = true

}

variable "install_load_balancer_controller" {

  type = bool

  default = true

}

variable "install_external_dns" {

  type = bool

  default = true

}

variable "install_cluster_autoscaler" {

  type = bool

  default = true

}

variable "install_ebs_csi_driver" {

  type = bool

  default = true

}

###############################################################
# Tags
###############################################################

variable "tags" {

  description = "Common resource tags."

  type = map(string)

  default = {}

}

###############################################################
# AWS Configuration
###############################################################

variable "aws_region" {
  description = "AWS Region"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the EKS cluster is deployed"
  type        = string
}