resource "aws_subnet" "public_a" {
  vpc_id            = aws_vpc.practice.id
  cidr_block        = var.public_subnet_cidr
  availability_zone = "us-east-1a"

  tags = {
    Name = "${var.project_name}-subnet-a"
  }

}