provider "aws" {
    region = "us-east-1"
    access_key = "<YOUR ACCESS KEY>"
    secret_key = "<YOUR SECRET KEY>"
}

# Creating an ec2 instance
resource "aws_instance" "ec2_for_file_provisoners" {
    ami = "ami-04b4f1a9cf54c11d0"
    instance_type = "t2.micro"
    key_name = "aws_key"
    vpc_security_group_ids = [aws_security_group.main.id]

    provisioner "file" {
        source = "C:\\Users\\adithya.bhat\\Documents\\terraformComplete\\terraform_provisioners\\file_provisioner\\sample.txt"
        destination = "\\home\\ubuntu\\sample.txt"
    }

    connection {
        type = "ssh"
        host = self.public_ip
        user = "ubuntu"
        private_key = file("C:\\Users\\adithya.bhat\\Documents\\keys\\aws\\aws_key")
        timeout = "4m"
        agent = false
    }
}

# Creating a security group for ec2 instance
resource "aws_security_group" "main" {
    egress = [
        {
            cidr_blocks      = [ "0.0.0.0/0", ]
            description      = ""
            from_port        = 0
            ipv6_cidr_blocks = []
            prefix_list_ids  = []
            protocol         = "-1"
            security_groups  = []
            self             = false
            to_port          = 0
        }
    ]
    ingress = [
        {
            cidr_blocks      = [ "0.0.0.0/0", ]
            description      = ""
            from_port        = 22
            ipv6_cidr_blocks = []
            prefix_list_ids  = []
            protocol         = "tcp"
            security_groups  = []
            self             = false
            to_port          = 22
        }
    ]
}

resource "aws_key_pair" "public_key_ec2" {
    key_name = "aws_key"
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDGrVkhAOspr1QYypFhJRjoWqHN16OdNcuQ60JSVNCaM9B2nOZCMGMQnQF4HDnJ9eE07poC3Q4Fl4nY4EXrKQygNS1Pazo57XyH0r/xy+6WKONcVob3velGsg3rcUZ4thC4s82zbr5SolgQmVrjSKEeEhHnxgZPvj4EkXaA7e6wq2vQLC+A3NuzpNyRDo/Qcn9l46M/jw0QPqpBizXaETMYWwseolZZ0jcd0NhzwUsIr6FBLXAx2CBwRtKvl1YlN2BnVs3GGu1mQ0gAIQofmyHYrBz2uokOF7CrMJQgK5Sb7d3iYW9/0tIo9ZL8WK1oWeQ5n13ygTrWXBMJ67IfZJrt TRIANZ+adithya.bhat@TRI02L-PW07B2DA"
}