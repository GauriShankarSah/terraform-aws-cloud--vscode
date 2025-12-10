terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.24.0"
    }
    random = {
      source = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "random_id" "rand_id" {
    byte_length = 8
}


output "name" {
     value = random_id.rand_id.hex
}