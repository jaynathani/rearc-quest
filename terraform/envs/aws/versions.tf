terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  #The bucket name is passed to terraform init, because it contains the account ID
  backend "s3" {
    key          = "envs/aws/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region              = var.region
  allowed_account_ids = [var.aws_account_id]

  default_tags {
    tags = {
      Project   = "quest"
      ManagedBy = "Terraform"
      Stack     = "aws"
    }
  }
}
