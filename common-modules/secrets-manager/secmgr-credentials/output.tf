
output "id"{
    value       = aws_secretsmanager_secret_version.secrets-version.id
    description = "A pipe delimited combination of secret ID and version ID."
}


output "arn"{
    value       = aws_secretsmanager_secret_version.secrets-version.arn
    description = "The ARN of the secret."
}