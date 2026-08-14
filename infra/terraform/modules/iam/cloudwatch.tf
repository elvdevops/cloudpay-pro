###############################################################
# CloudWatch Agent Assume Role Policy
###############################################################

data "aws_iam_policy_document" "cloudwatch_agent_assume_role" {

  count = var.create_cloudwatch_role ? 1 : 0

  statement {

    sid = "EC2AssumeRole"

    effect = "Allow"

    actions = [
      "sts:AssumeRole"
    ]

    principals {

      type = "Service"

      identifiers = [
        "ec2.amazonaws.com"
      ]

    }

  }

}

###############################################################
# CloudWatch Agent IAM Role
###############################################################

resource "aws_iam_role" "cloudwatch_agent" {

  count = var.create_cloudwatch_role ? 1 : 0

  name = "${local.name_prefix}-cloudwatch-agent-role"

  description = "IAM role for Amazon CloudWatch Agent"

  assume_role_policy = data.aws_iam_policy_document.cloudwatch_agent_assume_role[0].json

  tags = merge(
    local.common_tags,
    {
      Name      = "${local.name_prefix}-cloudwatch-agent-role"
      Component = "cloudwatch-agent"
    }
  )

}

###############################################################
# Instance Profile
###############################################################

resource "aws_iam_instance_profile" "cloudwatch_agent" {

  count = var.create_cloudwatch_role ? 1 : 0

  name = "${local.name_prefix}-cloudwatch-agent-profile"

  role = aws_iam_role.cloudwatch_agent[0].name

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-cloudwatch-agent-profile"
    }
  )

}

###############################################################
# CloudWatch Agent Policy
###############################################################

resource "aws_iam_role_policy_attachment" "cloudwatch_agent_server" {

  count = var.create_cloudwatch_role ? 1 : 0

  role = aws_iam_role.cloudwatch_agent[0].name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/CloudWatchAgentServerPolicy"

}

###############################################################
# Systems Manager
###############################################################

resource "aws_iam_role_policy_attachment" "cloudwatch_agent_ssm" {

  count = var.create_cloudwatch_role ? 1 : 0

  role = aws_iam_role.cloudwatch_agent[0].name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/AmazonSSMManagedInstanceCore"

}

###############################################################
# X-Ray (Optional)
###############################################################

resource "aws_iam_role_policy_attachment" "cloudwatch_agent_xray" {

  count = var.create_cloudwatch_role ? 1 : 0

  role = aws_iam_role.cloudwatch_agent[0].name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/AWSXRayDaemonWriteAccess"

}
