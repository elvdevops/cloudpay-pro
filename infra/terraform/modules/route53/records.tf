###############################################################
# Root Domain
###############################################################

resource "aws_route53_record" "root" {

  zone_id = local.hosted_zone_id

  name = var.domain_name

  type = "A"

  alias {

    name = var.alb_dns_name

    zone_id = var.alb_zone_id

    evaluate_target_health = true

  }

}

###############################################################
# WWW
###############################################################

resource "aws_route53_record" "www" {

  count = var.create_www_record ? 1 : 0

  zone_id = local.hosted_zone_id

  name = "www.${var.domain_name}"

  type = "A"

  alias {

    name = var.alb_dns_name

    zone_id = var.alb_zone_id

    evaluate_target_health = true

  }

}

###############################################################
# API
###############################################################

resource "aws_route53_record" "api" {

  count = var.create_api_record ? 1 : 0

  zone_id = local.hosted_zone_id

  name = "api.${var.domain_name}"

  type = "A"

  alias {

    name = var.alb_dns_name

    zone_id = var.alb_zone_id

    evaluate_target_health = true

  }

}

###############################################################
# Admin
###############################################################

resource "aws_route53_record" "admin" {

  count = var.create_admin_record ? 1 : 0

  zone_id = local.hosted_zone_id

  name = "admin.${var.domain_name}"

  type = "A"

  alias {

    name = var.alb_dns_name

    zone_id = var.alb_zone_id

    evaluate_target_health = true

  }

}

###############################################################
# Wildcard
###############################################################

resource "aws_route53_record" "wildcard" {

  count = var.create_wildcard_record ? 1 : 0

  zone_id = local.hosted_zone_id

  name = "*.${var.domain_name}"

  type = "A"

  alias {

    name = var.alb_dns_name

    zone_id = var.alb_zone_id

    evaluate_target_health = true

  }

}

###############################################################
# Environment Record
###############################################################

resource "aws_route53_record" "environment" {

  count = var.create_environment_record ? 1 : 0

  zone_id = local.hosted_zone_id

  name = "${var.environment}.${var.domain_name}"

  type = "A"

  alias {

    name = var.alb_dns_name

    zone_id = var.alb_zone_id

    evaluate_target_health = true

  }

}
