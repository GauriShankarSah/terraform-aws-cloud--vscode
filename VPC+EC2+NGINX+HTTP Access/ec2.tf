# EC2 instance for Nginx setup 
resouce "aws_instance" "nginxserver" {
  ami           = "ami-0f50f13aefb6c0a5d"
  instance_type = "t3.micro"
  subnet_id = aws_subnet.public-subnet.id
  vpc_security_group_ids = [aws_security_group.nginx-sg.id]
  associate_public_id_address = true

  user_data = <<-EOF
            #!/bin/bash 
            sudo yum install nginx -y
            sudo systemctl start nginx
            EOF

  tags = {
    Name = "NginxServer"
  }

}