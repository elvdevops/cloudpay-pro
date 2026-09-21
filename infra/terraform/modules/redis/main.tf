###############################################################
# ElastiCache Subnet Group
###############################################################

resource "aws_elasticache_subnet_group" "this" {

  name = "${var.project_name}-${var.environment}-redis"

  subnet_ids = var.subnet_ids

  description = "Redis subnet group"

}

###############################################################
# Redis Parameter Group
###############################################################

resource "aws_elasticache_parameter_group" "this" {

  name = "${var.project_name}-${var.environment}-redis"

  family = var.parameter_group_family

}

###############################################################
# Redis Replication Group
###############################################################

resource "aws_elasticache_replication_group" "this" {

  replication_group_id = "${var.project_name}-${var.environment}"

  description = "GeneraPay Redis"

  engine = "redis"

  engine_version = var.engine_version

  node_type = var.node_type

  port = 6379

  subnet_group_name = aws_elasticache_subnet_group.this.name

  security_group_ids = [
    var.security_group
  ]

  parameter_group_name = aws_elasticache_parameter_group.this.name

  #############################################################
  # High Availability
  #############################################################

  automatic_failover_enabled = var.automatic_failover

  multi_az_enabled = var.multi_az

  num_cache_clusters = var.num_cache_nodes

  #############################################################
  # Encryption
  #############################################################

  at_rest_encryption_enabled = true

  transit_encryption_enabled = true

  auth_token = var.auth_token

  #############################################################
  # Maintenance
  #############################################################

  maintenance_window = var.maintenance_window

  snapshot_window = var.snapshot_window

  snapshot_retention_limit = var.snapshot_retention_days

  #############################################################
  # Upgrades
  #############################################################

  auto_minor_version_upgrade = true

  apply_immediately = false

  #############################################################
  # Tags
  #############################################################

  tags = merge(

    var.tags,

    {

      Name = "${var.project_name}-${var.environment}-redis"

    }

  )

}
