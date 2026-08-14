###############################################################
# Redis
###############################################################

output "replication_group_id" {

  description = "Replication Group ID"

  value = aws_elasticache_replication_group.this.id

}

output "primary_endpoint" {

  description = "Primary Endpoint"

  value = aws_elasticache_replication_group.this.primary_endpoint_address

}

output "reader_endpoint" {

  description = "Reader Endpoint"

  value = aws_elasticache_replication_group.this.reader_endpoint_address

}

output "configuration_endpoint" {

  description = "Configuration Endpoint"

  value = aws_elasticache_replication_group.this.configuration_endpoint_address

}

output "arn" {

  description = "Redis ARN"

  value = aws_elasticache_replication_group.this.arn

}
