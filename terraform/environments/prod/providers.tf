terraform {
  required_version = ">= 1.15.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-3"

  default_tags {
    tags = {
      Project     = "aws-terraform-cicd-platform"
      Environment = "prod"
      ManagedBy   = "Terraform"
    }
  }
}