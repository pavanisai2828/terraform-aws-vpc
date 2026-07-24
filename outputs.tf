output "vpc_id" {
    value= aws_vpc.practice.id
}

output "cidr_block" {
    value= aws_vpc.practice.cidr_block
}

output "igw_id" {
    value = aws_internet_gateway.IGW_test.id
  
}

output "public_subnet_names" {
    value = aws_subnet.public_subnet_practice[*].id
  
}

output "private_subnet_names" {
    value = aws_subnet.public_subnet_practice[*].id
  
}

output "database_subnet_names" {
    value = aws_subnet.database_subnet_practice[*].id
  
}

