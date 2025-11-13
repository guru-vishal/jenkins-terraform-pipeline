terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "guruvishal-terraform-state-bucket"
    key            = "terraform.tfstate"
    region         = "eu-north-1" # or your preferred region
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_instance" "app" {
  ami           = "ami-001db41e42e1ff69f"   # Example Amazon Linux AMI ID (you can change to region-specific)
  instance_type = var.instance_type

  tags = {
    Name = "${var.environment}-server"
  }
}