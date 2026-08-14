###############################################################
# Worker Node Assume Role Policy
###############################################################

data "aws_iam_policy_document" "eks_node_assume_role" {

  statement {

    sid = "WorkerNodeAssumeRole"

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
# Worker Node IAM Role
###############################################################

resource "aws_iam_role" "eks_node" {

  name = "${local.name_prefix}-eks-node-role"

  assume_role_policy = data.aws_iam_policy_document.eks_node_assume_role.json

  tags = merge(
    local.common_tags,
    {
      Name = "${local.name_prefix}-eks-node-role"
    }
  )

}

###############################################################
# Required AWS Managed Policies
###############################################################

resource "aws_iam_role_policy_attachment" "worker_node_policy" {

  role = aws_iam_role.eks_node.name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/AmazonEKSWorkerNodePolicy"

}

resource "aws_iam_role_policy_attachment" "worker_node_ecr" {

  role = aws_iam_role.eks_node.name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/AmazonEC2ContainerRegistryPullOnly"

}

resource "aws_iam_role_policy_attachment" "worker_node_cni" {

  role = aws_iam_role.eks_node.name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/AmazonEKS_CNI_Policy"

}

###############################################################
# Systems Manager
###############################################################

resource "aws_iam_role_policy_attachment" "worker_node_ssm" {

  role = aws_iam_role.eks_node.name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/AmazonSSMManagedInstanceCore"

}

###############################################################
# CloudWatch Agent
###############################################################

resource "aws_iam_role_policy_attachment" "worker_node_cloudwatch" {

  role = aws_iam_role.eks_node.name

  policy_arn = "arn:${data.aws_partition.current.partition}:iam::aws:policy/CloudWatchAgentServerPolicy"

}
