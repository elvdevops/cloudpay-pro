###############################################################
# MSK Configuration
###############################################################

resource "aws_msk_configuration" "this" {

  name = "${var.project_name}-${var.environment}"

  kafka_versions = [var.kafka_version]

  server_properties = <<PROPERTIES
auto.create.topics.enable=true
delete.topic.enable=true
default.replication.factor=3
min.insync.replicas=2
num.partitions=6
PROPERTIES

}

###############################################################
# MSK Cluster
###############################################################

resource "aws_msk_cluster" "this" {

  cluster_name = "${var.project_name}-${var.environment}"

  kafka_version = var.kafka_version

  number_of_broker_nodes = var.broker_nodes

  #############################################################
  # Broker Nodes
  #############################################################

  broker_node_group_info {

    instance_type = var.broker_instance_type

    client_subnets = var.subnet_ids

    security_groups = [
      var.security_group
    ]

    storage_info {

      ebs_storage_info {

        volume_size = var.volume_size

      }

    }

  }

  #############################################################
  # Encryption
  #############################################################

  encryption_info {

    encryption_at_rest_kms_key_arn = var.kms_key_arn

    encryption_in_transit {

      client_broker = "TLS"

      in_cluster = true

    }

  }

  #############################################################
  # Authentication
  #############################################################

  client_authentication {

    sasl {

      iam = true

    }

  }

  #############################################################
  # Monitoring
  #############################################################

  logging_info {

    broker_logs {

      cloudwatch_logs {

        enabled = true

        log_group = aws_cloudwatch_log_group.msk.name

      }

    }

  }

  #############################################################
  # Configuration
  #############################################################

  configuration_info {

    arn = aws_msk_configuration.this.arn

    revision = aws_msk_configuration.this.latest_revision

  }

  enhanced_monitoring = var.enhanced_monitoring

  tags = merge(

    var.tags,

    {

      Name = "${var.project_name}-${var.environment}-msk"

    }

  )

}

###############################################################
# CloudWatch Log Group
###############################################################

resource "aws_cloudwatch_log_group" "msk" {

  name = "/aws/msk/${var.project_name}-${var.environment}"

  retention_in_days = var.log_retention_days

  tags = var.tags

}
