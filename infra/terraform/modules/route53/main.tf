###############################################################
# Route53 Hosted Zone Lookup
###############################################################

data "aws_route53_zone" "existing" {

  count = var.create_hosted_zone ? 0 : 1

  zone_id = var.hosted_zone_id

}

###############################################################
# Route53 Hosted Zone
###############################################################

resource "aws_route53_zone" "this" {

  count = var.create_hosted_zone ? 1 : 0

  name = var.domain_name

  comment = "Hosted Zone for ${var.project_name}"

  force_destroy = var.force_destroy

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-hosted-zone"
    }
  )

}

###############################################################
# Local Hosted Zone ID
###############################################################

locals {

  hosted_zone_id = (var.create_hosted_zone
    ? aws_route53_zone.this[0].zone_id
    : data.aws_route53_zone.existing[0].zone_id
  )

  hosted_zone_name = (var.create_hosted_zone
    ? aws_route53_zone.this[0].name
    : data.aws_route53_zone.existing[0].name
  )

}
