variable "instance_data" {
    type = list(object({
        instance_type = string 
        ami = string 
    }))
}