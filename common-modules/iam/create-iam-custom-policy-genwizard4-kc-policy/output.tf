#ID
output "iam-policy-id" {
  value = aws_iam_policy.genwizard4-kc-policy.id 
  description = "The ARN assigned by AWS to this policy."
}

#ARN
output "iam-policy-arn" {
  value = aws_iam_policy.genwizard4-kc-policy.arn
  description = "The ARN of the IAM backup policy"
}

#NAME
output "iam-policy-name" {
  value = aws_iam_policy.genwizard4-kc-policy.name
  description = "The name of the IAM backup policy"
}
