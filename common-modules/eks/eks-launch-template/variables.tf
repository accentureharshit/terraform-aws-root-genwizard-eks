variable "eks-cluster-name" {}
#launch template
variable "launch-template-name" {}
variable "ami-id" {}
variable "instance-type" {}
variable "kms-ebs-arn" {}
variable "ebs-root-size" {
  default = 20
}
variable "volume-type" {
  type = string
  default = "gp2"
}
# variable "lt-eks-security-groups" {}
variable "keypair" {}
variable "instance-name" {}
variable "vpc-security-group-ids" {}
variable "description" {}
variable "eks-cluster-endpoint" {}
variable "eks-cluster-ca" {}
variable "default-tags"{
    type = map
}
