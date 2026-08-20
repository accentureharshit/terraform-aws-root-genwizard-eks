variable "eks-cluster-name" {}
variable "eks-cluster-sg" {}
variable "cluster-version" {}
variable "cluster-role" {}
variable "eks-cluster-subnet" {
    description = "EKS cluster multi-az subnet."
    type        = list(string)
}

variable "initiative" {}
variable "authentication-mode" {}

variable "cluster-log-types" {
    description = "List of log types to enable for the EKS cluster. Supported log types are: 'api', 'audit', 'authenticator', 'controllerManager', 'scheduler'."
    type        = list(string)
    default     = ["api", "audit", "authenticator", "controllerManager", "scheduler"]
}
variable "endpoint-private-access" {
    default = true
}
variable "endpoint-public-access" {
    default = true
}

variable "public-access-cidrs" {
    type        = list(string)
    default     = [
        "0.0.0.0/1",  
        "128.0.0.0/1"   
    ]
}

# variable "public-access-cidrs" {

variable "default-tags"{
    type = map
}