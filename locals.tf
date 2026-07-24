locals {
    common_tags = {
        Project = var.Project
        Environment= var.Environment
        Terraform = true
        Name = local.common_name
        
    }
    common_name="${var.Project}-${var.Environment}"
    availability_zones= slice(data.aws_availability_zones.available.names,0,2)
}