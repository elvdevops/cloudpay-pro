###############################################################
# Table Information
###############################################################

output "table_name" {

  description = "DynamoDB Table Name"

  value = aws_dynamodb_table.this.name

}

output "table_arn" {

  description = "DynamoDB Table ARN"

  value = aws_dynamodb_table.this.arn

}

output "table_id" {

  description = "DynamoDB Table ID"

  value = aws_dynamodb_table.this.id

}

###############################################################
# Streams
###############################################################

output "stream_arn" {

  description = "DynamoDB Stream ARN"

  value = aws_dynamodb_table.this.stream_arn

}

output "stream_label" {

  description = "DynamoDB Stream Label"

  value = aws_dynamodb_table.this.stream_label

}
