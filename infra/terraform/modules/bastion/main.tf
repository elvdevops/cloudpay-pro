###############################################################
# Latest Amazon Linux 2023 AMI
###############################################################

data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

}

###############################################################
# Bastion Host
###############################################################

resource "aws_instance" "bastion" {

  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  subnet_id = var.public_subnet_id

  vpc_security_group_ids = [
    var.security_group_id
  ]

  iam_instance_profile = var.instance_profile

  associate_public_ip_address = true

  key_name = var.key_name

  user_data = file("${path.module}/userdata.sh")

  monitoring = true

  ebs_optimized = true

  metadata_options {

    http_endpoint = "enabled"

    http_tokens = "required"

  }

  root_block_device {

    volume_size = var.root_volume_size

    volume_type = "gp3"

    encrypted = true

    delete_on_termination = true

  }

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-bastion"
    }
  )

}

###############################################################
# Optional Elastic IP
###############################################################

resource "aws_eip" "bastion" {

  count = var.allocate_eip ? 1 : 0

  domain = "vpc"

  instance = aws_instance.bastion.id

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-bastion-eip"
    }
  )

}
