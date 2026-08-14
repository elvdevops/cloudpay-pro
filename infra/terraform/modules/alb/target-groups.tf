###############################################################
# Frontend
###############################################################

resource "aws_lb_target_group" "frontend" {

  name = substr("${var.project_name}-${var.environment}-fe", 0, 32)

  port = 80

  protocol = "HTTP"

  target_type = "ip"

  vpc_id = var.vpc_id

  deregistration_delay = 30

  load_balancing_algorithm_type = "round_robin"

  health_check {

    enabled = true

    path = "/"

    protocol = "HTTP"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 3

    unhealthy_threshold = 2

  }

  tags = merge(
    var.tags,
    {
      Name = "frontend"
    }
  )
}

###############################################################
# Auth Service
###############################################################

resource "aws_lb_target_group" "auth" {

  name = substr("${var.project_name}-${var.environment}-auth", 0, 32)

  port = 80

  protocol = "HTTP"

  target_type = "ip"

  vpc_id = var.vpc_id

  deregistration_delay = 30

  health_check {

    path = "/health"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 3

    unhealthy_threshold = 2

  }

  tags = merge(var.tags, { Name = "auth-service" })
}

###############################################################
# Wallet Service
###############################################################

resource "aws_lb_target_group" "wallet" {

  name = substr("${var.project_name}-${var.environment}-wallet", 0, 32)

  port = 80

  protocol = "HTTP"

  target_type = "ip"

  vpc_id = var.vpc_id

  deregistration_delay = 30

  health_check {

    path = "/health"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 3

    unhealthy_threshold = 2

  }

  tags = merge(var.tags, { Name = "wallet-service" })
}

###############################################################
# Payment Service
###############################################################

resource "aws_lb_target_group" "payment" {

  name = substr("${var.project_name}-${var.environment}-payment", 0, 32)

  port = 80

  protocol = "HTTP"

  target_type = "ip"

  vpc_id = var.vpc_id

  deregistration_delay = 30

  health_check {

    path = "/health"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 3

    unhealthy_threshold = 2

  }

  tags = merge(var.tags, { Name = "payment-service" })
}

###############################################################
# Transaction Service
###############################################################

resource "aws_lb_target_group" "transaction" {

  name = substr("${var.project_name}-${var.environment}-txn", 0, 32)

  port = 80

  protocol = "HTTP"

  target_type = "ip"

  vpc_id = var.vpc_id

  deregistration_delay = 30

  health_check {

    path = "/health"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 3

    unhealthy_threshold = 2

  }

  tags = merge(var.tags, { Name = "transaction-service" })
}

###############################################################
# Notification Service
###############################################################

resource "aws_lb_target_group" "notification" {

  name = substr("${var.project_name}-${var.environment}-notify", 0, 32)

  port = 80

  protocol = "HTTP"

  target_type = "ip"

  vpc_id = var.vpc_id

  deregistration_delay = 30

  health_check {

    path = "/health"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 3

    unhealthy_threshold = 2

  }

  tags = merge(var.tags, { Name = "notification-service" })
}

###############################################################
# Fraud Service
###############################################################

resource "aws_lb_target_group" "fraud" {

  name = substr("${var.project_name}-${var.environment}-fraud", 0, 32)

  port = 80

  protocol = "HTTP"

  target_type = "ip"

  vpc_id = var.vpc_id

  deregistration_delay = 30

  health_check {

    path = "/health"

    matcher = "200"

    interval = 30

    timeout = 5

    healthy_threshold = 3

    unhealthy_threshold = 2

  }

  tags = merge(var.tags, { Name = "fraud-service" })
}
