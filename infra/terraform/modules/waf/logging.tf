###############################################################
# CloudWatch Log Group
###############################################################

resource "aws_cloudwatch_log_group" "waf" {

  count = var.enable_logging ? 1 : 0

  name = "/aws/wafv2/${var.project_name}-${var.environment}"

  retention_in_days = var.log_retention_days

  kms_key_id = var.kms_key_arn != "" ? var.kms_key_arn : null

  tags = merge(
    var.tags,
    {
      Name        = "${var.project_name}-${var.environment}-waf-logs"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  )
}

###############################################################
# WAF Logging Configuration
###############################################################

resource "aws_wafv2_web_acl_logging_configuration" "this" {

  count = var.enable_logging ? 1 : 0

  resource_arn = aws_wafv2_web_acl.this.arn

  log_destination_configs = [
    aws_cloudwatch_log_group.waf[0].arn
  ]

  #############################################################
  # Redacted Fields
  #############################################################

  redacted_fields {

    single_header {

      name = "authorization"

    }

  }

  redacted_fields {

    single_header {

      name = "cookie"

    }

  }

  #############################################################
  # Logging Filter
  #############################################################

  logging_filter {

    default_behavior = "DROP"

    filter {

      behavior = "KEEP"

      requirement = "MEETS_ANY"

      condition {

        action_condition {

          action = "BLOCK"

        }

      }

    }

  }

}
