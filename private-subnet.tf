resource "aws_subnet" "private_subnet_practice" {
    count = length(var.private_subnet_cidrs)
    vpc_id = aws_vpc.practice.id
    cidr_block = var.private_subnet_cidrs[count.index]
    availability_zone = local.availability_zones[count.index]
    map_public_ip_on_launch = true

    tags = merge(
        var.private_subnet_tags,
        local.common_tags,
        {
            Name="${local.common_name}-private-${split("-",local.availability_zones[count.index])[2]}"
        }
    )



}
