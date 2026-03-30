resource "aws_subnet" "DemoModulePublicSubnet" {
  vpc_id                  = aws_vpc.DemoModuleVpc.id
  count                   = length(var.publicsubnetCIDR)
  cidr_block              = element(var.publicsubnetCIDR, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-PublicSubnet-${count.index + 1}"
  }
}

resource "aws_subnet" "DemoModulePrivateSubnet" {
  vpc_id                  = aws_vpc.DemoModuleVpc.id
  count                   = length(coalesce(var.privatesubnetCIDR, []))
  cidr_block              = element(var.privatesubnetCIDR, count.index)
  availability_zone       = element(var.az, count.index)
  map_public_ip_on_launch = true
  tags = {
    "Name" = "${var.vpc_name}-PrivateSubnet-${count.index + 1}"
  }
}