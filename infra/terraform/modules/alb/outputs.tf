###############################################################
# Load Balancer
###############################################################

output "alb_id" {
  description = "ALB ID"

  value = aws_lb.this.id
}

output "alb_name" {
  description = "Application Load Balancer name"
  value       = aws_lb.this.name
}

output "alb_arn" {
  description = "ALB ARN"

  value = aws_lb.this.arn
}

output "alb_dns_name" {
  description = "ALB DNS Name"

  value = aws_lb.this.dns_name
}

output "alb_zone_id" {
  description = "ALB Route53 Zone ID"

  value = aws_lb.this.zone_id
}

###############################################################
# Listeners
###############################################################

output "http_listener_arn" {
  description = "HTTP Listener ARN"

  value = aws_lb_listener.http.arn
}

output "https_listener_arn" {
  description = "HTTPS Listener ARN"

  value = aws_lb_listener.https.arn
}

###############################################################
# Target Groups
###############################################################

output "frontend_target_group_arn" {
  value = aws_lb_target_group.frontend.arn
}

output "auth_target_group_arn" {
  value = aws_lb_target_group.auth.arn
}

output "wallet_target_group_arn" {
  value = aws_lb_target_group.wallet.arn
}

output "payment_target_group_arn" {
  value = aws_lb_target_group.payment.arn
}

output "transaction_target_group_arn" {
  value = aws_lb_target_group.transaction.arn
}

output "notification_target_group_arn" {
  value = aws_lb_target_group.notification.arn
}

output "fraud_target_group_arn" {
  value = aws_lb_target_group.fraud.arn
}

###############################################################
# Convenience Maps
###############################################################

output "target_group_arns" {
  description = "Map of target group ARNs"

  value = {
    frontend     = aws_lb_target_group.frontend.arn
    auth         = aws_lb_target_group.auth.arn
    wallet       = aws_lb_target_group.wallet.arn
    payment      = aws_lb_target_group.payment.arn
    transaction  = aws_lb_target_group.transaction.arn
    notification = aws_lb_target_group.notification.arn
    fraud        = aws_lb_target_group.fraud.arn
  }
}

output "target_group_names" {
  description = "Map of target group names"

  value = {
    frontend     = aws_lb_target_group.frontend.name
    auth         = aws_lb_target_group.auth.name
    wallet       = aws_lb_target_group.wallet.name
    payment      = aws_lb_target_group.payment.name
    transaction  = aws_lb_target_group.transaction.name
    notification = aws_lb_target_group.notification.name
    fraud        = aws_lb_target_group.fraud.name
  }
}
