provider "aws" {
  region                   = var.region
  shared_credentials_files = ["C:/Users/adithya.bhat/.aws/credentials"]
}

resource "aws_instance" "DATA_SOURCES" {
  ami           = var.ami_id
  instance_type = var.instance_type
  tags = {
    Name = var.instance_name
  }
}

data "aws_instance" "data-source-instance" {
  filter {
    name   = "tag:Name"
    values = ["DATA-SOURCE-INSTANCE"]
  }
  depends_on = [aws_instance.DATA_SOURCES]
}

output "fetch_public_ip" {
  value = data.aws_instance.data-source-instance.public_ip
}
