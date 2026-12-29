variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "ap-southeast-2"
}

variable "project_name" {
  description = "Prefix for resource names (lowercase letters, digits, hyphens)"
  type        = string
  default     = "terraform-lab"

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{1,28}[a-z0-9]$", var.project_name))
    error_message = "Use 3-30 characters: lowercase letters, digits and hyphens, starting with a letter."
  }
}

variable "ec2_instance_type" {
  description = "EC2 instance type (x86_64)"
  type        = string
  default     = "t3.micro"
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "db_engine_version" {
  description = "MySQL major version on RDS"
  type        = string
  default     = "8.4"
}

variable "db_name" {
  description = "Initial MySQL database name"
  type        = string
  default     = "appdb"
}

variable "db_username" {
  description = "MySQL master username"
  type        = string
  default     = "dbadmin"
}
