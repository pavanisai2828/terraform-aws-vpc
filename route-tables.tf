resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.practice.id

  tags = merge(
    var.public_route_table_tags,
    local.common_tags,
    {
      Name = "${local.common_name}-public"
    }
  )
}

resource "aws_route_table" "private_route_table" {
  vpc_id = aws_vpc.practice.id

  tags = merge(
    var.private_route_table_tags,
    local.common_tags,
    {
      Name = "${local.common_name}-private"
    }
  )
}

resource "aws_route_table" "database_route_table" {
  vpc_id = aws_vpc.practice.id

  tags = merge(
    var.database_route_table_tags,
    local.common_tags,
    {
      Name = "${local.common_name}-database"
    }
  )
}

resource "aws_route_table_association" "public" {
 #since we have 2 subnets use count 
 # Create one association for each subnet
 count= length(var.public_subnet_cidrs)
 subnet_id = aws_subnet.public_subnet_practice[count.index].id
 route_table_id = aws_route_table.public_route_table.id
}

resource "aws_route_table_association" "private" {
 #since we have 2 subnets use count 
 count= length(var.private_subnet_cidrs)
 subnet_id = aws_subnet.private_subnet_practice[count.index].id
 route_table_id = aws_route_table.private_route_table.id
}

resource "aws_route_table_association" "database" {
 #since we have 2 subnets use count 
 count= length(var.database_subnet_cidrs)
 subnet_id = aws_subnet.database_subnet_practice[count.index].id
 route_table_id = aws_route_table.database_route_table.id
}