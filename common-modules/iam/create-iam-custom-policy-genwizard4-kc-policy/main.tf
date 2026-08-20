data "aws_caller_identity" "current" {}

resource "aws_iam_policy" "genwizard4-kc-policy" {
  name        = var.iam-pol-name
  description = var.iam-pol-notes

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "VisualEditor0"
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]
        Resource = var.secrets-manager-arn,
      },
      {
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:DescribeKey",
          "kms:GenerateDataKey"
        ]
        Resource = var.kms_secmgr_arn
      }
    ]
  })

  tags = var.default-tags
}