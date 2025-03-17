provider "aws" {
    region = "us-east-1"
    access_key = "<YOUR ACCESS KEY>"
    secret_key = "<YOUR SECRET KEY>"
}


locals {
    ingress_rules = [{
       port        = 443
       description = "Ingress rules for port 443"
    },
    {
       port        = 80
       description = "Ingree rules for port 80"
    }]
}

resource "aws_instance" "ec2-with-dynamic-blocks" {
    ami = "ami-085ad6ae776d8f09c"
    instance_type = "t2.micro"
    key_name = "aws_key"
    vpc_security_group_ids = [aws_security_group.main.id]
}

resource "aws_security_group" "main" {
    name   = "resource_with_dynamic_block"

    dynamic "ingress" {
       for_each = local.ingress_rules

       content {
          description = ingress.value.description
          from_port   = ingress.value.port
          to_port     = ingress.value.port
          protocol    = "tcp"
          cidr_blocks = ["0.0.0.0/0"]
       }
    }

    tags = {
       Name = "AWS security group dynamic block"
    }
}

resource "aws_key_pair" "public_key_ec2" {
    key_name = "aws_key"
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDGrVkhAOspr1QYypFhJRjoWqHN16OdNcuQ60JSVNCaM9B2nOZCMGMQnQF4HDnJ9eE07poC3Q4Fl4nY4EXrKQygNS1Pazo57XyH0r/xy+6WKONcVob3velGsg3rcUZ4thC4s82zbr5SolgQmVrjSKEeEhHnxgZPvj4EkXaA7e6wq2vQLC+A3NuzpNyRDo/Qcn9l46M/jw0QPqpBizXaETMYWwseolZZ0jcd0NhzwUsIr6FBLXAx2CBwRtKvl1YlN2BnVs3GGu1mQ0gAIQofmyHYrBz2uokOF7CrMJQgK5Sb7d3iYW9/0tIo9ZL8WK1oWeQ5n13ygTrWXBMJ67IfZJrt TRIANZ+adithya.bhat@TRI02L-PW07B2DA"
}
