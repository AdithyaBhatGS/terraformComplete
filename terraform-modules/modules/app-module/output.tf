output "aws_instance_public_ip" {
  description = "Contains the public ip of the instance"
  value       = aws_instance.module_instance.public_ip
}
