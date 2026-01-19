// Terraform skeleton for AWS EKS (minimal)
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

variable "region" {
  type    = string
  default = "us-east-1"
}

# Recommended: use the official eks module from registry. This is a placeholder.
output "note" {
  value = "Replace this file with a production-ready EKS module call (recommended: terraform-aws-eks)."
}
