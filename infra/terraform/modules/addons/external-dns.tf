###############################################################
# ExternalDNS
###############################################################

resource "helm_release" "external_dns" {

  count = var.install_external_dns ? 1 : 0

  name = "external-dns"

  repository = "https://kubernetes-sigs.github.io/external-dns"

  chart = "external-dns"

  version = var.external_dns_chart_version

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

      provider = "aws"

      policy = "sync"

      registry = "txt"

      txtOwnerId = var.cluster_name

      txtPrefix = "externaldns-"

      domainFilters = [

        var.domain_name

      ]

      sources = [

        "service",

        "ingress"

      ]

      serviceAccount = {

        create = true

        name = "external-dns"

        annotations = {

          "eks.amazonaws.com/role-arn" = var.external_dns_role_arn

        }

      }

      aws = {

        zoneType = "public"

      }

      interval = "1m"

      triggerLoopOnEvent = true

      logLevel = "info"

      logFormat = "text"

      replicaCount = 2

      resources = {

        requests = {

          cpu = "100m"

          memory = "128Mi"

        }

        limits = {

          cpu = "250m"

          memory = "256Mi"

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

    })

  ]

  #############################################################
  # Dependencies
  #############################################################

  depends_on = [

    aws_eks_addon.vpc_cni,

    aws_eks_addon.coredns,

    aws_eks_addon.kube_proxy,

    helm_release.aws_load_balancer_controller

  ]

}
