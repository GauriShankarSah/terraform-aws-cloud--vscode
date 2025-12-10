
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.24.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_instance" "myserver" {
  ami           = "ami-0f50f13aefb6c0a5d"
  instance_type = "t3.micro"

  tags = {
    Name = "SampleServer"
  }
}
