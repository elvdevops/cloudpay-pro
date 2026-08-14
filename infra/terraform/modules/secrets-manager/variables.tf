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
# Secret
###############################################################

variable "secret_name" {
  type = string
}

variable "description" {

  type = string

  default = ""

}

###############################################################
# Secret Values
###############################################################

variable "secret_values" {

  description = "Key/value pairs stored in the secret."

  type = map(string)

}

###############################################################
# Encryption
###############################################################

variable "kms_key_id" {

  type = string

  default = null

}

###############################################################
# Rotation
###############################################################

variable "enable_rotation" {

  type = bool

  default = false

}

variable "rotation_lambda_arn" {

  type = string

  default = null

}

variable "rotation_days" {

  type = number

  default = 30

}

###############################################################
# Recovery
###############################################################

variable "recovery_window_in_days" {

  type = number

  default = 30

}

###############################################################
# Tags
###############################################################

variable "tags" {

  type = map(string)

  default = {}

}
