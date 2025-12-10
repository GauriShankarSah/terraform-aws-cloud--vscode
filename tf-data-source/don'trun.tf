
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.24.0"
    }
  }
}


provider "aws" {
  region = eu-north-1
}

resource "aws_ami" "name" {
    most_recent = true  
    owner = ["amazon"]

}

#Security group 
data "aws_security_group" "name" {
  tags = {
    mywebserver = "http"
  }
}

#VPC ID 
data "aws_vpc" "name" {
  tags = {
    ENV = "PROD"
    Name - "my-vpc"
  }
}

#Availability zones 
data "aws_availability_zones" "name" {
  state = "available"
}

#To get the account detaills 
data "aws_caller_identity" "name" {
  value = data.aws_caller_identity.name
}

#Subnet ID 
data "aws_subnet" "name" {
  filter {
    name = "vpc-id"
    values = [data.aws_vpc.name.id]
  }
  tags = {
    Name = "private-subnet"
  }
}


#AWS region 
output "region_name" {
  value = data.aws_region.name
}



output "aws_ami" {
    value = data.aws_ami.name.id
}

output "security_group" {
  value = data.aws_security_group.name.id
}

output "vpc_id" {
  value = data.aws_vpc.name.id 
}

output "aws_zones" {
  value = data.aws_availability_zones.name
}

output "caller_info" {
  value = data.aws_caller_identity.name
}

resource "aws_instance" "myserver" {
  ami           = "ami-0f50f13aefb6c0a5d"
  instance_type = "t3.micro"
  subnet_id = data.aws_subnet.name.id
  security_group = [ data.aws_security_group.name.id]

  tags = {
    Name = "SampleServer"
  }
}