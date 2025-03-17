provider "aws" {
  region     = "us-east-1"
  access_key = ""
  secret_key = ""
}

locals {
  environment = "staging-env"
}

resource "aws_vpc" "vpc_for_demo" {
  cidr_block = "10.1.0.0/16"
  tags = {
    Name = "VPC-${local.environment}"
  }
}

resource "aws_subnet" "subnet_for_demo" {
  vpc_id     = aws_vpc.vpc_for_demo.id
  cidr_block = "10.1.0.0/24"
  tags = {
    Name = "Subnet-${local.environment}"
  }
}

resource "aws_instance" "demo_instance" {
  ami           = "ami-0c614dee691cbbf37"
  instance_type = var.instance_type
  subnet_id     = aws_subnet.subnet_for_demo.id
  tags = {
    Name = "EC2-for-${local.environment}"
  }
}
