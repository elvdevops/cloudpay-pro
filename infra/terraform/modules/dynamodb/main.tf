###############################################################
# DynamoDB Table
###############################################################

resource "aws_dynamodb_table" "this" {

  name         = "${var.project_name}-${var.environment}-${var.table_name}"
  billing_mode = var.billing_mode

  hash_key = var.hash_key

  range_key = var.range_key != "" ? var.range_key : null

  #############################################################
  # Primary Keys
  #############################################################

  attribute {
    name = var.hash_key
    type = var.hash_key_type
  }

  dynamic "attribute" {

    for_each = var.range_key != "" ? [1] : []

    content {

      name = var.range_key
      type = var.range_key_type

    }

  }

  #############################################################
  # Global Secondary Indexes
  #############################################################

  dynamic "global_secondary_index" {

    for_each = var.global_secondary_indexes

    content {

      name      = global_secondary_index.value.name
      hash_key  = global_secondary_index.value.hash_key
      range_key = try(global_secondary_index.value.range_key, null)

      projection_type = global_secondary_index.value.projection_type

    }

  }

  #############################################################
  # Encryption
  #############################################################

  server_side_encryption {

    enabled = true

    kms_key_arn = var.kms_key_arn

  }

  #############################################################
  # Point-In-Time Recovery
  #############################################################

  point_in_time_recovery {

    enabled = var.enable_point_in_time_recovery

  }

  #############################################################
  # Streams
  #############################################################

  stream_enabled   = var.enable_streams
  stream_view_type = var.stream_view_type

  #############################################################
  # TTL
  #############################################################

  ttl {

    enabled        = var.enable_ttl
    attribute_name = var.ttl_attribute

  }

  #############################################################
  # Tags
  #############################################################

  tags = merge(

    var.tags,

    {

      Name = "${var.project_name}-${var.environment}-${var.table_name}"

    }

  )

  #############################################################
  # Protection
  #############################################################

  lifecycle {

    prevent_destroy = true

  }

}
