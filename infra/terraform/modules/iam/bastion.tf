###############################################################
# Bastion EC2 Assume Role Policy
###############################################################

data "aws_iam_policy_document" "bastion_assume_role" {

  count = var.create_bastion_role ? 1 : 0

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
# Bastion IAM Role
###############################################################

resource "aws_iam_role" "bastion" {

  count = var.create_bastion_role ? 1 : 0

  name = "${local.name_prefix}-bastion-role"

  description = "IAM role for Bastion EC2 instance"

  assume_role_policy = data.aws_iam_policy_document.bastion_assume_role[0].json

  tags = merge(
    local.common_tags,
    {
      Name      = "${local.name_prefix}-bastion-role"
      Component = "bastion"
    }
  )

}

###############################################################
# EC2 Instance Profile
###############################################################

resource "aws_iam_instance_profile" "bastion" {

  count = var.create_bastion_role ? 1 : 0

  name = "${local.name_prefix}-bastion-profile"

  role = aws_iam_role.bastion[0].name

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-bastion-profile"
    }
  )

}

###############################################################
# Systems Manager
###############################################################

resource "aws_iam_role_policy_attachment" "bastion_ssm" {

  count = var.create_bastion_role ? 1 : 0

  role = aws_iam_role.bastion[0].name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/AmazonSSMManagedInstanceCore"

}

###############################################################
# CloudWatch Agent
###############################################################

resource "aws_iam_role_policy_attachment" "bastion_cloudwatch" {

  count = var.create_bastion_role ? 1 : 0

  role = aws_iam_role.bastion[0].name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/CloudWatchAgentServerPolicy"

}

###############################################################
# Read-Only Access (Optional)
###############################################################

resource "aws_iam_role_policy_attachment" "bastion_read_only" {

  count = var.create_bastion_role ? 1 : 0

  role = aws_iam_role.bastion[0].name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/ReadOnlyAccess"

}
