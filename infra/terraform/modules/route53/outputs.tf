###############################################################
# Hosted Zone
###############################################################

output "hosted_zone_id" {
  description = "Hosted Zone ID"
  value       = local.hosted_zone_id
}

output "hosted_zone_name" {
  description = "Hosted Zone Name"
  value       = local.hosted_zone_name
}

output "name_servers" {
  description = "Hosted Zone Name Servers"

  value = (var.create_hosted_zone
    ? aws_route53_zone.this[0].name_servers
    : []
  )
}

###############################################################
# Root Domain
###############################################################

output "root_record" {
  description = "Root domain FQDN"
  value = try(
    aws_route53_record.root.fqdn,
    null
  )
}

###############################################################
# WWW
###############################################################

output "www_record" {
  description = "WWW record"
  value = try(
    aws_route53_record.www[0].fqdn,
    null
  )
}

###############################################################
# API
###############################################################

output "api_record" {
  description = "API record"
  value = try(
    aws_route53_record.api[0].fqdn,
    null
  )
}

###############################################################
# Admin
###############################################################

output "admin_record" {
  description = "Admin record"
  value = try(
    aws_route53_record.admin[0].fqdn,
    null
  )
}

###############################################################
# Wildcard
###############################################################

output "wildcard_record" {
  description = "Wildcard record"
  value = try(
    aws_route53_record.wildcard[0].fqdn,
    null
  )
}

###############################################################
# Environment
###############################################################

output "environment_record" {
  description = "Environment record"
  value = try(
    aws_route53_record.environment[0].fqdn,
    null
  )
}

###############################################################
# Convenience Map
###############################################################

output "records" {
  description = "Map of Route53 records"

  value = {
    root        = try(aws_route53_record.root.fqdn, null)
    www         = try(aws_route53_record.www[0].fqdn, null)
    api         = try(aws_route53_record.api[0].fqdn, null)
    admin       = try(aws_route53_record.admin[0].fqdn, null)
    environment = try(aws_route53_record.environment[0].fqdn, null)
    wildcard    = try(aws_route53_record.wildcard[0].fqdn, null)
  }
}
