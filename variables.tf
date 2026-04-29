# Variables for EC2 No-Code Module
# These descriptions appear in the TFC no-code UI

# ── App Owner Inputs ──────────────────────────────────────────────────────────
# These appear in the TFC no-code UI form

variable "name" {
  type        = string
  description = "Name for your EC2 instance (e.g., payments-api, analytics-worker)"
}

variable "size" {
  type        = string
  description = "Instance size — pick one: small (t3.micro), medium (t3.small), large (t3.medium)"
  default     = "small"
  
  validation {
    condition     = contains(["small", "medium", "large"], var.size)
    error_message = "Size must be small, medium, or large."
  }
}

variable "environment" {
  type        = string
  description = "Deployment environment — pick one: dev, staging, prod"
  default     = "dev"
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Must be dev, staging, or prod."
  }
}

variable "team" {
  type        = string
  description = "Your team name — used for tagging and cost allocation"
}

variable "owner" {
  type        = string
  description = "Your email address — used for resource ownership and on-call routing"
  
  validation {
    condition     = can(regex("^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$", var.owner))
    error_message = "Must be a valid email address."
  }
}

# ── Platform-Managed Inputs ───────────────────────────────────────────────────
# Set by the platform team as workspace variables — NOT shown in no-code form

variable "ami_id" {
  type        = string
  description = "PLATFORM: AMI ID for the EC2 instance (managed by platform team)"
}

variable "subnet_id" {
  type        = string
  description = "PLATFORM: Subnet ID where the instance will be launched (managed by platform team)"
}

variable "vpc_security_group_ids" {
  type        = list(string)
  description = "PLATFORM: Security group IDs for the instance (managed by platform team)"
}