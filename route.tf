resource "aws_route_table" "DemoModulePublicRTB" {
  vpc_id = aws_vpc.DemoModuleVpc.id
  tags = {
    "Name" = "${var.vpc_name}-PublicRTB"
  }
  route {
    gateway_id = aws_internet_gateway.DemoModuleIGW.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table" "DemoModulePrivateRTB" {
  vpc_id = aws_vpc.DemoModuleVpc.id
  tags = {
    "Name" = "${var.vpc_name}-PrivateRTB"
  }
}
resource "aws_route" "demomodule_private_route" {
  count                  = var.env == "Prod" ? 1 : 0
  route_table_id         = aws_route_table.DemoModulePrivateRTB.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.NGW
}
resource "aws_route_table_association" "DemoModulePublicRouteAssociate" {
  count          = length(var.publicsubnetCIDR)
  route_table_id = aws_route_table.DemoModulePublicRTB.id
  subnet_id      = element(aws_subnet.DemoModulePublicSubnet.*.id, count.index)
}

resource "aws_route_table_association" "DemoModulePrivateRouteAssociate" {
  count          = var.env == "Dev" ? 0 : length(coalesce(var.privatesubnetCIDR, []))
  route_table_id = aws_route_table.DemoModulePrivateRTB.id
  subnet_id      = element(aws_subnet.DemoModulePrivateSubnet.*.id, count.index)
}
