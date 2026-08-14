###############################################################
# Namespace
###############################################################

output "namespace" {

  description = "Monitoring Namespace"

  value = kubernetes_namespace.monitoring.metadata[0].name

}

###############################################################
# Prometheus
###############################################################

output "prometheus_release" {

  description = "Prometheus Helm Release"

  value = helm_release.kube_prometheus_stack.name

}

###############################################################
# Grafana
###############################################################

output "grafana_release" {

  description = "Grafana Helm Release"

  value = helm_release.kube_prometheus_stack.name

}

###############################################################
# Metrics Server
###############################################################

output "metrics_server_installed" {

  description = "Metrics Server Installed"

  value = var.install_metrics_server

}
