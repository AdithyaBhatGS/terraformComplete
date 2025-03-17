provider "aws" {
    region = "us-east-1"
    access_key = "<YOUR ACCESS KEY>"
    secret_key = "<YOUR SECRET KEY>"
}

resource "aws_instance" "instance_using_multiple_tfvars" {
    ami = "ami-0c614dee691cbbf37"
    instance_type = var.instance_type
    tags = {
      Name = var.environment
    }
}