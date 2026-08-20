# Output the URI of the created ECR repository
output "ecr_repository_uri" {
  value = aws_ecr_repository.repository.repository_url
  description = "The URI of the ECR repository"
}

# Output the ARN of the created ECR repository
output "arn" {
  value = aws_ecr_repository.repository.arn
  description = "The Full ARN of the repository."
}