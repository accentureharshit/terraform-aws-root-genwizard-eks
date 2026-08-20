data "aws_caller_identity" "current" {}
resource "aws_iam_policy" "policy" {
  name        = var.iam-pol-name
  description = var.iam-pol-notes
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
       {
        Effect = "Allow"
        Action   = [
          "secretsmanager:*",
          "bedrock:InvokeModel",
          "bedrock:InvokeModelWithResponseStream"
        ] 
        Resource = [
          var.secrets-manager-arn,
          "arn:aws:bedrock:*:*:foundation-model/*"
        ]  
        Sid      = "VisualEditor0"
                       
      },
        {
        Effect = "Allow"
         Action   = [
          "ec2:AttachVolume",
          "kms:Decrypt",
          "ec2:ModifyVolumeAttribute",
          "ec2:DescribeInstances",
          "ec2:DeleteTags",
          "ec2:DescribeInstanceAttribute",
          "kms:GenerateDataKeyWithoutPlaintext",
          "ec2:DescribeSnapshots",
          "ec2:DescribeVpcAttribute",
          "ec2:DeleteVolume",
          "secretsmanager:GetRandomPassword",
          "ec2:DescribeVolumeStatus",
          "ec2:DescribeAvailabilityZones",
          "ec2:DescribeVolumes",
          "ec2:CreateSnapshot",
          "ec2:ModifyInstanceAttribute",
          "kms:CreateGrant",
          "ec2:DetachVolume",
          "ec2:ModifyVolume",
          "ec2:DescribeSnapshotAttribute",
          "ec2:CreateTags",
          "ec2:CreateVolume",
          "ec2:DescribeInstanceCreditSpecifications",
          "ec2:DescribeVolumeAttribute",
          "secretsmanager:BatchGetSecretValue",
          "ec2:DescribeVpcs",
          "ec2:DescribeVpcEndpoints",
          "secretsmanager:ListSecrets"
        ]
        Sid      = "VisualEditor1"
        Resource = "*"
      },
    ]
  })
  tags = merge(
              tomap({
                "Name"= var.iam-pol-name,
                "Notes"= var.iam-pol-notes                
}), 
            var.default-tags
            )
  # lifecycle {
  #   ignore_changes = [policy]
  # }
}