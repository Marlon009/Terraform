variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"
}

variable "db_username" {
  description = "Database administrator username"
  type        = string
  sensitive   = true
  default     = "admin"
}

variable "db_password" {
  description = "Database administrator password"
  type        = string
  sensitive   = true
}

variable "project_name" {
  description = "Project name for resource tagging"
  type        = string
  default     = "aws-free-assessment"
}

variable "ssh_key_name" {
  description = "Name of existing SSH key pair"
  type        = string
  default     = "my-key-pair"
}