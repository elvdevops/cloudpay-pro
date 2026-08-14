variable "aws_region" {
  description = "AWS region for the development environment"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "cloudpay-pro"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}
