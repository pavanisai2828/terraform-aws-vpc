resource "aws_internet_gateway" "IGW_test" {
  vpc_id = aws_vpc.practice.id

  tags = merge(
    var.igw_tags,
    local.common_tags,
    {
      Name = "${var.Project}-${var.Environment}-igw"
    }
  )
}