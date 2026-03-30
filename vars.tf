variable "vpc_cidr" {}
variable "vpc_name" {}
variable "publicsubnetCIDR" {}
variable "privatesubnetCIDR" {
  type = list(string)
  default = []
}
variable "az" {}
variable "env" {}
variable "NGW" {}
