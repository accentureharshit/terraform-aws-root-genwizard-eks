locals {
  oidc_issuer_url = replace(var.oidc_issuer_url, "https://", "")
}

data "aws_caller_identity" "current" {}

resource "aws_iam_role" "genwizard4-kc-role" {
  name        = var.iam-role-name
  description = var.iam-role-notes

  assume_role_policy = jsonencode({
    Version = var.iam-role-version
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:oidc-provider/${local.oidc_issuer_url}"
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "${local.oidc_issuer_url}:aud" = "sts.amazonaws.com"
            "${local.oidc_issuer_url}:sub" = "system:serviceaccount:genwizard-codev:genwiz-kc-get-secrets-sa"
          }
        }
      }
    ]
  })

  tags = var.default-tags
}

resource "aws_iam_role_policy_attachment" "genwiz_kc_attachment" {
  count      = length(var.iam-role-policy-arn)
  role       = aws_iam_role.genwizard4-kc-role.name
  policy_arn = var.iam-role-policy-arn[count.index]
}