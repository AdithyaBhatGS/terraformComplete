provider "aws" {
  region     = "us-east-1"
  access_key = ""
  secret_key = ""
}

locals {
  instance_name = "ec2-output-instance"
}

resource "aws_instance" "instance_using_output" {
  ami           = "ami-0c614dee691cbbf37"
  instance_type = var.instance_type
  tags = {
    Name = "${local.instance_name}"
  }
}
