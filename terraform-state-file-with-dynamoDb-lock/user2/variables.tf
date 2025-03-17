variable "access_key" {
  description = "Contains the access key"
  type        = string
}

variable "secret_key" {
  description = "Contains the secret key"
  type        = string
}

variable "region" {
  description = "Contains the region for the deployment of infrastructure"
  type        = string
}

variable "ami_id" {
  description = "Contains the amiId"
  type        = string
}

variable "instance_type" {
  description = "Contains the instance type of the instance"
  type        = string
}

variable "instance_name" {
  description = "Contains the tag name for the instance"
  type        = string
}


