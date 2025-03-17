provider "aws" {
    region = "us-east-1"
    access_key = "<YOUR ACCESS KEY>"
    secret_key = "<YOUR SECRET KEY>"
}

resource "aws_instance" "curr_instance" {
    count = length(var.instance_data)
    ami = var.instance_data[count.index].ami
    instance_type =  var.instance_data[count.index].instance_type
    tags = {
        Name = "instance-${count.index}"
    }
}
