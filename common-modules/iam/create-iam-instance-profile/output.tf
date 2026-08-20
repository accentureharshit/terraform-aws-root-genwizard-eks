#ID
output "iam-role-name" {
  value = aws_iam_instance_profile.instance-profile.name 
  description = "The ID of IAM Role"
}

#ARN
output "iam-role-arn" {
  value = aws_iam_instance_profile.instance-profile.arn
  description = "The ARN of IAM Role"
}