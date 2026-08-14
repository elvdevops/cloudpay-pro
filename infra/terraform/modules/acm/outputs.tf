###############################################################
# Certificate
###############################################################

output "certificate_arn" {

  description = "Validated ACM Certificate ARN"

  value = aws_acm_certificate_validation.this.certificate_arn

}

output "certificate_domain" {

  description = "Primary certificate domain"

  value = aws_acm_certificate.this.domain_name

}

output "certificate_status" {

  description = "ACM Certificate status"

  value = aws_acm_certificate.this.status

}

output "validation_options" {

  description = "DNS validation options"

  value = aws_acm_certificate.this.domain_validation_options

}
