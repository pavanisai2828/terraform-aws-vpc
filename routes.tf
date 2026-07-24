resource "aws_route" "public" {
    route_table_id = aws_route_table.public_route_table.id
    gateway_id = aws_internet_gateway.IGW_test.id
    destination_cidr_block = "0.0.0.0/0"
}  

resource "aws_route" "private" {
    route_table_id = aws_route_table.private_route_table.id
    nat_gateway_id = aws_nat_gateway.nat_gateway.id
    destination_cidr_block = "0.0.0.0/0"
} 

resource "aws_route" "database" {
    route_table_id = aws_route_table.database_route_table.id
    nat_gateway_id = aws_nat_gateway.nat_gateway.id
    destination_cidr_block = "0.0.0.0/0"
} 