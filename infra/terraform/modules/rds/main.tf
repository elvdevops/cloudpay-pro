###############################################################
# DB Subnet Group
###############################################################

resource "aws_db_subnet_group" "this" {

  name = "${var.project_name}-${var.environment}-db-subnets"

  subnet_ids = var.subnet_ids

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-db-subnets"
    }
  )

}

###############################################################
# Parameter Group
###############################################################

resource "aws_db_parameter_group" "this" {

  name = "${var.project_name}-${var.environment}-postgres"

  family = var.parameter_group_family

  tags = var.tags

}

###############################################################
# PostgreSQL Database
###############################################################

resource "aws_db_instance" "this" {

  identifier = "${var.project_name}-${var.environment}"

  engine         = "postgres"
  engine_version = var.engine_version

  instance_class = var.instance_class

  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage

  storage_type = "gp3"

  storage_encrypted = true

  kms_key_id = var.kms_key_id

  username = var.master_username

  password = var.master_password

  db_name = var.database_name

  port = 5432

  multi_az = var.multi_az

  publicly_accessible = false

  deletion_protection = var.deletion_protection

  backup_retention_period = var.backup_retention_period

  backup_window = var.backup_window

  maintenance_window = var.maintenance_window

  performance_insights_enabled = var.performance_insights_enabled

  monitoring_interval = var.monitoring_interval

  enabled_cloudwatch_logs_exports = [
    "postgresql"
  ]

  skip_final_snapshot = false

  final_snapshot_identifier = "${var.project_name}-${var.environment}-final"

  db_subnet_group_name = aws_db_subnet_group.this.name

  parameter_group_name = aws_db_parameter_group.this.name

  vpc_security_group_ids = [
    var.security_group
  ]

  apply_immediately = false

  auto_minor_version_upgrade = true

  copy_tags_to_snapshot = true

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-${var.environment}-postgres"
    }
  )

}
