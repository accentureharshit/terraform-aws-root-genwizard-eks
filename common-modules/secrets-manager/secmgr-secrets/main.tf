resource "aws_secretsmanager_secret" "secrets" {
  name = var.secmgr-name
  kms_key_id = var.kms-key-id
  tags = merge(
              tomap({
                "Name" = var.secmgr-name,
                "Notes" = var.secmgr-notes
}),
            var.default-tags
            )
}