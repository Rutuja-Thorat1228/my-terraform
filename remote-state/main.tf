terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region            = "us-east-1"
  access_key        = "test"
  secret_key        = "test"
  s3_use_path_style = true

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    ec2 = "http://localhost:4566"
    s3  = "http://localhost:4566"
  }
}

# Create EC2 Instance
resource "aws_instance" "my_ec2" {
  ami           = "ami-12345678"
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform-EC2"
  }
}

# Create S3 Bucket
resource "aws_s3_bucket" "demo" {
  bucket = "terraform-floci-demo"
}

resource "aws_dynamodb_table" "terraform_lock" {
name            = "terrraform-lock"
billing_mode    = "PAY_PER_REQUEST"
hash_key        = "LockID"

attribute{
name    = "LockID"
type    = "S"
}
}

