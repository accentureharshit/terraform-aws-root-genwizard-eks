variable "eks-cluster-name" {}
variable "addon-name" {}
variable "depends-on" {}
variable "configuration-values" {
  description = "JSON string of configuration values for the addon"
  type        = string
  default     = "{}"  # default empty JSON if not passed
}