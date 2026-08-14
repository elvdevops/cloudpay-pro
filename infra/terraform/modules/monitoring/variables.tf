###############################################################
# Namespace
###############################################################

variable "namespace" {

  type = string

  default = "monitoring"

}

###############################################################
# Cluster
###############################################################

variable "cluster_name" {

  type = string

}

###############################################################
# Prometheus
###############################################################

variable "prometheus_chart_version" {

  type = string

  default = "70.4.2"

}

variable "prometheus_retention" {

  type = string

  default = "15d"

}

variable "prometheus_storage" {

  type = string

  default = "50Gi"

}

###############################################################
# Grafana
###############################################################

variable "grafana_admin_password" {

  type = string

  sensitive = true

}

###############################################################
# Components
###############################################################

variable "install_metrics_server" {

  type = bool

  default = true

}

variable "install_prometheus_adapter" {

  type = bool

  default = true

}
