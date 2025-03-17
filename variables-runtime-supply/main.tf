provider "aws" {
  region     = "us-east-1"
  access_key = ""
  secret_key = ""
}

resource "aws_instance" "instance_var_runtime_supply" {
  ami           = "ami-0c614dee691cbbf37"
  instance_type = var.instance_type
  tags = {
    Name = "EC2-through-runtime-variable-supply"
  }
}
