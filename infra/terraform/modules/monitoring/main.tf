###############################################################
# Kubernetes Namespace
###############################################################

resource "kubernetes_namespace" "monitoring" {

  metadata {

    name = var.namespace

    labels = {

      app = "monitoring"

    }

  }

}

###############################################################
# kube-prometheus-stack
###############################################################

resource "helm_release" "kube_prometheus_stack" {

  name = "kube-prometheus-stack"

  repository = "https://prometheus-community.github.io/helm-charts"

  chart = "kube-prometheus-stack"

  namespace = kubernetes_namespace.monitoring.metadata[0].name

  create_namespace = false

  version = var.prometheus_chart_version

  values = [

    yamlencode({

      grafana = {

        enabled = true

        adminPassword = var.grafana_admin_password

        persistence = {

          enabled = true

          size = "10Gi"

        }

      }

      prometheus = {

        prometheusSpec = {

          retention = var.prometheus_retention

          storageSpec = {

            volumeClaimTemplate = {

              spec = {

                accessModes = [

                  "ReadWriteOnce"

                ]

                resources = {

                  requests = {

                    storage = var.prometheus_storage

                  }

                }

              }

            }

          }

        }

      }

      alertmanager = {

        enabled = true

      }

      kubeStateMetrics = {

        enabled = true

      }

      nodeExporter = {

        enabled = true

      }

    })

  ]

}

###############################################################
# Metrics Server
###############################################################

resource "helm_release" "metrics_server" {

  count = var.install_metrics_server ? 1 : 0

  name = "metrics-server"

  repository = "https://kubernetes-sigs.github.io/metrics-server"

  chart = "metrics-server"

  namespace = "kube-system"

}

###############################################################
# Prometheus Adapter
###############################################################

resource "helm_release" "prometheus_adapter" {

  count = var.install_prometheus_adapter ? 1 : 0

  name = "prometheus-adapter"

  repository = "https://prometheus-community.github.io/helm-charts"

  chart = "prometheus-adapter"

  namespace = kubernetes_namespace.monitoring.metadata[0].name

}
