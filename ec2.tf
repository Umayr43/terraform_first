resource "aws_instance" "ec2-wfeatures" {
  ami = "ami-0532be01f26a3de55"

  instance_type = "t3.micro"

  subnet_id = aws_subnet.public.id

  vpc_security_group_ids = [aws_security_group.web_sg1.id]

  key_name = "terraform-key"

  user_data = <<-EOF
    #!/bin/bash
    apt update -y
    apt install nginx -y
    systemctl start nginx
  EOF

  tags = {
    Name = "vpc-ec2"
  }
}
 