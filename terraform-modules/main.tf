provider "aws" {
  region     = var.region
  access_key = "<YOUR ACCESS KEY>"
  secret_key = "<YOUR SECRET KEY>"
}

module "app_deployment" {
  source        = ".//modules//app-module"
  ami_id        = var.ami_id
  instance_type = var.instance_type
  instance_name = var.instance_name
}

output "public_ip" {
  value = module.app_deployment.aws_instance_public_ip
}
