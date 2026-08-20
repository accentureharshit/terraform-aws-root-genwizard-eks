variable "efs_name" {}
variable "efs_notes" {}
variable "kms_arn" {}
variable "throughput_mode" {
  type    = string
  default = "elastic"
}
variable "performance_mode" {
  type    = string
  default = "generalPurpose"
}

variable "transition_to_ia" {
  type    = string
  default = "AFTER_30_DAYS"
}

variable "tags" {
  type    = map(string)
  default = {}
}


variable "subnet_ids" {
  type = map(string)
}

variable "security_group_ids" {
  type = list(string)
}

variable "default-tags"{
    type = map
}

variable "created-by" {}
variable "created-date" {}

variable "eks-node-role" {
  type        = string
  description = "EKS node IAM role name (no path/ARN prefix) granted access to this EFS"
}