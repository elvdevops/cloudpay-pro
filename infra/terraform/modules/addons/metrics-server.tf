###############################################################
# Metrics Server Namespace
###############################################################

resource "kubernetes_namespace" "metrics_server" {

  count = var.install_metrics_server ? 1 : 0

  metadata {

    name = "kube-system"

    labels = {

      app = "metrics-server"

    }

  }

  lifecycle {

    ignore_changes = [
      metadata
    ]

  }

}

###############################################################
# Metrics Server
###############################################################

resource "helm_release" "metrics_server" {

  count = var.install_metrics_server ? 1 : 0

  name = "metrics-server"

  repository = "https://kubernetes-sigs.github.io/metrics-server"

  chart = "metrics-server"

  version = var.metrics_server_chart_version

  namespace = "kube-system"

  create_namespace = false

  wait = true

  timeout = 600

  atomic = true

  cleanup_on_fail = true

  #############################################################
  # Helm Values
  #############################################################

  values = [

    yamlencode({

      replicas = 2

      apiService = {

        create = true

      }

      args = [

        "--cert-dir=/tmp",

        "--secure-port=10250",

        "--kubelet-preferred-address-types=InternalIP,Hostname",

        "--kubelet-use-node-status-port",

        "--metric-resolution=15s"

      ]

      resources = {

        requests = {

          cpu = "100m"

          memory = "200Mi"

        }

        limits = {

          cpu = "250m"

          memory = "300Mi"

        }

      }

      podDisruptionBudget = {

        enabled = true

        minAvailable = 1

      }

    })

  ]

  #############################################################
  # Dependencies
  #############################################################

  depends_on = [

    aws_eks_addon.vpc_cni,

    aws_eks_addon.coredns,

    aws_eks_addon.kube_proxy

  ]

}
