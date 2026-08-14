###############################################################
# Local Values
###############################################################

locals {
  waf_name = "${var.project_name}-${var.environment}-waf"
}

###############################################################
# AWS WAFv2 Web ACL
###############################################################

resource "aws_wafv2_web_acl" "this" {
  name        = local.waf_name
  description = "AWS WAF for ${var.project_name}"
  scope       = "REGIONAL"

  default_action {
    allow {}
  }

  #############################################################
  # Allow Trusted IPs
  #############################################################

  rule {
    name     = "AllowTrustedIPs"
    priority = 1

    action {
      allow {}
    }

    statement {
      ip_set_reference_statement {
        arn = aws_wafv2_ip_set.allow_list.arn
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AllowTrustedIPs"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # Block Explicit IPs
  #############################################################

  rule {
    name     = "BlockListedIPs"
    priority = 2

    action {
      block {}
    }

    statement {
      ip_set_reference_statement {
        arn = aws_wafv2_ip_set.block_list.arn
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "BlockListedIPs"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # AWS Managed IP Reputation
  #############################################################

  rule {
    name     = "AWSManagedIPReputation"
    priority = 10

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        vendor_name = "AWS"
        name        = "AWSManagedRulesAmazonIpReputationList"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedIPReputation"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # AWS Managed Common Rule Set
  #############################################################

  rule {
    name     = "AWSManagedCommonRuleSet"
    priority = 20

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        vendor_name = "AWS"
        name        = "AWSManagedRulesCommonRuleSet"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedCommonRuleSet"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # AWS Managed Known Bad Inputs
  #############################################################

  rule {
    name     = "AWSManagedKnownBadInputs"
    priority = 30

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        vendor_name = "AWS"
        name        = "AWSManagedRulesKnownBadInputsRuleSet"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedKnownBadInputs"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # AWS Managed SQL Injection
  #############################################################

  rule {
    name     = "AWSManagedSQLiRuleSet"
    priority = 40

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        vendor_name = "AWS"
        name        = "AWSManagedRulesSQLiRuleSet"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedSQLiRuleSet"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # AWS Managed Linux Rule Set
  #############################################################

  rule {
    name     = "AWSManagedLinuxRuleSet"
    priority = 50

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        vendor_name = "AWS"
        name        = "AWSManagedRulesLinuxRuleSet"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedLinuxRuleSet"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # AWS Managed Unix Rule Set
  #############################################################

  rule {
    name     = "AWSManagedUnixRuleSet"
    priority = 60

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        vendor_name = "AWS"
        name        = "AWSManagedRulesUnixRuleSet"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedUnixRuleSet"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # AWS Anonymous IP List
  #############################################################

  rule {
    name     = "AWSManagedAnonymousIPList"
    priority = 70

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        vendor_name = "AWS"
        name        = "AWSManagedRulesAnonymousIpList"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedAnonymousIPList"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # Rate Limiting
  #############################################################

  rule {
    name     = "RateLimitRequests"
    priority = 90

    action {
      block {}
    }

    statement {
      rate_based_statement {
        limit              = var.rate_limit
        aggregate_key_type = "IP"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "RateLimitRequests"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # Geo Restriction
  #############################################################

  rule {
    name     = "GeoRestriction"
    priority = 100

    action {
      block {}
    }

    statement {
      geo_match_statement {
        country_codes = var.blocked_countries
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "GeoRestriction"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # Maintenance Mode
  #############################################################

  rule {
    name     = "MaintenanceMode"
    priority = 110

    action {
      block {}
    }

    statement {
      byte_match_statement {
        positional_constraint = "EXACTLY"
        search_string         = "maintenance"

        field_to_match {
          single_header {
            name = "x-maintenance-mode"
          }
        }

        text_transformation {
          priority = 0
          type     = "LOWERCASE"
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "MaintenanceMode"
      sampled_requests_enabled   = true
    }
  }

  #############################################################
  # Web ACL Visibility
  #############################################################

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = local.waf_name
    sampled_requests_enabled   = true
  }

  #############################################################
  # Tags
  #############################################################

  tags = merge(
    var.tags,
    {
      Name        = local.waf_name
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  )
}

###############################################################
# Associate WAF with ALB
###############################################################

resource "aws_wafv2_web_acl_association" "alb" {
  resource_arn = var.alb_arn
  web_acl_arn  = aws_wafv2_web_acl.this.arn
}

###############################################################
# CloudWatch Metric Alarm
###############################################################

resource "aws_cloudwatch_metric_alarm" "blocked_requests" {
  count = var.enable_cloudwatch_alarm ? 1 : 0

  alarm_name          = "${local.waf_name}-blocked-requests"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "BlockedRequests"
  namespace           = "AWS/WAFV2"
  period              = 300
  statistic           = "Sum"
  threshold           = var.blocked_requests_threshold

  alarm_description = "Alarm when blocked WAF requests exceed threshold."

  dimensions = {
    WebACL = aws_wafv2_web_acl.this.name
    Region = data.aws_region.current.name
    Rule   = "ALL"
  }

  treat_missing_data = "notBreaching"
}

###############################################################
# AWS Region
###############################################################

data "aws_region" "current" {}