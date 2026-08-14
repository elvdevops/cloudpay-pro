###############################################################
# EKS Managed Node Group
###############################################################

resource "aws_eks_node_group" "default" {

  #############################################################
  # General
  #############################################################

  cluster_name = aws_eks_cluster.this.name

  node_group_name = "${local.name_prefix}-default"

  node_role_arn = var.node_role_arn

  subnet_ids = var.private_subnet_ids

  #############################################################
  # Capacity
  #############################################################

  capacity_type = var.capacity_type

  instance_types = var.instance_types

  ami_type = var.ami_type

  #############################################################
  # Launch Template
  #############################################################

  launch_template {

    id = aws_launch_template.eks.id

    version = aws_launch_template.eks.latest_version

  }

  #############################################################
  # Scaling
  #############################################################

  scaling_config {

    desired_size = var.desired_size

    min_size = var.min_size

    max_size = var.max_size

  }

  #############################################################
  # Update Strategy
  #############################################################

  update_config {

    max_unavailable_percentage = 25

  }

  #############################################################
  # Labels
  #############################################################

  labels = {

    workload = "general"

    nodegroup = "default"

    managed_by = "terraform"

  }

  #############################################################
  # Taints
  #############################################################

  dynamic "taint" {

    for_each = var.node_taints

    content {

      key = taint.value.key

      value = taint.value.value

      effect = taint.value.effect

    }

  }

  #############################################################
  # Tags
  #############################################################

  tags = merge(

    local.common_tags,

    {

      Name = "${local.name_prefix}-default-ng"

      "kubernetes.io/cluster/${var.cluster_name}" = "owned"

    }

  )

  #############################################################
  # Lifecycle
  #############################################################

  lifecycle {

    ignore_changes = [

      scaling_config[0].desired_size

    ]

  }

  #############################################################
  # Dependencies
  #############################################################

  depends_on = [

    aws_eks_cluster.this,

    aws_launch_template.eks

  ]

}
