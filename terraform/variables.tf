variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance type (Free Tier eligible)"
  type        = string
  default     = "t3.micro"
}

variable "dockerhub_username" {
  description = "Docker Hub username hosting TaskFlow images"
  type        = string
  default     = "sahilcodeshub"
}

variable "public_key_path" {
  description = "Path to local SSH public key"
  type        = string
  default     = "C:/Users/ASUS/.ssh/taskflow-key.pub"
}