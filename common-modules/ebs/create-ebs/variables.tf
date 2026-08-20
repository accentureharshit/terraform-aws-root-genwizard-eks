variable "cluster_name" {}
variable "ebs-name" {}

variable "create_ebs" {
  type    = bool
  default = false
}

variable "ebs_az" {}

variable "ebs_size" {
  type    = number
  default = 100
}

variable "ebs_snapshot_id" {
  type    = string
  default = null
}

variable "kms_arn" {}

variable "default-tags" {
  type = map(string)
}
