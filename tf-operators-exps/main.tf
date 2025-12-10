terraform {}
#Number List 
variable "num_list" {
    type = list(number)
    default = [1, 2, 3, 4, 5]
}


#Object list of person 
variable "person_list" {
    type = list(object({
        fname = string
        lname = string
    }))
    default = [{
        fname = "Raju"
        lname = "Rastogi"
    }, 
    {
        fname = "Sham"
        lname = "paul"
    }]
}

variable "map_list" {
    type = map(number)
    default = {
        "one" = 1
        "two" = 2
        "three" = 3
    }
}


#Calculations 
locals {
    mul = 2*2
    add = 2+2
#Double 
    double = [for num in var.num_list: num*2]

    #odd no. only
    odd = [for num in var.num_list: num if num%2 !=0]

    # To get only fname from person list 
    fname_list = [for person in var.person_list: person.lname]

    #Work with map
    map_info = [for key, value in var.map_list: value+2] 

    #Double Map 
    double_map = {
        for key, value in var.map_list: key => value*2
    }
}

#output 
output "output" {
    value = local.double_map
    
}