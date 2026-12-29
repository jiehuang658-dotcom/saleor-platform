terraform {
  required_version = ">= 1.5.7"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-1"
}

module "state" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.7.1"

  bucket_prefix = "saleor-terraform-state-"
  force_destroy = false

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true

  control_object_ownership = true
  object_ownership         = "BucketOwnerEnforced"

  attach_deny_insecure_transport_policy = true

  versioning = {
    enabled = true
  }

  server_side_encryption_configuration = {
    rule = {
      apply_server_side_encryption_by_default = {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = {
    Project     = "Saleor"
    Purpose     = "Terraform State"
    Environment = "test"
  }
}

output "state_bucket_name" {
  value = module.state.s3_bucket_id
}
