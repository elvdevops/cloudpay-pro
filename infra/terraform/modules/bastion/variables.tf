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
# Networking
###############################################################

variable "public_subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
}

###############################################################
# EC2
###############################################################

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type    = string
  default = null
}

variable "root_volume_size" {
  type    = number
  default = 20
}

###############################################################
# IAM
###############################################################

variable "instance_profile" {
  type = string
}

###############################################################
# Elastic IP
###############################################################

variable "allocate_eip" {
  type    = bool
  default = false
}

###############################################################
# Tags
###############################################################

variable "tags" {
  type    = map(string)
  default = {}
}

