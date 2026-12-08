
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region
}

data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "jenkins_bucket" {
  bucket = "jenkins-terraform-lab-${data.aws_caller_identity.current.account_id}-${var.environment}"

  tags = {
    Name        = "Jenkins Terraform ${var.environment}"
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
