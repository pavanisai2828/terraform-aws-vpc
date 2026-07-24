resource "aws_vpc" "practice" {
    cidr_block           = var.vpc_cidr
    enable_dns_support   = true
    enable_dns_hostnames = true

    tags = merge(
        var.vpc_tags,
        local.common_tags,
    )
    
}

