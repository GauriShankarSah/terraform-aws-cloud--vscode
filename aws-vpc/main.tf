
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.24.0"
    }
  }
}
provider "aws" {
    region = "eu-north-1"
}

# Create a VPC 
resource "aws_vpc" "my-vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "my_vpc"
    }
}

# Private subnet 
resource "aws_subnet" "private-subnet" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.my_vpc.id 
    tags = {
        Nmae = "private-subnet"
    }
}

# Public subnet 
resource "aws_subnet" "public-subnet" {
    cidr_block = "10.0.2.0/24"
    vpc_id = aws_vpc.my_vpc.id 
    tags = {
        Nmae = "public-subnet"
    }
}

#Internet gateway 
resource "aws_internet_gateway" "my-igw" {
    vpc_id = aws_vpc.my_vpc.id 
    tags = {
         Name = "my-igw"
    }
}

#Routing Table 
resource "aws_route_table" "my-rt" {
    vpc_id = aws_vpc.my_vpc.id 
    route  {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my-igw.id
    }
}

resource "aws_route_table_association" "public-sub" {
    route_table_id = aws_route_table.my-rt.id
    subnet_id = aws_subnet.public-subnet.id
}


resource "aws_instance" "myserver" {
  ami           = "ami-0f50f13aefb6c0a5d"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.public-subnet.id

  tags = {
    Name = "SampleServer"
  }
}