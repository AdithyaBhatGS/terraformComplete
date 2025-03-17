terraform {
  backend "s3" {
    bucket = "bkt-for-state-file-management"
    key    = "state_file/terraform.tfstate"
    region = "us-east-1"
  }
}


provider "aws" {
  region     = var.region
  access_key = var.access_key
  secret_key = var.secret_key
}

resource "aws_instance" "EC2_FOR_STATE" {
  ami           = var.ami_id
  instance_type = var.instance_type
  tags = {
    Name = var.instance_name
  }
}
