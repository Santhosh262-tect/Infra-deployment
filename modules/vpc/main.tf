resource "aws_vpc" "myvpc" {
  cidr_block       = var.cidr_block
  instance_tenancy = "default"

  tags = {
    Name = "${var.env}-vpc"
    Env  = var.env
  }
}

resource "aws_subnet" "mysub" {
  vpc_id            = aws_vpc.myvpc
  cidr_block        = var.cidr_sub
  availability zone = var.subnet_az

  tags = {
    Name = "${var.env}-sub"
    Env  = var.env
  }
}

output "subnet_id" {
  value       = aws_subnet.main.id
  description = "The Subnet which my EC2 will be created"
}
