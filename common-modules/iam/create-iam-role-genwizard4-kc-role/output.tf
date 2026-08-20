#ID
output "iam-role-name" {
  value = aws_iam_role.genwizard4-kc-role.name 
  description = "The ID of IAM Role"
}

#ARN
output "iam-role-arn" {
  value = aws_iam_role.genwizard4-kc-role.arn
  description = "The ARN of IAM Role"
}
