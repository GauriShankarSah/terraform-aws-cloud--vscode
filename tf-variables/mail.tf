resource "aws_instance" "myserver" {
  ami           = "ami-0f50f13aefb6c0a5d"
  instance_type = var.aws_instance_type

  root_block_device {
    delete_on_termination = true 
    vloume_size = var.ec2_config.v_size
    vloume_type = var.ec2_config.v_type
  }

  tags = merge(var.additional_tags, {
    Name = "SampleServer"

  })

}