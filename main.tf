terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "tfstate-challenge-2026"
    key          = "challenge/terraform.tfstate"
    region       = "us-east-1"
    profile      = "challenge"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "challenge"
}

resource "aws_s3_bucket" "my_bucket" {
  bucket = "bucket-terraform-challenge"

  tags = {
    Name = "My bucket"
  }
}

resource "aws_s3_object" "my_object" {
  bucket = aws_s3_bucket.my_bucket.id
  key    = "my_file.txt"
  source = "./my_file.txt"
  etag   = filemd5("./my_file.txt")
}
