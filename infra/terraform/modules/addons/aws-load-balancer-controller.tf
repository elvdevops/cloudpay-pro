###############################################################
# AWS Load Balancer Controller
###############################################################

resource "helm_release" "aws_load_balancer_controller" {

  count = var.install_load_balancer_controller ? 1 : 0

  name = "aws-load-balancer-controller"

  repository = "https://aws.github.io/eks-charts"

  chart = "aws-load-balancer-controller"

  version = var.aws_load_balancer_controller_chart_version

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

      clusterName = var.cluster_name

      region = var.aws_region

      vpcId = var.vpc_id

      replicaCount = 2

      enableShield = false

      enableWaf = false

      enableWafv2 = true

      serviceAccount = {

        create = true

        name = "aws-load-balancer-controller"

        annotations = {

          "eks.amazonaws.com/role-arn" = var.alb_controller_role_arn

        }

      }

      resources = {

        requests = {

          cpu = "200m"

          memory = "256Mi"

        }

        limits = {

          cpu = "500m"

          memory = "512Mi"

        }

      }

      podDisruptionBudget = {

        maxUnavailable = 1

      }

      nodeSelector = {

        "kubernetes.io/os" = "linux"

      }

      tolerations = []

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
