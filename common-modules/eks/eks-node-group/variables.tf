variable "eks-cluster-name" {}
variable "eks-subnets" {}
variable "node-group-name" {}
variable "node-group-role" {}
variable "node-group-notes" {}
variable "desired-size" {}
variable "max-size" {}
variable "min-size" {}
variable "instance-type" {}
variable "disk-size" { default = 50 }
variable "default-tags" {
    type = map
}
