terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0" # Pins provider to compatible 6.x versions
    }
  }
}
provider "aws" {
  region = "us-east-1"
}
resource "aws_iam_user" "developers" {
  for_each = toset(["developer1", "developer2", "developer3"])
  name     = each.key
}
resource "aws_s3_bucket" "dev_bucket" {
  bucket        = "abc-cloud-solutions-basics-bucket-jesse" # Ensure this is globally unique
  force_destroy = true

  tags = {
    Environment = "Development"
    Owner       = "Jesse"
  }
}
resource "aws_s3_bucket_versioning" "dev_bucket_versioning" {
  bucket = aws_s3_bucket.dev_bucket.id
  
  versioning_configuration {
    status = "Enabled"
  }
}