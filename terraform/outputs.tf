# ============================================
# UDAAN PROJECT - Outputs
# ============================================

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "backend_public_ip" {
  description = "Public IP of the backend EC2 instance"
  value       = module.ec2.public_ip
}

output "backend_url" {
  description = "Backend API URL"
  value       = "http://${module.ec2.public_ip}:5000/api"
}

output "frontend_bucket" {
  description = "S3 bucket name for frontend"
  value       = module.s3_cloudfront.bucket_name
}

output "cloudfront_url" {
  description = "CloudFront distribution URL (Frontend)"
  value       = module.s3_cloudfront.cloudfront_url
}

output "ssh_command" {
  description = "SSH command to connect to the backend server"
  value       = "ssh -i <your-key>.pem ec2-user@${module.ec2.public_ip}"
}
