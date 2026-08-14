###############################################################
# Amazon VPC CNI
###############################################################

resource "aws_eks_addon" "vpc_cni" {

  cluster_name = var.cluster_name

  addon_name = "vpc-cni"

  addon_version = var.vpc_cni_version

  resolve_conflicts_on_create = "OVERWRITE"

  resolve_conflicts_on_update = "OVERWRITE"

  tags = local.common_tags

}

###############################################################
# CoreDNS
###############################################################

resource "aws_eks_addon" "coredns" {

  cluster_name = var.cluster_name

  addon_name = "coredns"

  addon_version = var.coredns_version

  resolve_conflicts_on_create = "OVERWRITE"

  resolve_conflicts_on_update = "OVERWRITE"

  tags = local.common_tags

  depends_on = [
    aws_eks_addon.vpc_cni
  ]

}

###############################################################
# kube-proxy
###############################################################

resource "aws_eks_addon" "kube_proxy" {

  cluster_name = var.cluster_name

  addon_name = "kube-proxy"

  addon_version = var.kube_proxy_version

  resolve_conflicts_on_create = "OVERWRITE"

  resolve_conflicts_on_update = "OVERWRITE"

  tags = local.common_tags

  depends_on = [
    aws_eks_addon.vpc_cni
  ]

}

###############################################################
# Amazon EBS CSI Driver
###############################################################

resource "aws_eks_addon" "ebs_csi" {

  count = var.install_ebs_csi_driver ? 1 : 0

  cluster_name = var.cluster_name

  addon_name = "aws-ebs-csi-driver"

  addon_version = var.ebs_csi_version

  service_account_role_arn = var.ebs_csi_role_arn

  resolve_conflicts_on_create = "OVERWRITE"

  resolve_conflicts_on_update = "OVERWRITE"

  tags = local.common_tags

  depends_on = [

    aws_eks_addon.vpc_cni,

    aws_eks_addon.coredns,

    aws_eks_addon.kube_proxy

  ]

}
