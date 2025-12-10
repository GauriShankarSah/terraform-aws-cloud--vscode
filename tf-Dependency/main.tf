resource "aws_security_group" "main" {
    name = "my-sg"
    ingress {
        from_port = 80
        to_port = 80 
        protocol = "tcp" 
        cidr_blocks = ["0.0.0.0/0"]
    }
}

resource "aws_instance" "main" {
    ami = "ami-0f50f13aefb6c0a5d"
    instance_type = "t3.micro"
    depends_on = [aws_security_group.main]
}