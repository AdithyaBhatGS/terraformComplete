provider "aws" {
  region     = var.region
  access_key = var.access_key
  secret_key = var.secret_key
}

resource "aws_instance" "ec2_for_state_lock" {
  ami           = var.ami_id
  instance_type = var.instance_type
  tags = {
    Name = var.instance_name
  }
}

terraform {
  backend "s3" {
    bucket         = "bkt-for-state-file-management"
    key            = "state-file-lock/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "db_for_state_locking"
    encrypt        = true
  }
}
