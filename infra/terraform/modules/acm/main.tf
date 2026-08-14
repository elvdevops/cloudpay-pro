###############################################################
# Route53 Hosted Zone
###############################################################

#data "aws_route53_zone" "this" {

# name = var.domain_name

#private_zone = false

#}

###############################################################
# ACM Certificate
###############################################################

resource "aws_acm_certificate" "this" {

  domain_name = var.domain_name

  subject_alternative_names = var.subject_alternative_names

  validation_method = "DNS"

  key_algorithm = "RSA_2048"

  lifecycle {

    create_before_destroy = true

  }

  options {

    certificate_transparency_logging_preference = "ENABLED"

  }

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-certificate"
    }
  )
}

###############################################################
# DNS Validation Records
###############################################################

resource "aws_route53_record" "validation" {

  for_each = {

    for dvo in aws_acm_certificate.this.domain_validation_options :

    dvo.domain_name => {

      name = dvo.resource_record_name

      record = dvo.resource_record_value

      type = dvo.resource_record_type

    }

  }

  zone_id = var.hosted_zone_id

  allow_overwrite = true

  name = each.value.name

  type = each.value.type

  ttl = 60

  records = [
    each.value.record
  ]
}

###############################################################
# Certificate Validation
###############################################################

resource "aws_acm_certificate_validation" "this" {

  certificate_arn = aws_acm_certificate.this.arn

  validation_record_fqdns = [

    for record in aws_route53_record.validation :

    record.fqdn

  ]

}
