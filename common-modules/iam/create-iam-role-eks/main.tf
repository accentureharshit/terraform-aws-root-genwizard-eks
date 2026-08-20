resource "aws_iam_role" "role" {
  description = var.iam-role-notes
  name        = var.iam-role-name
  assume_role_policy = jsonencode({
    Version = var.iam-role-version
    Statement = [
      {
        Effect = "Allow"
        Action = "sts:AssumeRole"
        # Trusted entities
        Principal = {
          Service = [
              "eks.amazonaws.com"
          ]
        }
      },
    ]
  })

  tags = merge(
              tomap({
                "Name"= var.iam-role-name,
                "Notes"= var.iam-role-notes  
}), 
              var.default-tags
            )
}


resource "aws_iam_role_policy_attachment" "policy" {
  role       = aws_iam_role.role.name
  policy_arn = var.iam-role-policy-arn
}