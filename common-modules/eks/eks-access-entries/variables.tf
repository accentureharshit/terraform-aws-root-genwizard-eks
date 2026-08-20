variable "cluster_name" {
  type = string
}

variable "access_entries" {
  type = list(object({
    name              = string      
    principal_arn     = string
    policy_arn        = string
    kubernetes_groups = list(string)
    eks_access_type   = string
  }))
}
