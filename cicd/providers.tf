# providers.tf — AWS provider and shared configuration.

terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = "from-circuits-to-cloud"
      Owner     = var.your_name
      ManagedBy = "terraform"
    }
  }
}

data "aws_caller_identity" "current" {}

locals {
  prefix     = "c2c-${var.your_name}"
  account_id = data.aws_caller_identity.current.account_id

  # Handmade website bucket used for frontend deployments.
  site_bucket = "c2c-lagura-edep-handmade-4821-023402484658-ap-southeast-2-an"

  # Separate Terraform state bucket for frontend and backend.
  state_bucket = "${local.prefix}-tfstate-${local.account_id}"
}