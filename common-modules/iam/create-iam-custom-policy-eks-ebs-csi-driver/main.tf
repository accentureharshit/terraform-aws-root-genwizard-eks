data "aws_caller_identity" "current" {}
resource "aws_iam_policy" "policy" {
  name        = var.iam-pol-name
  description = var.iam-pol-notes
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect    = "Allow"
        Action    = [
          "ec2:CreateSnapshot",
          "ec2:AttachVolume",
          "ec2:DetachVolume",
          "ec2:ModifyVolume",
          "ec2:DescribeAvailabilityZones",
          "ec2:DescribeInstances",
          "ec2:DescribeSnapshots",
          "ec2:DescribeTags",
          "ec2:DescribeVolumes",
          "ec2:DescribeVolumesModifications",
          "kms:*"
        ]
        Resource  = "*"
      }
    ]
  })
}