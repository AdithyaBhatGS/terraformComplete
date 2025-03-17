provider "aws" {
  region                   = "us-east-1"
  shared_credentials_files = ["C:/Users/adithya.bhat/.aws/credentials"]
}

resource "aws_instance" "ec2_for_terraform_data" {
  ami           = var.ami
  instance_type = var.instance_type
  tags = {
    Name = var.instance_name
  }
}

resource "null_resource" "name" {
  triggers = {
    id = timestamp()
  }
  provisioner "local-exec" {
    command = "echo Invoking local-exec provisioner"
  }
}


