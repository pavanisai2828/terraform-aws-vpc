resource "aws_subnet" "database_subnet_practice" {
    count= length(var.database_subnet_cidrs)
    vpc_id = aws_vpc.practice.id
    cidr_block = var.database_subnet_cidrs[count.index]
    availability_zone = local.availability_zones[count.index]
    map_public_ip_on_launch = true

    tags = merge(
        var.database_subnet_tags,
        local.common_tags,
        {
            Name= "${local.common_name}-database-${split("-",local.availability_zones[count.index])[2]}" #roboshop-dev-public-1a
        }
    )

}