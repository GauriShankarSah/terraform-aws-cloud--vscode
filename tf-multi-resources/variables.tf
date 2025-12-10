 variable "ec2_map" {
    # key=value (object{ami, instance_type})
    type = list(object({
        ami = string 
        instance_type = string
    }))
 }