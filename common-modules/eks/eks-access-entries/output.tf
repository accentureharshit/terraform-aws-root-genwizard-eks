# output "access_entry_arn_map" {
#   value = {
#     for k, entry in aws_eks_access_entry.entries :
#     k => entry.access_entry_arn
#   }
# }

output "access_entry_arn_map" {
  value = {
    for k, entry in aws_eks_access_entry.entries :
    k => entry.access_entry_arn
  }
}
