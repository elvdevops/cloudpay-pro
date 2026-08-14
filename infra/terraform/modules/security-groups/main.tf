##############################################
# Application Load Balancer
##############################################

resource "aws_security_group" "alb" {

  name        = "${var.project_name}-${var.environment}-alb-sg"
  description = "Security Group for ALB"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP"

    from_port = 80
    to_port   = 80

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {

    description = "HTTPS"

    from_port = 443
    to_port   = 443

    protocol = "tcp"

    cidr_blocks = ["0.0.0.0/0"]

  }

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-alb-sg"
  })
}

####################################################
# Bastion
####################################################

resource "aws_security_group" "bastion" {

  name        = "${var.project_name}-${var.environment}-bastion-sg"
  description = "Bastion Host"
  vpc_id      = var.vpc_id

  ingress {

    description = "SSH"

    from_port = 22
    to_port   = 22

    protocol = "tcp"

    cidr_blocks = var.admin_cidr_blocks

  }

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-bastion-sg"
  })
}

####################################################
# EKS Control Plane
####################################################

resource "aws_security_group" "eks_cluster" {

  name        = "${var.project_name}-${var.environment}-eks-cluster-sg"
  description = "EKS Cluster"
  vpc_id      = var.vpc_id

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-eks-cluster-sg"
  })
}

####################################################
# EKS Worker Nodes
####################################################

resource "aws_security_group" "eks_nodes" {

  name        = "${var.project_name}-${var.environment}-eks-nodes-sg"
  description = "Worker Nodes"
  vpc_id      = var.vpc_id

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-eks-nodes-sg"
  })
}

####################################################
# ALB -> Worker Nodes
####################################################

resource "aws_security_group_rule" "alb_to_nodes" {

  type = "ingress"

  security_group_id = aws_security_group.eks_nodes.id

  source_security_group_id = aws_security_group.alb.id

  from_port = 30000
  to_port   = 32767

  protocol = "tcp"

}

####################################################
# Cluster -> Worker Nodes
####################################################

resource "aws_security_group_rule" "cluster_to_nodes" {

  type = "ingress"

  security_group_id = aws_security_group.eks_nodes.id

  source_security_group_id = aws_security_group.eks_cluster.id

  from_port = 443
  to_port   = 443

  protocol = "tcp"

}

####################################################
# Worker Nodes Internal
####################################################

resource "aws_security_group_rule" "nodes_internal" {

  type = "ingress"

  security_group_id = aws_security_group.eks_nodes.id

  source_security_group_id = aws_security_group.eks_nodes.id

  from_port = 0
  to_port   = 65535

  protocol = "-1"

}

####################################################
# RDS
####################################################

resource "aws_security_group" "rds" {

  name   = "${var.project_name}-${var.environment}-rds-sg"
  vpc_id = var.vpc_id

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-rds-sg"
  })
}

resource "aws_security_group_rule" "eks_to_rds" {

  type = "ingress"

  security_group_id = aws_security_group.rds.id

  source_security_group_id = aws_security_group.eks_nodes.id

  from_port = 5432
  to_port   = 5432

  protocol = "tcp"

}

resource "aws_security_group_rule" "bastion_to_rds" {

  type = "ingress"

  security_group_id = aws_security_group.rds.id

  source_security_group_id = aws_security_group.bastion.id

  from_port = 5432
  to_port   = 5432

  protocol = "tcp"

}

####################################################
# Redis
####################################################

resource "aws_security_group" "redis" {

  name   = "${var.project_name}-${var.environment}-redis-sg"
  vpc_id = var.vpc_id

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-redis-sg"
  })
}

resource "aws_security_group_rule" "eks_to_redis" {

  type = "ingress"

  security_group_id = aws_security_group.redis.id

  source_security_group_id = aws_security_group.eks_nodes.id

  from_port = 6379
  to_port   = 6379

  protocol = "tcp"

}

####################################################
# MSK (Kafka)
####################################################

resource "aws_security_group" "msk" {

  name   = "${var.project_name}-${var.environment}-msk-sg"
  vpc_id = var.vpc_id

  egress {

    from_port = 0
    to_port   = 0

    protocol = "-1"

    cidr_blocks = ["0.0.0.0/0"]

  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-msk-sg"
  })
}

resource "aws_security_group_rule" "eks_to_msk" {

  type = "ingress"

  security_group_id = aws_security_group.msk.id

  source_security_group_id = aws_security_group.eks_nodes.id

  from_port = 9092
  to_port   = 9094

  protocol = "tcp"

}
