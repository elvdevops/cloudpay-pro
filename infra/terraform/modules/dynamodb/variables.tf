###############################################################
# Project
###############################################################

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

###############################################################
# Table
###############################################################

variable "table_name" {
  type = string
}

variable "billing_mode" {
  type    = string
  default = "PAY_PER_REQUEST"
}

###############################################################
# Primary Key
###############################################################

variable "hash_key" {
  type = string
}

variable "hash_key_type" {
  type    = string
  default = "S"
}

variable "range_key" {
  type    = string
  default = ""
}

variable "range_key_type" {
  type    = string
  default = "S"
}

###############################################################
# Global Secondary Indexes
###############################################################

variable "global_secondary_indexes" {

  type = list(object({

    name            = string
    hash_key        = string
    range_key       = optional(string)
    projection_type = string

  }))

  default = []

}

###############################################################
# Encryption
###############################################################

variable "kms_key_arn" {

  type = string

  default = null

}

###############################################################
# Point-In-Time Recovery
###############################################################

variable "enable_point_in_time_recovery" {

  type = bool

  default = true

}

###############################################################
# Streams
###############################################################

variable "enable_streams" {

  type = bool

  default = false

}

variable "stream_view_type" {

  type = string

  default = "NEW_AND_OLD_IMAGES"

}

###############################################################
# TTL
###############################################################

variable "enable_ttl" {

  type = bool

  default = false

}

variable "ttl_attribute" {

  type = string

  default = "expires_at"

}

###############################################################
# Protection
###############################################################

variable "prevent_destroy" {

  type = bool

  default = true

}

###############################################################
# Tags
###############################################################

variable "tags" {

  type = map(string)

  default = {}

}
