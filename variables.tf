variable "Project" {

}

variable "Environment" {
  
}

variable "vpc_cidr" {
    default = "10.0.0.0/16"

  
}

variable "vpc_tags" {
    type= map(any)
    default= {}
    
}

variable "igw_tags" {
    type = map(any)
    default = {}
  
}

variable "public_subnet_cidrs" {
    type = list(any)
    default = [ "10.0.1.0/24", "10.0.2.0/24" ]
  
}

variable "public_subnet_tags" {
    type = map(any)
    default = {}
}

variable "availability_zones" {
    type = list(any)
    default = [ "us-east-1a" ,"us-east-1b" ]
}

variable "private_subnet_cidrs" {
    type = list(any)
    default = [ "10.0.11.0/24", "10.0.12.0/24" ]

  
}

variable "private_subnet_tags" {
    type = map(any)
    default = {}

  
}

variable "database_subnet_cidrs" {
    type = list(any)
    default = [ "10.0.21.0/24", "10.0.22.0/24" ]

  
}



variable "database_subnet_tags" {
    type = map(any)
    default = {}

  
}

variable "public_route_table_tags" {
    type = map(any)
    default = {}
}

variable "private_route_table_tags" {
    type = map(any)
    default = {}
}

variable "database_route_table_tags" {
    type = map(any)
    default = {}
}

variable "eip_tags" {
    type = map(any)
    default = {}
}

variable "nat_gateway_tags" {
    type = map(any)
    default = {}
}