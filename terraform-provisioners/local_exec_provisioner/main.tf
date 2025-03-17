provider "aws" {
  region     = "us-east-1"
  access_key = "<YOUR ACCESS KEY>"
  secret_key = "<YOUR SECRET KEY>"
}

resource "aws_instance" "ec2-local-exec" {
  ami           = "ami-085ad6ae776d8f09c"
  instance_type = var.instance_type
  tags = {
    Name = "EC2-Local-Exec"
  }

  provisioner "local-exec" {
    command = "echo 'Server created: ${self.public_ip}' >> ip_addr.txt"
  }
}
