output "output_to_console" {
    description="Output public and private ip to the console"
    value = {
        public_ip = aws_instance.instance_using_output.public_ip
        private_ip = aws_instance.instance_using_output.private_ip
    }
}