###############################################################
# IP Sets
###############################################################

resource "aws_wafv2_ip_set" "allow_list" {
  name               = "${var.project_name}-${var.environment}-allow-list"
  description        = "Trusted IP addresses"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"

  addresses = var.allowed_ip_addresses

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-allow-list"
    }
  )
}

resource "aws_wafv2_ip_set" "block_list" {
  name               = "${var.project_name}-${var.environment}-block-list"
  description        = "Blocked IP addresses"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"

  addresses = var.blocked_ip_addresses

  tags = merge(
    var.tags,
    {
      Name = "${var.project_name}-block-list"
    }
  )
}