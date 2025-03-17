provider "aws" {
    region = "us-east-1"
    access_key = "<YOUR ACCESS KEY>"
    secret_key = "<YOUR SECRET KEY>"
}

resource "aws_instance" "ec2-for-each" {
    ami = "ami-0c614dee691cbbf37"
    instance_type = var.instance_type
    count = 1
    tags = {
        Name = "for-each-instance"
    }
}

resource "aws_iam_user" "iam-for-each" {
    for_each = var.user_name
    name = each.value
}