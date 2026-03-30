output "vpc_id" {
  value = aws_vpc.DemoModuleVpc.id
}

output "PublicSubnetID" {
  value = aws_subnet.DemoModulePublicSubnet.*.id
}
output "PrivateSubnetID" {
  value = aws_subnet.DemoModulePrivateSubnet.*.id
}
output "PublicSubnetID_1" {
  value = aws_subnet.DemoModulePublicSubnet.0.id
}
output "vpc_name" {
  value = var.vpc_name
}

output "env" {
  value = var.env
}