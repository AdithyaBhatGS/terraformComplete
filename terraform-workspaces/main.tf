provider "aws" {
  region     = "us-east-1"
  access_key = ""
  secret_key = ""
}

locals {
  instance-name = "${terraform.workspace}-instance"
}

resource "aws_instance" "ec2-workspace" {
  ami = "ami-085ad6ae776d8f09c"

  instance_type = var.instance_type

  tags = {
    Name = local.instance-name
  }
}
