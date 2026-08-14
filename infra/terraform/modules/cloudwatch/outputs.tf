###############################################################
# SNS
###############################################################

output "alerts_topic_arn" {

  description = "SNS Topic for CloudWatch Alerts"

  value = aws_sns_topic.alerts.arn

}

###############################################################
# Dashboard
###############################################################

output "dashboard_name" {

  description = "CloudWatch Dashboard Name"

  value = aws_cloudwatch_dashboard.this.dashboard_name

}

###############################################################
# Log Groups
###############################################################

output "eks_log_group" {

  description = "EKS Log Group"

  value = aws_cloudwatch_log_group.eks.name

}

output "application_log_group" {

  description = "Application Log Group"

  value = aws_cloudwatch_log_group.application.name

}

output "alb_log_group" {

  description = "ALB Log Group"

  value = aws_cloudwatch_log_group.alb.name

}
