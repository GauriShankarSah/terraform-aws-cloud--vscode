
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

resource "aws_security_group" "main" {
    name = "my-sg"
    ingress {
        from_port = 80
        to_port = 80 
        protocol = "tcp" 
        cidr_blocks = ["0.0.0.0/0"]
    }
}

resouce "aws_vpc" "main" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "my-vpc"
    }
}

resouce "aws_subnet" "private" {
    vpc_id = aws_vpc.main.id 
    cidr_block = "10.0.0.0/24"
}



resource "aws_instance" "main" {
  ami           = "ami-0f50f13aefb6c0a5d"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.private.id 
  associate_public_ip_address = false
  depends_on = [aws_security_group.main]

  lifecycle {
    #create_before_destroy = true
    #prevent_destroy = true 
    #ignore_changes = [
    #    ami,
    #    instance_type
    #]
    #replace_triggered_by = [aws_security_group.main, aws_security_group.main.ingress]

    precondition {
        condition = aws_security_group.main.id != ""
        error_message = "Security Group ID must not be blank."
    }

    postcondition {
        condition = self.public.ip != ""
        error_message = "Public IP is not present."
    }
[]
  }

  tags = {
    Name = "SampleServer"
  }

}