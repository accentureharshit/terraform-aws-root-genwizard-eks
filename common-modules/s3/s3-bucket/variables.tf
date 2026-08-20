variable "region" {
    description = "AWS Region"
    default = "ap-southeast-2"
}


variable "bucket-name" {}

variable "bucket-notes" {}
variable "default-tags"{
    type = map
}