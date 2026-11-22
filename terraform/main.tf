# ============================================
# UDAAN PROJECT - Terraform Infrastructure
# Full AWS Deployment for MERN Stack App
# ============================================

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Uncomment to use S3 backend for remote state
  # backend "s3" {
  #   bucket         = "udaan-terraform-state"
  #   key            = "terraform.tfstate"
  #   region         = "ap-south-1"
  #   dynamodb_table = "udaan-terraform-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "UDAAN"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

# ============================================
# VPC Module - Networking
# ============================================
module "vpc" {
  source = "./modules/vpc"

  project_name = var.project_name
  environment  = var.environment
  vpc_cidr     = var.vpc_cidr
}

# ============================================
# Security Module - Security Groups & IAM
# ============================================
module "security" {
  source = "./modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
}

# ============================================
# EC2 Module - Backend Server
# ============================================
module "ec2" {
  source = "./modules/ec2"

  project_name       = var.project_name
  environment        = var.environment
  instance_type      = var.instance_type
  key_name           = var.key_name
  subnet_id          = module.vpc.public_subnet_ids[0]
  security_group_ids = [module.security.backend_sg_id]
  iam_instance_profile = module.security.ec2_instance_profile_name

  # App Configuration
  mongo_uri       = var.mongo_uri
  jwt_secret      = var.jwt_secret
  smtp_host       = var.smtp_host
  smtp_port       = var.smtp_port
  smtp_user       = var.smtp_user
  smtp_password   = var.smtp_password
  frontend_url    = var.frontend_url
  docker_username = var.docker_username
}

# ============================================
# S3 + CloudFront Module - Frontend Hosting
# ============================================
module "s3_cloudfront" {
  source = "./modules/s3-cloudfront"

  project_name = var.project_name
  environment  = var.environment
  api_url      = "http://${module.ec2.public_ip}:5000/api"
}
