###############################################################
# Cluster Autoscaler
###############################################################

resource "helm_release" "cluster_autoscaler" {

  count = var.install_cluster_autoscaler ? 1 : 0

  name = "cluster-autoscaler"

  repository = "https://kubernetes.github.io/autoscaler"

  chart = "cluster-autoscaler"

  version = var.cluster_autoscaler_chart_version

  namespace = "kube-system"

  create_namespace = false

  wait = true

  timeout = 900

  atomic = true

  cleanup_on_fail = true

  max_history = 5

  #############################################################
  # Helm Values
  #############################################################

  values = [

    yamlencode({

      cloudProvider = "aws"

      awsRegion = var.aws_region

      autoDiscovery = {

        clusterName = var.cluster_name

      }

      serviceAccount = {

        create = true

        name = "cluster-autoscaler"

        annotations = {

          "eks.amazonaws.com/role-arn" = var.cluster_autoscaler_role_arn

        }

      }

      rbac = {

        create = true

      }

      replicaCount = 2

      priorityClassName = "system-cluster-critical"

      extraArgs = {

        balance-similar-node-groups = "true"

        skip-nodes-with-local-storage = "false"

        skip-nodes-with-system-pods = "false"

        expander = "least-waste"

        scale-down-enabled = "true"

        scale-down-delay-after-add = "10m"

        scale-down-unneeded-time = "10m"

        scan-interval = "10s"

      }

      resources = {

        requests = {

          cpu = "100m"

          memory = "300Mi"

        }

        limits = {

          cpu = "500m"

          memory = "600Mi"

        }

      }

      podDisruptionBudget = {

        enabled = true

        minAvailable = 1

      }

      nodeSelector = {

        "kubernetes.io/os" = "linux"

      }

      tolerations = []

      fullnameOverride = "cluster-autoscaler"

    })

  ]

  #############################################################
  # Dependencies
  #############################################################

  depends_on = [

    aws_eks_addon.vpc_cni,

    aws_eks_addon.coredns,

    aws_eks_addon.kube_proxy,

    helm_release.metrics_server

  ]

}
