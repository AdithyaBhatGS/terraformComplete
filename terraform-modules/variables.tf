variable "region" {
  description = "Specify the region for infrastructure deployment"
  type        = string
}

variable "instance_type" {
  description = "Contains the instance type for the instance which will be deployed"
  type        = string
}

variable "ami_id" {
  description = "Contains the ami id of the instance"
  type        = string
}

variable "instance_name" {
  description = "Contains the instance name"
  type        = string
}
