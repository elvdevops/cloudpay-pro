###############################################################
# Naming Convention
###############################################################

locals {

  name_prefix = "${var.project_name}-${var.environment}"

}

###############################################################
# Common Tags
###############################################################

locals {

  common_tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
      Module      = "iam"
    },
    var.tags
  )

}
