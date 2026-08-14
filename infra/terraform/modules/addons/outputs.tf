###############################################################
# AWS Managed Add-ons
###############################################################

output "vpc_cni_addon_name" {

  description = "Amazon VPC CNI Add-on."

  value = aws_eks_addon.vpc_cni.addon_name

}

output "coredns_addon_name" {

  description = "CoreDNS Add-on."

  value = aws_eks_addon.coredns.addon_name

}

output "kube_proxy_addon_name" {

  description = "kube-proxy Add-on."

  value = aws_eks_addon.kube_proxy.addon_name

}

output "ebs_csi_addon_name" {

  description = "Amazon EBS CSI Driver Add-on."

  value = try(

    aws_eks_addon.ebs_csi[0].addon_name,

    null

  )

}

###############################################################
# Metrics Server
###############################################################

output "metrics_server_release" {

  description = "Metrics Server Helm release."

  value = try(

    helm_release.metrics_server[0].name,

    null

  )

}

###############################################################
# AWS Load Balancer Controller
###############################################################

output "aws_load_balancer_controller_release" {

  description = "AWS Load Balancer Controller Helm release."

  value = try(

    helm_release.aws_load_balancer_controller[0].name,

    null

  )

}

###############################################################
# ExternalDNS
###############################################################

output "external_dns_release" {

  description = "ExternalDNS Helm release."

  value = try(

    helm_release.external_dns[0].name,

    null

  )

}

###############################################################
# Cluster Autoscaler
###############################################################

output "cluster_autoscaler_release" {

  description = "Cluster Autoscaler Helm release."

  value = try(

    helm_release.cluster_autoscaler[0].name,

    null

  )

}

###############################################################
# AWS Managed Add-on ARNs
###############################################################

output "addons_arns" {

  description = "ARNs of installed AWS managed add-ons."

  value = {

    vpc_cni = aws_eks_addon.vpc_cni.arn

    coredns = aws_eks_addon.coredns.arn

    kube_proxy = aws_eks_addon.kube_proxy.arn

    ebs_csi = try(
      aws_eks_addon.ebs_csi[0].arn,
      null
    )

  }

}

###############################################################
# Helm Releases
###############################################################

output "helm_releases" {

  description = "Installed Helm releases."

  value = {

    metrics_server = try(

      helm_release.metrics_server[0].name,

      null

    )

    aws_load_balancer_controller = try(

      helm_release.aws_load_balancer_controller[0].name,

      null

    )

    external_dns = try(

      helm_release.external_dns[0].name,

      null

    )

    cluster_autoscaler = try(

      helm_release.cluster_autoscaler[0].name,

      null

    )

  }

}
