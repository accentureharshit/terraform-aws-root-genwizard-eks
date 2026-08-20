
output "id"{
    value       = aws_secretsmanager_secret.secrets.id
    description = "SECRETS ID/ARN"
}


output "arn"{
    value       = aws_secretsmanager_secret.secrets.arn
    description = "SECRETS ARN"
}
