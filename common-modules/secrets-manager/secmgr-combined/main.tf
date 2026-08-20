resource "aws_secretsmanager_secret_version" "secrets-version" {
  secret_id     = var.secrets-id
  secret_string = <<EOF
   {
    "Username": "${var.username}",
    "Password": "${var.password}",
    "Token": "${var.token}"
   }
EOF
lifecycle {
    ignore_changes = [secret_string]
  }
}
