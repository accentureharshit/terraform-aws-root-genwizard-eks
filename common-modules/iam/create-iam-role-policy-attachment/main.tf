resource "aws_iam_role_policy_attachment" "policy-attachment" {
  role       = var.iam-role-name
  policy_arn = var.iam-policy-arn
}