# ============================================
# UDAAN PROJECT - Input Variables
# ============================================

# ----- General -----
variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "udaan"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "production"
}

variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
  default     = "ap-south-1" # Mumbai - closest to India
}

# ----- Networking -----
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

# ----- EC2 -----
variable "instance_type" {
  description = "EC2 instance type for the backend"
  type        = string
  default     = "t2.micro" # Free tier eligible
}

variable "key_name" {
  description = "Name of the SSH key pair for EC2 access"
  type        = string
}

# ----- Application Secrets -----
variable "mongo_uri" {
  description = "MongoDB connection URI (use MongoDB Atlas for managed DB)"
  type        = string
  sensitive   = true
}

variable "jwt_secret" {
  description = "Secret key for JWT token signing"
  type        = string
  sensitive   = true
}

variable "smtp_host" {
  description = "SMTP server hostname"
  type        = string
  default     = "smtp.gmail.com"
}

variable "smtp_port" {
  description = "SMTP server port"
  type        = string
  default     = "587"
}

variable "smtp_user" {
  description = "SMTP email username"
  type        = string
  sensitive   = true
}

variable "smtp_password" {
  description = "SMTP email password"
  type        = string
  sensitive   = true
}

variable "frontend_url" {
  description = "Frontend URL for CORS configuration"
  type        = string
  default     = ""
}

variable "docker_username" {
  description = "Docker Hub username for pulling images"
  type        = string
  default     = "vaibhav9912"
}
