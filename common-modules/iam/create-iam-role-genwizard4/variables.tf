variable "created-by" {}
variable "created-date" {}
variable "iam-role-notes" {}
variable "iam-role-name" {}
variable "iam-role-version" {}
variable "iam-role-policy-arn" {
    type = list(string)
}

variable "default-tags"{
    type = map
}