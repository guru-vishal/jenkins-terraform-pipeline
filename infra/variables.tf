variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-north-1"
}

variable "environment" {
  description = "The deployment environment (staging or production)"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}