variable "eks-cluster-name" {}
variable "eks-subnets" {}
# variable "eks-subnet-1b" {}
# variable "eks-subnet-1c" {}
variable "node-group-name" {}
variable "node-group-role" {}
variable "node-group-notes" {}
variable "desired-size" {}
variable "max-size" {}
variable "min-size" {}
variable "lt-id" {}
variable "lt-version" {}
variable "default-tags"{
    type = map
}