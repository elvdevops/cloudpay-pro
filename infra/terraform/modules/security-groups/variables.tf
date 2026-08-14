variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "admin_cidr_blocks" {
  description = "CIDR blocks allowed to SSH into the bastion host"
  type        = list(string)

  default = [
    "0.0.0.0/0"
  ]
}

variable "tags" {
  type    = map(string)
  default = {}
}
