provider "aws" {
  region = "us-east-1"
}


data "aws_vpc" "selected" {
  id = "vpc-005c2f8a640c3b530"
}


resource "aws_instance" "web" {
  ami           = "ami-091138d0f0d41ff90"   # Ubuntu (check latest for your region)
  instance_type = "t3.micro"
  key_name      = "DevopsKey"

  vpc_security_group_ids = [aws_security_group.sg.id]

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install docker.io -y
              systemctl start docker
              docker run -d -p 80:80 nginx
              EOF

  tags = {
    Name = "Terraform-Demo"
  }
}
