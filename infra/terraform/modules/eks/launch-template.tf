###############################################################
# Launch Template
###############################################################

resource "aws_launch_template" "eks" {

  name_prefix = "${local.name_prefix}-"

  image_id = data.aws_ssm_parameter.eks_ami.value

  update_default_version = true

  ebs_optimized = true

  #############################################################
  # Instance Metadata Service
  #############################################################

  metadata_options {

    http_endpoint = "enabled"

    http_tokens = var.metadata_http_tokens

    http_put_response_hop_limit = 2

    instance_metadata_tags = "enabled"

  }

  #############################################################
  # Monitoring
  #############################################################

  monitoring {

    enabled = var.enable_detailed_monitoring

  }

  #############################################################
  # Primary Network Interface
  #############################################################

  network_interfaces {

    associate_public_ip_address = false

    security_groups = [
      var.node_security_group_id
    ]

    delete_on_termination = true

  }

  #############################################################
  # Root Volume
  #############################################################

  block_device_mappings {

    device_name = "/dev/xvda"

    ebs {

      volume_size = var.node_disk_size

      volume_type = "gp3"

      encrypted = true

      kms_key_id = aws_kms_key.eks.arn

      delete_on_termination = true

      throughput = 125

      iops = 3000

    }

  }

  #############################################################
  # Amazon Linux 2023 Node Initialization
  #############################################################

  user_data = base64encode(yamlencode({

    apiVersion = "node.eks.aws/v1alpha1"

    kind = "NodeConfig"

    spec = {

      cluster = {

        name = var.cluster_name

      }

    }

  }))

  #############################################################
  # EC2 Tags
  #############################################################

  tag_specifications {

    resource_type = "instance"

    tags = merge(

      local.common_tags,

      {

        Name = "${local.name_prefix}-worker"

        "kubernetes.io/cluster/${var.cluster_name}" = "owned"

      }

    )

  }

  #############################################################
  # EBS Tags
  #############################################################

  tag_specifications {

    resource_type = "volume"

    tags = merge(

      local.common_tags,

      {

        Name = "${local.name_prefix}-worker-volume"

      }

    )

  }

  #############################################################
  # Launch Template Tags
  #############################################################

  tags = merge(

    local.common_tags,

    {

      Name = "${local.name_prefix}-launch-template"

    }

  )

  lifecycle {

    create_before_destroy = true

  }

}