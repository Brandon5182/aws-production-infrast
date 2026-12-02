resource "aws_subnet" "public_1" {
  vpc_id                  = aws_vpc.production.id
  cidr_block              = "10.30.0.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true
  tags = {
    Name = "production-public-1"
  }
}

resource "aws_subnet" "public_2" {
  vpc_id                  = aws_vpc.production.id
  cidr_block              = "10.30.1.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = true
  tags = {
    Name = "production-public-2"
  }
}

resource "aws_subnet" "private_1" {
  vpc_id                  = aws_vpc.production.id
  cidr_block              = "10.30.2.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = false
  tags = {
    Name = "production-private-1"
  }
}

resource "aws_subnet" "private_2" {
  vpc_id                  = aws_vpc.production.id
  cidr_block              = "10.30.3.0/24"
  availability_zone       = "us-east-1b"
  map_public_ip_on_launch = false
  tags = {
    Name = "production-private-2"
  }
}

