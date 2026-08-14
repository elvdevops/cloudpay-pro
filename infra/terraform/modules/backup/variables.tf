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
# Resources
###############################################################

variable "resource_arns" {

  description = "Resources protected by AWS Backup."

  type = list(string)

}

variable "backup_role_arn" {

  description = "IAM Role used by AWS Backup."

  type = string

}

###############################################################
# Encryption
###############################################################

variable "kms_key_arn" {

  type = string

  default = null

}

###############################################################
# Daily Backup
###############################################################

variable "daily_backup_schedule" {

  type = string

  default = "cron(0 2 * * ? *)"

}

variable "daily_retention_days" {

  type = number

  default = 30

}

###############################################################
# Weekly Backup
###############################################################

variable "weekly_backup_schedule" {

  type = string

  default = "cron(0 3 ? * SUN *)"

}

variable "weekly_cold_storage_days" {

  type = number

  default = 30

}

variable "weekly_retention_days" {

  type = number

  default = 180

}

###############################################################
# Monthly Backup
###############################################################

variable "monthly_backup_schedule" {

  type = string

  default = "cron(0 4 1 * ? *)"

}

variable "monthly_cold_storage_days" {

  type = number

  default = 30

}

variable "monthly_retention_days" {

  type = number

  default = 365

}

###############################################################
# Tags
###############################################################

variable "tags" {

  type = map(string)

  default = {}

}
