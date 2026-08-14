###############################################################
# HTTP Listener
###############################################################

resource "aws_lb_listener" "http" {

  load_balancer_arn = aws_lb.this.arn

  port = 80

  protocol = "HTTP"

  default_action {

    type = "redirect"

    redirect {

      protocol = "HTTPS"

      port = "443"

      status_code = "HTTP_301"

    }

  }

}

###############################################################
# HTTPS Listener
###############################################################

resource "aws_lb_listener" "https" {

  load_balancer_arn = aws_lb.this.arn

  port = 443

  protocol = "HTTPS"

  ssl_policy = var.ssl_policy

  certificate_arn = var.certificate_arn

  default_action {

    type = "forward"

    target_group_arn = aws_lb_target_group.frontend.arn

  }

}

###############################################################
# Auth Service
###############################################################

resource "aws_lb_listener_rule" "auth" {

  listener_arn = aws_lb_listener.https.arn

  priority = 100

  action {

    type = "forward"

    target_group_arn = aws_lb_target_group.auth.arn

  }

  condition {

    path_pattern {

      values = [
        "/api/auth/*"
      ]

    }

  }

}

###############################################################
# Wallet Service
###############################################################

resource "aws_lb_listener_rule" "wallet" {

  listener_arn = aws_lb_listener.https.arn

  priority = 110

  action {

    type = "forward"

    target_group_arn = aws_lb_target_group.wallet.arn

  }

  condition {

    path_pattern {

      values = [
        "/api/wallet/*"
      ]

    }

  }

}

###############################################################
# Payment Service
###############################################################

resource "aws_lb_listener_rule" "payment" {

  listener_arn = aws_lb_listener.https.arn

  priority = 120

  action {

    type = "forward"

    target_group_arn = aws_lb_target_group.payment.arn

  }

  condition {

    path_pattern {

      values = [
        "/api/payments/*"
      ]

    }

  }

}

###############################################################
# Transaction Service
###############################################################

resource "aws_lb_listener_rule" "transactions" {

  listener_arn = aws_lb_listener.https.arn

  priority = 130

  action {

    type = "forward"

    target_group_arn = aws_lb_target_group.transaction.arn

  }

  condition {

    path_pattern {

      values = [
        "/api/transactions/*"
      ]

    }

  }

}

###############################################################
# Notification Service
###############################################################

resource "aws_lb_listener_rule" "notification" {

  listener_arn = aws_lb_listener.https.arn

  priority = 140

  action {

    type = "forward"

    target_group_arn = aws_lb_target_group.notification.arn

  }

  condition {

    path_pattern {

      values = [
        "/api/notifications/*"
      ]

    }

  }

}

###############################################################
# Fraud Detection Service
###############################################################

resource "aws_lb_listener_rule" "fraud" {

  listener_arn = aws_lb_listener.https.arn

  priority = 150

  action {

    type = "forward"

    target_group_arn = aws_lb_target_group.fraud.arn

  }

  condition {

    path_pattern {

      values = [
        "/api/fraud/*"
      ]

    }

  }

}
