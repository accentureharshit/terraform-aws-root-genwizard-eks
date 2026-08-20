variable "ca-name-prefix" {}
variable "ca-iam-role-notes" {}
variable "oidc_issuer_url" {}
variable "eks-cluster-name" {}
variable "aws_region_name" {}
variable "aws_account_id" {}
variable "image-repository" {
  default = "registry.k8s.io/autoscaling/cluster-autoscaler"
}

variable "image-tag" {
  default = "v1.34.0"
}

variable "default-tags" {
  type = map
}
