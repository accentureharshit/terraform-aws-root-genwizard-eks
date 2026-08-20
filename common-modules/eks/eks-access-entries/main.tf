# resource "aws_eks_access_entry" "entries" {
#   for_each = { for entry in var.access_entries : entry.principal_arn => entry }

#   cluster_name       = var.cluster_name
#   principal_arn      = each.value.principal_arn
#   type               = each.value.eks_access_type
#   kubernetes_groups  = each.value.kubernetes_groups
# }

# resource "aws_eks_access_policy_association" "policy_associations" {
#   for_each = { for entry in var.access_entries : entry.principal_arn => entry }

#   cluster_name  = var.cluster_name
#   principal_arn = each.value.principal_arn
#   policy_arn    = each.value.policy_arn

#   access_scope {
#     type = "cluster"
#   }
# }

resource "aws_eks_access_entry" "entries" {
  for_each = { for entry in var.access_entries : entry.name => entry }

  cluster_name      = var.cluster_name
  principal_arn     = each.value.principal_arn
  type              = each.value.eks_access_type
  kubernetes_groups = each.value.kubernetes_groups
}

resource "aws_eks_access_policy_association" "policy_associations" {
  for_each = { for entry in var.access_entries : entry.name => entry }

  cluster_name  = var.cluster_name
  principal_arn = each.value.principal_arn
  policy_arn    = each.value.policy_arn

  access_scope {
    type = "cluster"
  }
}
