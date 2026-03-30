resource "aws_vpc" "DemoModuleVpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    "Name" = "${var.vpc_name}-VPC"
    "Env"  = var.env
  }
}
resource "aws_internet_gateway" "DemoModuleIGW" {
  vpc_id = aws_vpc.DemoModuleVpc.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
}
