###############################################################
# Application Load Balancer
###############################################################

resource "aws_lb" "this" {
  name = substr(
    "${var.project_name}-${var.environment}-alb",
    0,
    32
  )

  load_balancer_type = "application"

  internal = var.internal

  security_groups = [
    var.alb_security_group
  ]

  subnets = var.public_subnets

  enable_deletion_protection = var.enable_deletion_protection

  idle_timeout = var.idle_timeout

  enable_http2 = true

  ip_address_type = "ipv4"

  #############################################################
  # Access Logs
  #############################################################

  dynamic "access_logs" {
    for_each = var.enable_access_logs ? [1] : []

    content {
      bucket  = var.access_logs_bucket
      prefix  = "${var.project_name}/${var.environment}"
      enabled = true
    }
  }

  #############################################################
  # Tags
  #############################################################

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-alb"
    }
  )
}