
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.24.0"
    }
  }
  backend "s3" {
     bucket = "demo123-bucket-4a75ffce4f1acc11"
     key = "backend.tfstate"
      region = "eu-north-1"
  }
}


provider "aws" {
  region = eu-north-1
}
