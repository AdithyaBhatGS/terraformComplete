variable "instance_type" {
  
}

variable "user_name" {
    description = "Creating IAM users"
    type = set(string)
    default = ["user1","user2","user3"]
}