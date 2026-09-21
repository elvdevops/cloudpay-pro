###############################################################
# SNS Topic for CloudWatch Alarms
###############################################################

resource "aws_sns_topic" "alerts" {

  name = "${var.project_name}-${var.environment}-alerts"

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-alerts"
    }
  )

}

###############################################################
# CloudWatch Log Groups
###############################################################

resource "aws_cloudwatch_log_group" "eks" {

  name = "/aws/eks/${var.cluster_name}"

  retention_in_days = var.log_retention_days

  tags = var.tags

}

resource "aws_cloudwatch_log_group" "application" {

  name = "/generapay/application"

  retention_in_days = var.log_retention_days

  tags = var.tags

}

resource "aws_cloudwatch_log_group" "alb" {

  name = "/generapay/alb"

  retention_in_days = var.log_retention_days

  tags = var.tags

}

###############################################################
# Dashboard
###############################################################

resource "aws_cloudwatch_dashboard" "this" {

  dashboard_name = "${var.project_name}-${var.environment}"

  dashboard_body = jsonencode({

    widgets = [

      {

        type = "metric"

        x = 0

        y = 0

        width = 12

        height = 6

        properties = {

          title = "EKS CPU Utilization"

          view = "timeSeries"

          region = var.aws_region

          metrics = [

            [
              "AWS/EKS",
              "cluster_failed_node_count",
              "ClusterName",
              var.cluster_name
            ]

          ]

        }

      },

      {

        type = "metric"

        x = 12

        y = 0

        width = 12

        height = 6

        properties = {

          title = "ALB Requests"

          view = "timeSeries"

          region = var.aws_region

          metrics = [

            [
              "AWS/ApplicationELB",
              "RequestCount",
              "LoadBalancer",
              var.alb_name
            ]

          ]

        }

      }

    ]

  })

}

###############################################################
# CPU Alarm
###############################################################

resource "aws_cloudwatch_metric_alarm" "high_cpu" {

  alarm_name = "${var.project_name}-${var.environment}-cpu-high"

  comparison_operator = "GreaterThanThreshold"

  evaluation_periods = 2

  metric_name = "CPUUtilization"

  namespace = "AWS/EC2"

  period = 300

  statistic = "Average"

  threshold = var.cpu_alarm_threshold

  alarm_description = "CPU utilization is high"

  alarm_actions = [

    aws_sns_topic.alerts.arn

  ]

}
