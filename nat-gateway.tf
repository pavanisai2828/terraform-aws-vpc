# create elastic_ip
resource "aws_eip" "nat" {
  domain = "vpc"

  tags = merge(
    var.eip_tags,
    local.common_tags,
    {
        Name="${local.common_name}-nat"
    }
  )
}


resource "aws_nat_gateway" "nat_gateway"{
    allocation_id = aws_eip.nat.id
    subnet_id = aws_subnet.public_subnet_practice[0].id
    tags= merge(
        var.nat_gateway_tags,
        local.common_tags

    )
    depends_on = [aws_internet_gateway.IGW_test]
}
