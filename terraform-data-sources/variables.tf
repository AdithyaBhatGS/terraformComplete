variable "region" {
  description = "Region of infrastructure deployment"
  type        = string
}

variable "access_key" {
  description = "Contains the access key"
  type        = string
}

variable "secret_key" {
  description = "Contains the secret key"
  type        = string
}

variable "ami_id" {
  description = "Contains the ami_id of the instance"
  type        = string
}

variable "instance_type" {
  description = "Contains the type of the instance"
  type        = string
}

variable "instance_name" {
  description = "Tag of the instance"
  type        = string
}
