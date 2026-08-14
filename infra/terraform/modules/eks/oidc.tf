###############################################################
# TLS Certificate
#
# Retrieves the certificate fingerprint from the
# EKS OIDC issuer.
###############################################################

data "tls_certificate" "eks_oidc" {

  url = aws_eks_cluster.this.identity[0].oidc[0].issuer

}

###############################################################
# IAM OpenID Connect Provider
###############################################################

resource "aws_iam_openid_connect_provider" "this" {

  url = aws_eks_cluster.this.identity[0].oidc[0].issuer

  client_id_list = [
    "sts.amazonaws.com"
  ]

  thumbprint_list = [
    data.tls_certificate.eks_oidc.certificates[0].sha1_fingerprint
  ]

  tags = merge(

    local.common_tags,

    {

      Name = "${local.name_prefix}-oidc"

      Component = "oidc"

    }

  )

  depends_on = [
    aws_eks_cluster.this
  ]

}
