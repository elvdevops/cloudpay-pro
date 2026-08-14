###############################################################
# Repositories
###############################################################

variable "repositories" {

  description = "ECR repositories"

  type = list(string)

  default = [

    "frontend",

    "auth-service",

    "payment-service",

    "wallet-service",

    "notification-service",

    "transaction-service",

    "fraud-service"

  ]

}

###############################################################
# Image Configuration
###############################################################

variable "image_tag_mutability" {

  type = string

  default = "IMMUTABLE"

}

variable "scan_on_push" {

  type = bool

  default = true

}

###############################################################
# Encryption
###############################################################

variable "encryption_type" {

  type = string

  default = "AES256"

}

variable "kms_key_arn" {

  type = string

  default = ""

}

###############################################################
# Lifecycle
###############################################################

variable "images_to_keep" {

  type = number

  default = 20

}

###############################################################
# Cross Account
###############################################################

variable "enable_cross_account_pull" {

  type = bool

  default = false

}

variable "cross_account_principals" {

  type = list(string)

  default = []

}

###############################################################
# Tags
###############################################################

variable "tags" {

  type = map(string)

  default = {}

}
