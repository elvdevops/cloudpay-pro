###############################################################
# Database Information
###############################################################

output "db_instance_id" {

  description = "RDS Instance ID"

  value = aws_db_instance.this.id

}

output "endpoint" {

  description = "Database Endpoint"

  value = aws_db_instance.this.address

}

output "port" {

  description = "Database Port"

  value = aws_db_instance.this.port

}

output "database_name" {

  description = "Database Name"

  value = aws_db_instance.this.db_name

}

output "arn" {

  description = "Database ARN"

  value = aws_db_instance.this.arn

}

output "resource_id" {

  description = "Database Resource ID"

  value = aws_db_instance.this.resource_id

}

output "subnet_group" {

  description = "DB Subnet Group"

  value = aws_db_subnet_group.this.name

}
