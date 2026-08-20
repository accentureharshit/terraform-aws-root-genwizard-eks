variable "vpc-cidr-block" {}
variable "vpc-id" {}
variable "default-tags"{
    type = map
}

variable "sg-name" {}
variable "sg-notes" {}
variable "sg-environment" {}
variable "sg-public" {}
variable "sg-application" {}
variable "sg-created-date" {}