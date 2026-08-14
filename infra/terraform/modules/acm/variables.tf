###############################################################
# Project
###############################################################

variable "project_name" {

  description = "Project name"

  type = string

}

###############################################################
# Domain
###############################################################

variable "domain_name" {

  description = "Primary domain"

  type = string

}

variable "subject_alternative_names" {

  description = "SAN entries"

  type = list(string)

  default = []

}

###############################################################
# Tags
###############################################################

variable "tags" {

  description = "AWS resource tags"

  type = map(string)

  default = {}

}

###############################################################
# Host Zone
###############################################################
variable "hosted_zone_id" {
  description = "Route 53 hosted zone ID used for ACM DNS validation"
  type        = string
}