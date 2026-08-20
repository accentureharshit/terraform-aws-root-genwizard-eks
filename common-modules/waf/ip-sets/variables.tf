variable "ip-set-name"{
	type    = string
}

variable "ip-version"{
	type    = string
}
variable "description"{}
variable "ip-addresses" {
  type = list(string)
}

variable "created-by"{}
variable "created-date"{}
variable "scope"{
	type    = string
}

variable "default-tags"{
    type = map
}
